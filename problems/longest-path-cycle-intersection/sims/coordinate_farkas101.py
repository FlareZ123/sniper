#!/usr/bin/env python3
"""Nine-site coordinate-aware chain/torso proof search and exact replay.

Discovery uses SciPy only to propose Farkas multipliers. Replay never
uses a numerical feasibility verdict. Every accepted certificate is a
nonnegative integer combination of the current literal rows, with
zero combined left side and strictly negative combined right side.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from fractions import Fraction
from itertools import combinations, product
from math import lcm, gcd
import argparse, gzip, hashlib, json, struct, time
from pathlib import Path
import numpy as np
from uniform_connector101 import orbits, solve as structural_solve, setup, ed, components

# Deliberately leave high-cost discovery types to a separate investigation.
# A skipped type or a node-limit hit is never counted as an exclusion.
HARD=set('012436587 012678345 012786453 012786534 012867453 013246587 013247856 013247865 013248756 013256487 013546872 013547682 014357682 017856342'.split())

class Oracle:
    def __init__(self,replay=False,certs=None):
        self.replay=replay; self.certs={} if certs is None else certs
        self.unknown=set();self.stats=Counter()
    def infeasible(self,A,B):
        AB=np.unique(np.c_[np.asarray(A,dtype=np.int64),np.asarray(B,dtype=np.int64)],axis=0)
        A=AB[:,:-1];B=AB[:,-1];r,k=A.shape
        key=hashlib.sha256(struct.pack('<II',r,k)+AB.astype('<i8').tobytes()).hexdigest()
        self.stats['queries']+=1
        def verify(cert):
            if not cert:return False
            if any(type(i) is not int or type(m) is not int or not 0<=i<r or m<=0 for i,m in cert):return False
            if any(sum(m*int(A[i,j]) for i,m in cert) for j in range(k)):return False
            if sum(m*int(B[i]) for i,m in cert)>=0:return False
            self.stats['verified']+=1;self.stats['terms']+=len(cert);return True
        if key in self.certs:
            if not verify(self.certs[key]):raise AssertionError('invalid integer certificate')
            return True
        if self.replay or key in self.unknown:return False
        from scipy.optimize import linprog
        self.stats['primal']+=1
        res=linprog(np.zeros(k),A_ub=A,b_ub=B,bounds=[(None,None)]*k,method='highs')
        if res.status!=2:self.unknown.add(key);return False
        self.stats['dual']+=1
        d=linprog(np.zeros(r),A_eq=np.vstack([A.T,B]),b_eq=np.r_[np.zeros(k),-1.],bounds=(0,None),method='highs')
        if not d.success:self.unknown.add(key);return False
        ids=[i for i,x in enumerate(d.x) if x>1e-10]
        def accept(fr):
            if not fr or any(x<0 for x in fr):return False
            D=lcm(*(x.denominator for x in fr));mult=[int(x*D) for x in fr]
            if not any(mult):return False
            G=gcd(*mult);cert=[[int(i),int(m//G)] for i,m in zip(ids,mult) if m]
            if not verify(cert):return False
            self.certs[key]=cert;return True
        for den in (100,10000,1000000):
            if accept([Fraction(float(d.x[i])).limit_denominator(den) for i in ids]):return True
        # Exact recovery on the proposed support.
        m=len(ids);mat=[[Fraction(int(AB[i,j])) for i in ids]+[Fraction(-int(j==k))] for j in range(k+1)]
        piv=[];rr=0
        for j in range(m):
            z=next((z for z in range(rr,len(mat)) if mat[z][j]),None)
            if z is None:continue
            mat[rr],mat[z]=mat[z],mat[rr];v=mat[rr][j];mat[rr]=[x/v for x in mat[rr]]
            for z in range(len(mat)):
                if z==rr or not mat[z][j]:continue
                v=mat[z][j];mat[z]=[x-v*y for x,y in zip(mat[z],mat[rr])]
            piv.append(j);rr+=1
        if not any(not any(row[:-1]) and row[-1] for row in mat):
            x=[Fraction(0)]*m
            for row,j in zip(mat,piv):x[j]=row[-1]
            if accept(x):return True
        self.unknown.add(key);self.stats['recover_fail']+=1;return False

def allpaths(n,es):
    adj=[[] for _ in range(n)]
    for i,(a,b) in enumerate(es):
        adj[a].append((b,1<<i));adj[b].append((a,1<<i))
    paths=defaultdict(set);cycles=set()
    for a in range(n):
        def dfs(v,seen,mask):
            if a<v:paths[a,v].add(mask)
            for w,b in adj[v]:
                if w==a and seen.bit_count()>=3:cycles.add(mask|b)
                if not seen>>w&1:dfs(w,seen|1<<w,mask|b)
        dfs(a,1<<a,0)
    return paths,cycles

class Model:
    def __init__(self,q,oracle):
        self.q=q;self.n=len(q);self.oracle=oracle;self.stats=Counter()
        self.es,self.r,self.b,self.rm,self.bm,self.dm,self.hm,_,_,allowed=setup(q)
        self.m=len(self.es);m=self.m;self.allowed=set(allowed)
        self.paths,cycles=allpaths(self.n,self.es)
        self.rv=self.vec(self.rm);self.bv=self.vec(self.bm);self.unit=np.eye(m,dtype=np.int64)
        self.sing=[i for i in range(m) if not self.dm>>i&1]
        self.red=[i for i in self.sing if self.rm>>i&1];self.blue=[i for i in self.sing if self.bm>>i&1]
        self.doub=[i for i in range(m) if self.dm>>i&1]
        self.cbase=[(self.vec(mask)-self.rv,0) for mask in sorted(cycles)]
        self.cbase += [(2*self.unit[i]-self.rv,0) for i in self.doub]
        for h in self.hm:
            a=self.vec(h)-self.rv;self.cbase += [(a,0),(-a,0)]
        self.cbase += [(-self.rv,-2*self.n-2)]
    @lru_cache(None)
    def vec(self,mask):
        return np.array([mask>>i&1 for i in range(self.m)],dtype=np.int64)
    @lru_cache(None)
    def pm(self,a,b,forb):
        if a==b:return (self.vec(0),)
        return tuple(self.vec(x) for x in sorted(self.paths[ed(a,b)]) if not x&forb)
    @lru_cache(None)
    def block(self,F,i,j,side):
        # z,y are signed-axis coordinates of two selected actual copies.
        # Ordinary fragments both positive; actual F tail one side positive.
        m=self.m;rows=[];forb=((1<<i)|(1<<j))&~self.dm;e,f=self.es[i],self.es[j]
        for v,g in enumerate((i,j)):
            if g!=F or side==0:
                a=np.zeros(m+2,dtype=np.int64);a[m+v]=-1;rows.append((a,-1))
            if g!=F or side==1:
                a=np.zeros(m+2,dtype=np.int64);a[g]=-1;a[m+v]=1;rows.append((a,-1))
        for x,y in product(range(2),repeat=2):
            for p in self.pm(e[x],f[y],forb):
                a=np.zeros(m+2,dtype=np.int64);a[:m]=p-self.rv
                if x:a[i]+=1
                if y:a[j]+=1
                a[m]=1-2*x;a[m+1]=1-2*y;rows.append((a,-1))
        return rows
    @lru_cache(None)
    def siteblock(self,F,v,i,side):
        m=self.m;rows=[];forb=(1<<i)&~self.dm;e=self.es[i]
        if i!=F or side==0:
            a=np.zeros(m+1,dtype=np.int64);a[m]=-1;rows.append((a,-1))
        if i!=F or side==1:
            a=np.zeros(m+1,dtype=np.int64);a[i]=-1;a[m]=1;rows.append((a,-1))
        for x in range(2):
            for p in self.pm(v,e[x],forb):
                a=np.zeros(m+1,dtype=np.int64);a[:m]=p-self.rv
                if x:a[i]+=1
                a[m]=1-2*x;rows.append((a,-1))
        return rows
    @lru_cache(None)
    def base(self,F,C):
        rows=list(self.cbase);cs=set(C)
        for i in range(self.m):
            if i!=F or i in self.doub:rows.append((-self.unit[i],-1))
            if i not in cs:
                if i==F:rows.extend(self.emptyF(F))
                else:rows.append((self.unit[i],1))
        return rows
    @lru_cache(None)
    def emptyF(self,F):
        # Both tails empty implies signed wF<=0 and all incident blue
        # tracks at the two actual longest-path endpoints are unit.
        rows=[(self.unit[F],0)]
        for i in range(self.m):
            if self.bm>>i&1 and set(self.es[i])&set(self.es[F]):rows.append((self.unit[i],1))
        return tuple(rows)
    def test(self,F,C,upper,lower,pairs,extra=(),site=None):
        self.stats['lp']+=1;m=self.m;N=m+2*len(pairs)+(site is not None)
        rows=self.base(F,C)+[(self.unit[i],1) for i in upper if i!=F or i in self.doub]+[(-self.unit[i],-2) for i in lower]+list(extra)
        A=[];B=[]
        for a,b in rows:
            x=np.zeros(N,dtype=np.int64);x[:m]=a;A.append(x);B.append(b)
        for k,(i,j,s) in enumerate(pairs):
            for a,b in self.block(F,i,j,s):
                x=np.zeros(N,dtype=np.int64);x[:m]=a[:m];x[m+2*k:m+2*k+2]=a[m:];A.append(x);B.append(b)
        if site is not None:
            v,i,s=site
            for a,b in self.siteblock(F,v,i,s):
                x=np.zeros(N,dtype=np.int64);x[:m]=a[:m];x[-1]=a[m];A.append(x);B.append(b)
        return self.oracle.infeasible(A,B)
    def solve(self,F,C,limit=500):
        st=self.stats;start=st['nodes'];m=self.m;n=self.n;C=tuple(sorted(C));sing=[i for i in self.sing if i in C]
        def adj(i,j,upper,lower,pairs,extra):
            if i>j:i,j=j,i
            if (i,j) not in self.allowed:return []
            if i in upper or j in upper:return []
            if any(p[:2]==(i,j) for p in pairs):return [None]
            ans=[]
            for s in ((0,1) if F in (i,j) else (-1,)):
                p=(i,j,s)
                if not self.test(F,C,upper,lower,pairs+(p,),extra):ans.append(p)
            return ans
        def sitecut(upper,lower,pairs,extra):
            new=[]
            for v in range(n):
                unk=[];unbounded=False
                for i in sing:
                    if i in upper:continue
                    if not any(not self.test(F,C,upper,lower,pairs,extra,site=(v,i,s)) for s in ((0,1) if i==F else (-1,))):continue
                    if i==F:unbounded=True;break
                    unk.append(i)
                if unbounded:continue
                # k>=n+1; a site has at most n-1 site neighbors.
                # Need >=2 actual singleton-interior terminal vertices.
                a=-sum((self.unit[i] for i in unk),np.zeros(m,dtype=np.int64));b=-2-len(unk)
                new.append((a,b))
                if self.test(F,C,upper,lower,pairs,extra+tuple(new)):st['sitecut']+=1;return True,extra
            return False,extra+tuple(new)
        def rec(upper,lower,pairs,pending,extra=()):
            st['nodes']+=1
            if st['nodes']-start>limit:st['limit']+=1;return False
            if self.test(F,C,upper,lower,pairs,extra):st['basebad']+=1;return True
            if pending:
                opts=[]
                for d in pending:
                    poss={}
                    for i in sing:
                        P=adj(i,d,upper,lower,pairs,extra)
                        if P:poss[i]=P
                    ways=sum(len(a)*len(b) for (i,a),(j,b) in combinations(poss.items(),2))
                    if F in poss and F in self.sing:ways+=len(poss[F])**2
                    opts.append((ways,d,poss))
                _,d,poss=min(opts,key=lambda x:(x[0],x[1]));rem=tuple(i for i in pending if i!=d)
                # Equal weight of opposite copies. Either unit, or both
                # ordinary copies occupied (F double also has a real tail).
                if not rec(upper+(d,),lower,pairs,rem,extra):return False
                # Each copy reaches a first singleton; the terminal groups
                # must differ unless the common terminal is the split F.
                for (i,P),(j,Q) in combinations(poss.items(),2):
                    for p,q in product(P,Q):
                        pp=pairs+tuple(x for x in (p,q) if x is not None and x not in pairs)
                        if not rec(upper,lower+(d,),pp,rem,extra):return False
                if F in poss and F in self.sing:
                    for p,q in product(poss[F],repeat=2):
                        pp=pairs+tuple(x for x in (p,q) if x is not None and x not in pairs)
                        if not rec(upper,lower+(d,),pp,rem,extra):return False
                st['dclosed']+=1;return True
            E=[]
            for i,j in combinations([i for i in sing if i not in upper],2):
                if adj(i,j,upper,lower,pairs,extra):E.append((i,j))
            active=set(sing)-set(upper);sc=[tuple(i for i in c if i in active) for c in components(m,E) if active.intersection(c)]
            forced={i for p in pairs for i in p[:2] if i in self.sing}
            good=[c for c in sc if forced<=set(c) and any(i in self.red for i in c) and any(i in self.blue for i in c)]
            if not good:st['chaincut']+=1;return True
            if len(sc)>1:
                for cc in good:
                    out=set(sing)-set(cc)-set(upper);U=tuple(sorted(set(upper)|out))
                    ex=extra+(self.emptyF(F) if F in out else ())
                    if not rec(U,lower,pairs,(),ex):return False
                return True
            bad,ex=sitecut(upper,lower,pairs,extra)
            if bad:return True
            if self.test(F,C,upper,lower,pairs,ex):return True
            st['survivors']+=1;return False
        if self.test(F,C,(),(),()):return True
        # Connected singleton interiors contain both colors, hence at least
        # one opposite-color first-hit chain connector.
        for i,j in product([i for i in self.red if i in C],[j for j in self.blue if j in C]):
            for p in adj(i,j,(),(),(),()):
                assert p is not None
                if not rec((),(),(p,),tuple(i for i in self.doub if i in C)):return False
        st['oppositeclosed']+=1;return True

def prepare(path):
    data=[];total=0
    for q in orbits(9):
        out,_,rr=structural_solve(q,return_residual=True)
        for edge,v in out.items():
            if v:continue
            es=setup(q)[0];F=es.index(edge);branches=[list(C) for f,C in rr if f==F]
            assert branches
            data.append([list(q),list(edge),F,branches]);total+=1
    assert total==1068
    Path(path).write_text(json.dumps(data,separators=(',',':')))
    print('PREPARED',total,'residual placements')

def run(path,shard,shards,outdir,replay):
    data=json.loads(Path(path).read_text());data=[x for i,x in enumerate(data) if i%shards==shard]
    out=Path(outdir);out.mkdir(parents=True,exist_ok=True)
    cp=out/('cert-%d.json.gz'%shard)
    certs=json.load(gzip.open(cp,'rt')) if replay else None
    oracle=Oracle(replay,certs);models={};records=[]
    for q,e,F,branches in data:
        q=tuple(q);word=''.join(map(str,q));e=tuple(e)
        if word in HARD:records.append([list(q),list(e),False,'skipped-high-cost']);continue
        if q not in models:models[q]=Model(q,oracle)
        M=models[q];assert M.es[F]==e
        ok=all(M.solve(F,tuple(C)) for C in branches)
        records.append([list(q),list(e),ok,'exact' if ok else 'unclosed'])
    fn=out/('replay-%d.json'%shard if replay else 'discovery-%d.json'%shard)
    fn.write_text(json.dumps(records,separators=(',',':')))
    if not replay:
        with gzip.open(cp,'wt') as f:json.dump(oracle.certs,f,separators=(',',':'))
    else:
        expected=json.loads((out/('discovery-%d.json'%shard)).read_text())
        assert records==expected, 'discovery/replay branch mismatch'
    print('PASS' if replay else 'DISCOVERY','shard',shard,'closed',sum(x[2] for x in records),'of',len(records),'stats',dict(oracle.stats))

def summarize(outdir,shards):
    rows=[]
    for i in range(shards):rows+=json.loads((Path(outdir)/('replay-%d.json'%i)).read_text())
    assert len(rows)==1068 and len({(tuple(q),tuple(e)) for q,e,_,_ in rows})==1068
    n=sum(x[2] for x in rows)
    print('EXACT COORDINATE REPLAY additional placements',n,'combined',9903+n,'remaining',1068-n)
    print('PASS all discovery claims reproduced without invoking a numerical solver')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('mode',choices=('prepare','discover','replay','summarize'));p.add_argument('--input',default='residual.json');p.add_argument('--out',default='certificates');p.add_argument('--shard',type=int,default=0);p.add_argument('--shards',type=int,default=4);a=p.parse_args()
    if a.mode=='prepare':prepare(a.input)
    elif a.mode=='summarize':summarize(a.out,a.shards)
    else:run(a.input,a.shard,a.shards,a.out,a.mode=='replay')
