#!/usr/bin/env python3
"""Exact track-window refinement. Integer inequalities, no weight cutoff."""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations, product
from multiprocessing import Pool
import json, sys, time
from uniform_connector101 import setup, signatures, add, sub, mul, ed, orbits, solve
INF=10**9
def allpaths(n,es):
    adj=[[] for _ in range(n)]
    for i,(a,b) in enumerate(es):
        adj[a].append((b,1<<i));adj[b].append((a,1<<i))
    paths=defaultdict(set)
    for a in range(n):
        def dfs(v,seen,m):
            if v>a:paths[a,v].add(m)
            for w,bit in adj[v]:
                if not seen>>w&1:dfs(w,seen|1<<w,m|bit)
        dfs(a,1<<a,0)
    return paths
def maxsum(P,Q,target):
    if len(P)>len(Q):P,Q=Q,P
    return max((l+Q.get(sub(target,v),-INF) for v,l in P.items()),default=-INF)
def sum_or_inf(xs):
    s=0
    for x in xs:
        if x is None:return None
        s+=x
    return s
def ceildiv(a,b):return -((-a)//b)
def interval_propagate(rows,lo,hi):
    changes=0
    for _ in range(100):
        change=False
        for row,rhs in rows:
            vals=[(lo[i] if a>0 else hi[i]) for i,a in row]
            unknown=sum(v is None for v in vals)
            if unknown>1:continue
            total=sum(a*v for (_,a),v in zip(row,vals) if v is not None)
            if unknown==0 and total>rhs:return False,changes
            for (i,a),v in zip(row,vals):
                if unknown==1 and v is not None:continue
                other=total-(a*v if v is not None else 0)
                if a>0:
                    b=(rhs-other)//a
                    if hi[i] is None or b<hi[i]:hi[i]=b;change=True;changes+=1
                else:
                    b=ceildiv(rhs-other,a)
                    if lo[i] is None or b>lo[i]:lo[i]=b;change=True;changes+=1
                if lo[i] is not None and hi[i] is not None and lo[i]>hi[i]:return False,changes
        if not change:break
    return True,changes
class Model:
    def __init__(self,q):
        self.q=tuple(q);self.n=len(q);self.k=self.n+1
        self.es,self.r,self.b,self.rm,self.bm,self.dm,self.hm,_,self.cy,self.allowed=setup(self.q)
        self.m=len(self.es);self.paths=allpaths(self.n,self.es)
        self.stats=Counter();self.log=[]
        m=self.m;rm=self.rm
        def row(mask,base=rm):return [(i,(mask>>i&1)-(base>>i&1)) for i in range(m) if (mask>>i&1)!=(base>>i&1)]
        self.rows=[(row(c),0) for c in self.cy]
        for h in self.hm:self.rows.append((row(rm,h),0))
        self.rows.append(([(i,-1) for i in range(m) if rm>>i&1],-2*self.k))
        for i in range(m):
            if self.dm>>i&1:
                self.rows.append(([(j,2*(j==i)-(rm>>j&1)) for j in range(m) if j==i or rm>>j&1],0))
    def classes(self,F,C):
        out={}
        for i in C:
            if i==F:out[(i,True)]=1
            ordinary=1+(self.dm>>i&1)-(i==F)
            if ordinary:out[(i,False)]=ordinary
        return out
    def refine(self,F,C):
        n,k,m=self.n,self.k,self.m
        C=set(C);mult=self.classes(F,C);caps={t:None for t in mult}
        lo=[1]*m;hi=[None if i in C else 1 for i in range(m)]
        if not self.dm>>F&1:
            lo[F]=None;hi[F]=None if F in C else 0
        self.stats['branches']+=1
        def lower_cap(t,b,reason):
            if b is None:return False
            b=max(0,b)
            if caps[t] is None or b<caps[t]:
                caps[t]=b;self.stats['capacity_updates']+=1;self.stats[reason]+=1
                return True
            return False
        def sync():
            for (i,exc),cap in caps.items():
                if cap is None:continue
                b=cap+(0 if exc else 1)
                if hi[i] is None or b<hi[i]:hi[i]=b
            if any(a is not None and b is not None and a>b for a,b in zip(lo,hi)):return False
            ok,changes=interval_propagate(self.rows,lo,hi)
            self.stats['interval_updates']+=changes
            if not ok:return False
            for t in caps:
                i,exc=t
                if not exc and hi[i] is not None:lower_cap(t,hi[i]-1,'weight_caps')
            return True
        def color_capacity():
            for color in (self.r-self.b,self.b-self.r):
                v=sum_or_inf(caps[t] for t in caps if self.es[t[0]] in color)
                if v is not None and v<k-n:return False
            return True
        def sigdata():
            unknown={i for i in range(m) if not (lo[i]==hi[i]==1)}
            s=signatures(m,self.hm,unknown);z=(0,)*len(s[0]);vals={0:z}
            def val(mask):
                if mask not in vals:
                    bit=mask&-mask;i=bit.bit_length()-1
                    vals[mask]=add(s[i],val(mask^bit))
                return vals[mask]
            rv=val(self.rm);assert rv==val(self.bm)
            @lru_cache(None)
            def pv(a,b,forb):
                if a==b:return {z:0}
                out={}
                for p in self.paths[ed(a,b)]:
                    if p&forb:continue
                    v=val(p);out[v]=max(p.bit_count(),out.get(v,-1))
                return out
            @lru_cache(None)
            def site(i,v):
                P,Q=(pv(a,v,(1<<i)&~self.dm) for a in self.es[i])
                if maxsum(P,Q,sub(mul(2,rv),s[i]))>=2*n-2:return (0,0)
                return tuple(min(INF,max(0,n-X.get(rv,-INF)-1)) for X in (P,Q))
            @lru_cache(None)
            def pair(i,j):
                e,f=self.es[i],self.es[j];forb=((1<<i)|(1<<j))&~self.dm
                P=[[pv(a,b,forb) for b in f] for a in e]
                target=sub(mul(2,rv),add(s[i],s[j]))
                raw=max(maxsum(P[0][b],P[1][1-b],target) for b in (0,1))>=2*n-3
                g=tuple(max(0,(2*n-1-maxsum(P[a][0],P[a][1],sub(mul(2,rv),s[j])))//2-1) for a in (0,1))
                h=tuple(max(0,(2*n-1-maxsum(P[0][b],P[1][b],sub(mul(2,rv),s[i])))//2-1) for b in (0,1))
                M=tuple(tuple(n-P[a][b].get(rv,-INF)-1 for b in (0,1)) for a in (0,1))
                return raw,g,h,M
            return site,pair
        def possible_site(t,v,pr,site):
            h=site(t[0],v)
            if t[1]:return any(pr[a]<h[a] for a in (0,1))
            return all(pr[a]<h[a] for a in (0,1))
        def possible_pair(t,u,pr,pair):
            if t[0]==u[0]:return False
            raw,g,h,M=pair(t[0],u[0])
            if raw:return False
            for A,B in product(((0,),(1,)) if t[1] else ((0,1),),((0,),(1,)) if u[1] else ((0,1),)):
                if any(pr[a]>=g[a] for a in A) or any(h[b]<1 for b in B):continue
                if any(pr[a]+2>M[a][b] for a,b in product(A,B)):continue
                return True
            return False
        def windows(t,A,site):
            hs=[site(t[0],v) for v in A]
            if t[1]:return sum(max(h[a] for h in hs) for a in (0,1))
            return min(L+max([h[1] for h in hs if h[0]>L]+[0]) for L in {0}|{h[0] for h in hs})
        for roundno in range(m+3):
            if not sync():self.stats['interval_reject']+=1;return True
            if not color_capacity():self.stats['color_reject']+=1;return True
            site,pair=sigdata();active=tuple(t for t in mult if caps[t]!=0)
            changed=False
            singles=tuple(t for t in active if not self.dm>>t[0]&1)
            for a in range(1,n+1):
                budget=k-n+a-1
                for A in combinations(range(n),a):
                    costs={};tot=0
                    for t in singles:
                        b=windows(t,A,site)
                        if caps[t] is not None:b=min(b,caps[t])
                        tot+=mult[t]*b
                        if tot>budget:break
                        costs[t]=b
                    else:
                        for t,b in costs.items():
                            if lower_cap(t,b,'multisite_caps'):
                                changed=True;self.log.append(('multisite',F,tuple(sorted(C)),A,t,b,tot))
            for t in active:
                if caps[t]==0:continue
                bound=min(k-1,caps[t]-1) if caps[t] is not None else k-1
                found=False
                for p in range(bound+1):
                    for L in range(p+1):
                        pr=(L,p-L)
                        vs=[v for v in range(n) if possible_site(t,v,pr,site)]
                        if len(vs)==n or p+len(vs)>=k:continue
                        cost=p+len(vs);neigh=[]
                        for u in active:
                            if u[0]==t[0] or caps[u]==0:continue
                            if possible_pair(t,u,pr,pair):
                                if caps[u] is None:cost=k;break
                                cost+=mult[u]*caps[u];neigh.append((u,caps[u],mult[u]))
                                if cost>=k:break
                        if cost<k:
                            assert lower_cap(t,p,'trackcut_caps')
                            changed=True;found=True
                            self.log.append(('trackcut',F,tuple(sorted(C)),t,pr,vs,neigh,cost))
                            break
                    if found:break
            if not changed:break
        if not sync():self.stats['interval_reject']+=1;return True
        if not color_capacity():self.stats['color_reject']+=1;return True
        self.stats['remaining']+=1
        return False
def run_record(rec):
    q,old,res=rec;M=Model(q);by=defaultdict(list)
    for F,C in res:
        by[F].append(M.refine(F,C))
    solved=sum(all(vs) for vs in by.values());assert old+len(by)==len(q)
    return q,old,solved,dict(M.stats),M.log,[(F,vs) for F,vs in by.items() if not all(vs)]
if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='all':
        records=[]
        for q in orbits(9):
            out,stats,res=solve(q,return_residual=True)
            if res:records.append((q,sum(out.values()),res))
        assert len(records)==161
    else:
        path=sys.argv[1] if len(sys.argv)>1 else 'residuals9.jsonl'
        records=[json.loads(line) for line in open(path)]
    if len(sys.argv)>2:records=records[:int(sys.argv[2])]
    t0=time.time();counts=Counter();stats=Counter();extra=0;closed=0
    with Pool(3) as pool,open('window_results.jsonl','w',buffering=1) as f:
        for i,(q,old,solved,ss,log,res) in enumerate(pool.imap(run_record,records,chunksize=1),1):
            counts[old+solved]+=1;extra+=solved;closed+=old+solved==len(q);stats.update(ss)
            f.write(json.dumps([q,old,solved,ss,log,res])+'\n')
            if i%10==0 or solved:print(i,''.join(map(str,q)),old,solved,'additional',extra,'closed',closed,round(time.time()-t0,1),flush=True)
    print('additional placements',extra,'additional complete types',closed,'distribution',sorted(counts.items()),'stats',dict(stats),'seconds',round(time.time()-t0,1),flush=True)
