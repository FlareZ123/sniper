"""Exact closure of the 72 mixed degree-four/five two-cut residuals.
Python 3, NetworkX graph atlas and NumPy integer DP. No floating point.
Depends on nb45_cactus_profiles34.py and its virtual-rank dependency.
"""
from nb45_cactus_profiles34 import *
from itertools import product, combinations
from collections import Counter
import math
import networkx as nx

D=-AR
INV=sum(w/sp[0] for w,sp in zip((THETA,1-THETA),SPECS))
assert D==INV/36

def det(a):
    n=len(a)
    if not n:return 1
    last=1
    for k in range(n-1):
        p=a[k][k]
        if p==0:return 0
        assert p>0
        for i in range(k+1,n):
            for j in range(k+1,n):
                z=a[i][j]*p-a[i][k]*a[k][j]
                a[i][j],rem=divmod(z,last);assert rem==0
        last=p
    return a[-1][-1]

def trees(mask,n,edges):
    vs=[v for v in range(n) if mask>>v&1]
    ix={v:i for i,v in enumerate(vs)};m=len(vs);a=[[0]*m for _ in vs]
    for u,v,t,c in edges:
        if u in ix and v in ix:
            i,j=ix[u],ix[v]
            a[i][i]+=c;a[j][j]+=c;a[i][j]-=c;a[j][i]-=c
    return det([row[:-1] for row in a[:-1]])

def reserve(g,a,b,ds,gamma):
    n=len(g)
    es=[(x,y,ds[x]+ds[y]-8,(66,60,55)[ds[x]+ds[y]-8]) for x,y in g.edges()]
    m=len(es)
    if a!=b:es.append((a,b,-1,gamma))
    full=(1<<n)-1
    z=[0]+[trees(mask,n,es) for mask in range(1,full+1)]
    Z=z[full];assert Z>0
    w=[0]*len(es);N3=0;ext=F(0)
    for mask in range(1,1<<(n-1)):
        zz=z[mask]*z[full^mask]
        if not zz:continue
        ix=[i for i,(x,y,t,c) in enumerate(es) if ((mask>>x)^(mask>>y))&1]
        K=len(ix);assert K>=3
        for i in ix:
            _,_,t,c=es[i];w[i]+=zz*c
            if K==3:N3+=zz*c
            elif i<m:
                ext+=zz*c*(2*R[t]*INV/3*(F(1,3)-F(1,K))-D)
    assert sum(w)==(n-1)*Z
    out=D*(n-1-F(N3,Z))+ext/Z
    for i in range(m):
        t=es[i][2];p=F(w[i],Z);assert 0<=p<=1
        # Do not clip even if a relaxed endpoint has p<ell.
        out+=(A[t]*(1-p)+CS[t])*(p-ELL[t])
    return out

def census():
    best={};ct=Counter()
    for g in nx.graph_atlas_g():
        n=len(g)
        if not 3<=n<=6:continue
        if not nx.is_connected(g) or list(nx.bridges(g)):continue
        h=[g.degree(v) for v in range(n)]
        if min(h)<2 or max(h)>5 or 2*g.number_of_edges()<4*n-5:continue
        perms=[tuple(p[v] for v in range(n)) for p in
               nx.algorithms.isomorphism.GraphMatcher(g,g).isomorphisms_iter()]
        seen=set()
        for a in range(n):
            for b in range(a,n):
                base=h.copy();base[a]+=1;base[b]+=1
                if max(base)>5:continue
                mand=[max(0,4-x) for x in base];B=sum(mand)
                if B>3:continue
                d=[x+y for x,y in zip(base,mand)]
                es=list(g.edges())+[(a,b)]
                if any(sum(((mask>>x)^(mask>>y))&1 for x,y in es)<3
                       for mask in range(1,1<<(n-1))):continue
                low=[i for i in range(n) if d[i]==4]
                for extra in range(min(3-B,len(low))+1):
                    for high in combinations(low,extra):
                        ds=d.copy()
                        for v in high:ds[v]+=1
                        col=tuple((ds[v]-4)*3+(v==a)+(v==b) for v in range(n))
                        key=min(tuple(col[p[v]] for v in range(n)) for p in perms)
                        if key in seen:continue
                        seen.add(key);ct[n]+=1
                        key=(n,sum(x==5 for x in ds),B+extra)
                        val=min(reserve(g,a,b,ds,0),reserve(g,a,b,ds,33))
                        if key not in best or val<best[key]:best[key]=val
    assert [ct[j] for j in range(4,7)]==[4,45,466] and sum(ct.values())==515
    print('small atlas configurations',sum(ct.values()),dict(ct),flush=True)
    return best

def cutscore(j,u,b,L):
    X=(j-u,u,b,2);M=(j*(j-1)-4*j-u+b+2)//2
    c0=F(4)-F(12,L+1)
    den=math.lcm(*((c0-F(4)+F(12,k)).denominator for k in range(3,L+1)),c0.denominator)
    ws={k:int((c0-F(4)+F(12,k))*den) for k in range(3,L+1)}
    @lru_cache(None)
    def sub(x):
        return tuple(y for y in product(*(range(v+1) for v in x)) if y[0]+y[1]>0)
    def minus(x,y):return tuple(a-b for a,b in zip(x,y))
    def n(x):return x[0]+x[1]
    def lo(x):
        a=n(x);h=x[1];c=x[2];e=x[3]
        return max(3,a*(5-a)+h-c-2*(e==2),a*(j-a)-M+(e==1)) if a<j else 0
    def hi(x):
        a=n(x)
        return min(a*(j-a)+(x[3]==1),4*a+x[1]-x[2]) if a<j else 0
    def local_ok(x):
        a=n(x);return a>0 and x[2]+x[3]<=3*a+x[1]
    @lru_cache(None)
    def feasible(x,k):
        if n(x)==j or not local_ok(x):return False
        y=minus(X,x)
        return local_ok(y) and lo(x)<=k<=hi(x) and lo(y)<=k<=hi(y) and (x[1]-x[2]-k)%2==0
    @lru_cache(None)
    def forest(x):
        if not n(x):return {0:0} if x==(0,0,0,0) else {}
        out={}
        for y in sub(x):
            if not local_ok(y):continue
            f=forest(minus(x,y))
            if not f:continue
            for k in range(3,L+1):
                if not feasible(y,k):continue
                v=root(y,k)
                if v<0:continue
                v+=ws[k]
                for t,w in f.items():
                    h=t+k;out[h]=max(out.get(h,-1),w+v)
        return out
    @lru_cache(None)
    def root(x,k):
        if k and not feasible(x,k):return -1
        best=-1
        for y in sub(x):
            if not local_ok(y):continue
            low=lo(y);high=hi(y)
            if low>high:continue
            for P,v in forest(minus(x,y)).items():
                bound=min(high,k+P);par=(y[1]-y[2])%2
                if (k+P)%2!=par:continue
                if bound%2!=par:bound-=1
                if bound<low:continue
                best=max(best,v)
        return best
    ans=root(X,0);assert ans>=0,(X,L)
    # Free the mutually recursive caches immediately.
    root.cache_clear();forest.cache_clear();sub.cache_clear();feasible.cache_clear()
    return F(ans,den),c0

@lru_cache(None)
def cutreserve(j,u,b):
    m=(4*j+u-b-2)//2;l=min(j-1,3*((j+b+4)//5)-1)
    if l<1:return F(0)
    rp=min(F(3*m,20),F(3,5)*l);vmax=rp/(1+rp)
    val=F(0)
    for L in (3,4):
        sc,c=cutscore(j,u,b,L)
        val=max(val,D*(c*(j-1)-sc-(c-1)*vmax))
    return val+chord_slack(j,u,b,1)

def improve(j,u,b,s,small):
    if s==1 and 2<=j<=6:return small.get((j,u,b))
    val=D*rank(j,u,b,s)+chord_slack(j,u,b,s)
    if s==1 and 7<=j<=16:val=max(val,cutreserve(j,u,b))
    return val

def gen_final(Q=48,Kmax=3):
    small=census();p={}
    for j in range(1,Q+1):
        for b in range(Kmax+1):
            for s in range(1,min((5*j-b)//2,Q-j)+1):
                d=b+2*s;best=None
                for u in range(d%2,j+1,2):
                    if not max(2,j*(5-j)+u)<=d<=4*j+u:continue
                    res=improve(j,u,b,s,small)
                    if res is None:continue
                    x=floor((-(AQ*j+AT*u+AN+AD*d+ALOW*int(j==1 and u==0))+res)*SCALE)
                    if best is None or x<best:best=x
                if best is not None:p[j,b,s]=best
    return p

if __name__=='__main__':
    targets=[(q,k) for k,lo,hi in [(1,10,48),(2,9,33),(3,9,16)] for q in range(lo,hi+1)]
    assert len(targets)==72
    p=gen_final();print('profiles',len(p),flush=True)
    assert len(p)==3221
    best=stage2(p,48,3,targets,lams=(0,5_000_000,20_000_000,40_000_000))
    worst=max(best.items(),key=lambda z:z[1]);print('worst',worst,flush=True)
    assert worst==((15,2),-F(101249320157,27736500000000))
    assert all(v<0 for v in best.values())
    print('PASS: all 72 residual pairs, mixed 4/5 closure',flush=True)
