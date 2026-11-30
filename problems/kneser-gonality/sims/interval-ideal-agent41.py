#!/usr/bin/env python3
"""Exact compressed weighted-ideal certificate using path intervals and monotone closure."""
import argparse,random,sys,time
from math import comb
from functools import lru_cache

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def pref(mask,D):
    h=[0]
    for i in range(D):h.append(h[-1]+((mask>>i)&1))
    return tuple(h)
def mask(h):return sum((h[i+1]-h[i])<<i for i in range(len(h)-1))
def le(a,b):return all(x<=y for x,y in zip(a,b))
def tighten(lo,hi):
    l=list(lo);u=list(hi);D=len(l)-1
    for i in range(1,D+1):l[i]=max(l[i],l[i-1]);u[i]=min(u[i],u[i-1]+1)
    for i in range(D-1,-1,-1):l[i]=max(l[i],l[i+1]-1);u[i]=min(u[i],u[i+1])
    if any(a>b for a,b in zip(l,u)):return None
    assert all(l[i+1]-l[i] in (0,1) and u[i+1]-u[i] in (0,1) for i in range(D))
    return tuple(l),tuple(u)

class Dinic:
    def __init__(self,n):self.n=n;self.g=[[] for _ in range(n)]
    def add(self,u,v,c):
        if c==0:return
        self.g[u].append([v,len(self.g[v]),c,c]);self.g[v].append([u,len(self.g[u])-1,0,0])
    def bfs(self,s,t):
        self.lev=[-1]*self.n;self.lev[s]=0;q=[s]
        for v in q:
            for u,rev,c,cap in self.g[v]:
                if c and self.lev[u]<0:self.lev[u]=self.lev[v]+1;q.append(u)
        return self.lev[t]>=0
    def dfs(self,v,t,lim):
        if v==t:return lim
        while self.ptr[v]<len(self.g[v]):
            e=self.g[v][self.ptr[v]];u,rev,c,_=e
            if c and self.lev[u]==self.lev[v]+1:
                d=self.dfs(u,t,min(lim,c))
                if d:e[2]-=d;self.g[u][rev][2]+=d;return d
            self.ptr[v]+=1
        return 0
    def run(self,s,t,limit):
        f=0
        while f<limit and self.bfs(s,t):
            self.ptr=[0]*self.n
            while f<limit:
                d=self.dfs(s,t,limit-f)
                if not d:break
                f+=d
        self.bfs(s,t)
        bal=[0]*self.n
        for v in range(self.n):
            for u,rev,c,cap in self.g[v]:
                if cap:
                    x=cap-c;assert 0<=x<=cap and self.g[u][rev][2]==x;bal[v]-=x;bal[u]+=x
        assert all(b==(-f if v==s else f if v==t else 0) for v,b in enumerate(bal))
        return f

class Solver:
    def __init__(self,m,t,r,refine=2,n=None):
        self.m=m;self.D=2*m;self.t=t;self.r=r
        self.h=(t-1)*(m-1) if n is None else n-(2*m+t-1)
        assert self.h>=0
        self.B=C(2*m,m)//2;self.alpha=C(self.h+2*m-1,m-1-r)
        self.L=tuple(max(0,i-m) for i in range(self.D+1))
        self.U=tuple(min(i,m) for i in range(self.D+1))
        self.invalid=pref(sum(1<<i for i in range(1,self.D,2)),self.D)
        self.refine=refine;self.calls=0
        self.factors=[C(a+t-1,t-1) for a in range(self.D+1)]
        self.tails=[C(self.h+z,z-r) for z in range(m+1)]
    @lru_cache(maxsize=200000)
    def stats(self,lo,hi):
        m=self.m;D=self.D
        c=[0]*(m+1);c[0]=1;w=c[:];totalw=0
        for i in range(1,D+1):
            z=D-i;val=m-z
            # Last zero at i, then z ones. Prefix of length i-1 with val ones.
            if 0<=val<=m and lo[i]<=val<=hi[i] and lo[i-1]<=val<=hi[i-1] and all(lo[j]<=val+j-i<=hi[j] for j in range(i,D+1)):
                totalw+=w[val]*(self.factors[i] if val==0 else 1)*self.tails[z]
            nc=[0]*(m+1);nw=[0]*(m+1)
            for j in range(lo[i],hi[i]+1):
                nc[j]=c[j]+(c[j-1] if j else 0)
                nw[j]=w[j]+(w[j-1]*(self.factors[i-1] if j==1 else 1) if j else 0)
            c,w=nc,nw
        return c[m],self.B*totalw-self.alpha*c[m]
    def split_barrier(self,lo,hi,bar):
        # Partition paths h not <=bar by first time h exceeds bar.
        if any(l>b for l,b in zip(lo,bar)):return [(lo,hi)]
        if all(u<=b for u,b in zip(hi,bar)):return []
        cap=list(hi);out=[]
        for i in range(1,self.D):
            if bar[i]==bar[i-1] and hi[i]>bar[i]:
                fl=list(lo);fl[i]=max(fl[i],bar[i]+1)
                x=tighten(fl,cap)
                if x:out.append(x)
            cap[i]=min(cap[i],bar[i])
            if cap[i]<lo[i]:break
        return out
    def partition(self,bars):
        groups=[(self.L,self.U)]
        for b in bars:groups=[x for lo,hi in groups for x in self.split_barrier(lo,hi,b)]
        for i in list(range(1,self.refine+1))+list(range(self.D-self.refine,self.D)):
            gs=[]
            for lo,hi in groups:
                for j in range(lo[i],hi[i]+1):
                    l=list(lo);u=list(hi);l[i]=u[i]=j;x=tighten(l,u)
                    if x:gs.append(x)
            groups=gs
        return groups
    def closure(self,groups):
        V=len(groups);W=[self.stats(*g)[1] for g in groups];pos=sum(max(0,x) for x in W)
        if not pos:return 0,[]
        G=Dinic(V+2);s=V;t=V+1
        for i,(l,u) in enumerate(groups):
            if W[i]>0:G.add(s,i,W[i])
            elif W[i]<0:G.add(i,t,-W[i])
            for j,(l2,u2) in enumerate(groups):
                if i!=j and le(l,l2) and le(u,u2):G.add(i,j,pos+1)
        f=G.run(s,t,pos);reach={t};q=[t]
        for v in q:
            for u,rev,c,cap in G.g[v]:
                if u not in reach and G.g[u][rev][2]>0:reach.add(u);q.append(u)
        sel=[i for i in range(V) if i not in reach];assert sum(W[i] for i in sel)==pos-f
        return pos-f,sel
    def findpair(self,groups,sel):
        # Heuristic only: deterministically seeded sample of candidate complementary paths.
        gs=[groups[i] for i in sel];cand=set();rng=random.Random(141)
        for l,u in gs:
            cand.add(l);cand.add(u)
            for a in range(1,4):cand.add(tuple((a*x+(4-a)*y)//4 for x,y in zip(l,u)))
            for it in range(48):
                h=[0]
                for i in range(1,self.D+1):h.append(rng.randint(max(l[i],h[-1]),min(u[i],h[-1]+1)))
                cand.add(tuple(h))
        def allowed(h):return any(le(l,h) and le(h,u) for l,u in gs)
        def complement(h):return tuple(i-x for i,x in enumerate(h))
        candidates=[]
        for h in cand:
            c=complement(h)
            if not allowed(c) or h>=c:continue
            def removed(b):
                val=0
                for l,u in gs:
                    if not le(l,b):continue
                    x=tighten(l,tuple(min(a,z) for a,z in zip(u,b)))
                    if x:val+=self.stats(*x)[1]
                return val
            score1=removed(h);score2=removed(c)
            score=(min(score1,score2),max(score1,score2),-abs(sum(h)-sum(c)))
            candidates.append((score,h,c))
        if not candidates:return None
        candidates.sort(reverse=True)
        return candidates[0][1:]
    def split_upper(self,lo,hi,bar):
        inside=tighten(tuple(max(a,b) for a,b in zip(lo,bar)),hi)
        if not inside:return None,[(lo,hi)]
        if le(bar,lo):return (lo,hi),[]
        cap=list(lo);out=[]
        for i in range(1,len(lo)-1):
            if bar[i]>bar[i-1] and lo[i]<bar[i]:
                fl=list(hi);fl[i]=min(fl[i],bar[i]-1)
                x=tighten(cap,fl)
                if x:out.append(x)
            cap[i]=max(cap[i],bar[i])
            if cap[i]>hi[i]:break
        return inside,out
    def split_lower(self,lo,hi,bar):
        inside=tighten(lo,tuple(min(a,b) for a,b in zip(hi,bar)))
        if not inside:return None,[(lo,hi)]
        if le(hi,bar):return (lo,hi),[]
        return inside,self.split_barrier(lo,hi,bar)
    def refine_until_ideal(self,gs,maxclasses):
        refinements=0
        while True:
            val,sel=self.closure(gs)
            if val<=0:return val,sel,gs,refinements
            S=set(sel);T=[i for i in range(len(gs)) if i not in S];best=None
            for i in sel:
                l,u=gs[i]
                for j in T:
                    a,b=gs[j]
                    if not le(l,b):continue
                    x=tighten(l,tuple(min(p,q) for p,q in zip(u,b)))
                    y=tighten(tuple(max(p,q) for p,q in zip(l,a)),b)
                    assert x and y
                    w1=self.stats(*x)[1];w2=self.stats(*y)[1]
                    score=(min(max(0,w1),max(0,-w2)),self.stats(*x)[0]*self.stats(*y)[0])
                    if best is None or score>best[0]:best=(score,i,j)
            if best is None:return val,sel,gs,refinements
            _,i,j=best;l,u=gs[i];a,b=gs[j]
            x,xout=self.split_lower(l,u,b);y,yout=self.split_upper(a,b,l)
            assert x and y and le(x[0],y[0]) and le(x[1],y[1])
            assert xout or yout
            assert self.stats(*gs[i])[0]==self.stats(*x)[0]+sum(self.stats(*g)[0] for g in xout)
            assert self.stats(*gs[j])[0]==self.stats(*y)[0]+sum(self.stats(*g)[0] for g in yout)
            gs=[g for k,g in enumerate(gs) if k not in (i,j)]+[x,y]+xout+yout
            refinements+=1
            if refinements%10==0:print('refine',refinements,'classes',len(gs),'val',val,flush=True)
            if len(gs)>maxclasses:return None,None,gs,refinements
    def pair_exact(self,gs,sel):
        best=None
        for i in sel:
            l,u=gs[i]
            for j in sel:
                a,b=gs[j]
                ca=tuple(k-v for k,v in enumerate(b));cb=tuple(k-v for k,v in enumerate(a))
                g=tighten(tuple(max(x,y) for x,y in zip(l,ca)),tuple(min(x,y) for x,y in zip(u,cb)))
                if not g:continue
                v=tuple((x+y)//2 for x,y in zip(*g));c=tuple(k-z for k,z in enumerate(v))
                score=self.stats(*g)[0]
                if best is None or score>best[0]:best=(score,v,c)
        return None if best is None else best[1:]
    def go(self,gs,depth,maxdepth,maxclasses):
        self.calls+=1;val,sel,gs,nr=self.refine_until_ideal(gs,maxclasses)
        print('node',self.calls,'depth',depth,'classes',len(gs),'refined',nr,'value',val,flush=True)
        if val is None:return False
        if val<=0:return True
        if depth==maxdepth:return False
        pair=self.findpair(gs,sel)
        if pair is None:pair=self.pair_exact(gs,sel)
        if pair is None:print('COUNTEREXAMPLE TO WEIGHTED-IDEAL INEQUALITY',flush=True);return False
        p,q=pair
        assert q==tuple(i-x for i,x in enumerate(p))
        print('pair',*[format(mask(p),'0%db'%self.D)[::-1] for p in pair],flush=True)
        return all(self.go([g for lo,hi in gs for g in self.split_barrier(lo,hi,p)],depth+1,maxdepth,maxclasses) for p in pair)

if __name__=='__main__':
    sys.setrecursionlimit(100000)
    p=argparse.ArgumentParser()
    p.add_argument('m',type=int);p.add_argument('t',type=int)
    p.add_argument('r',type=int,nargs='?',default=None)
    p.add_argument('--n',type=int);p.add_argument('--refine',type=int,default=2)
    p.add_argument('--depth',type=int,default=12);p.add_argument('--maxclasses',type=int,default=10000)
    a=p.parse_args()
    if a.n is not None:assert a.r in (0,None)
    for r in ([0] if a.n is not None else range(a.m) if a.r is None else [a.r]):
        s=Solver(a.m,a.t,r,a.refine,a.n);start=time.monotonic()
        ok=s.go(s.partition([s.invalid]),0,a.depth,a.maxclasses)
        print('FINAL',a.m,a.t,r,a.n,ok,'calls',s.calls,'seconds',round(time.monotonic()-start,3),flush=True)
        if not ok:sys.exit(1)
        s.stats.cache_clear()
