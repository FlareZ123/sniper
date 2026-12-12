"""Exact finite checks for the sharp (4,2) strong reconstruction theorem.
Python 3 and C++17 only. Run from any directory; assertions must be enabled.
"""
from functools import lru_cache
from itertools import product, permutations
from pathlib import Path
import subprocess
import tempfile
from symmetric_mixed_strong6 import (
    TYPES, bounded_comps, comps, idx, relation, components, contains,
    minimize, union, clear
)

WRONG_PAIR_TYPES = [(1,0),(0,2),(1,2),(2,0),(2,3)]

def pair_profiles(a=4):
    out=set()
    for i,j in WRONG_PAIR_TYPES:
        p=[1]*4;p[i]+=a-1;p[j]+=1
        r=[(p[0],1),(p[1],2),(2,1)]+[(p[z],1) for z in [2,3] if p[z]>1]+[(1,1)]*2
        for x in range(len(r)):
            for y in range(len(r)):
                if x==y and r[x][1]<2:continue
                v=tuple(sorted((u,v+(a-1)*(z==x)+(z==y)) for z,(u,v) in enumerate(r) if (u,v+(a-1)*(z==x)+(z==y))!=(1,1)))
                out.add(v)
    return sorted(out)

@lru_cache(None)
def graph(profile,p,T):
    """Same-right exact edges on left repeated count compositions."""
    W=sum(a for a,b in profile);C=T-W;e=T-2*p
    assert C>=0 and e>=0 and W==sum(b for a,b in profile)
    V=[tuple(x+2 for x in c) for c in comps(e,p)]; I={v:i for i,v in enumerate(V)}
    par=list(range(len(V))); rem=len(V);edges=0
    def root(x):
        while par[x]!=x:par[x]=par[par[x]];x=par[x]
        return x
    keys={}
    for w in product(range(p),repeat=len(profile)):
        X=[0]*p;Y=[0]*p;pos=[-1]*p
        for i,(l,(a,b)) in enumerate(zip(w,profile)):
            X[l]+=a;Y[l]+=b
            if b==1:pos[l]=i
        mins=[max(0,2-x) for x in X]; c=C-sum(mins)
        if c<0:continue
        XX=[x+u for x,u in zip(X,mins)];YY=[y+u for y,u in zip(Y,mins)]
        for z in comps(c,p):
            M=tuple(x+u for x,u in zip(XX,z));N=tuple(y+u for y,u in zip(YY,z))
            # A right singleton cannot lie in the common units: it would also
            # be a left singleton, excluded from these repeated-label counts.
            K=(N,tuple(pos[l] if v==1 else -1 for l,v in enumerate(N)))
            assert all(v!=1 or pos[l]>=0 for l,v in enumerate(N))
            i=I[M];old=keys.setdefault(K,i);a,b=root(i),root(old)
            if a!=b:par[a]=b;rem-=1;edges+=1
            if rem==1:break
        if rem==1:break
    return rem,edges

@lru_cache(None)
def cost(v,p):
    """Minimal left repeated mass for grouping special slots on <=p labels,
    with both shore counts repeated. Unassigned labels need two common units."""
    if not v:return 2*p
    if p==0:return 10000
    best=10000
    for mask in range(1,1<<len(v),2):
        x=sum(a for i,(a,b) in enumerate(v) if mask>>i&1)
        y=sum(b for i,(a,b) in enumerate(v) if mask>>i&1)
        rest=tuple(t for i,t in enumerate(v) if not mask>>i&1)
        best=min(best,x+max(0,2-min(x,y))+cost(rest,p-1))
    return best

@lru_cache(None)
def promotion(v,p):
    return min(cost(w[:i]+w[i+1:],p)
               for w in [v,tuple(sorted((b,a) for a,b in v))]
               for i,(x,y) in enumerate(w) if x==1 and y>1)

def check_graphs():
    V=pair_profiles();assert len(V)==22
    assert V[-1]==((2,2),(2,4),(4,2))
    assert all(any(min(a,b)==1 and a!=b for a,b in v) for v in V[:-1])
    edges=0
    for v in V[:-1]:
        for p in range(2,6):
            T=max(3*p+1,14);r,e=graph(v,p,T);assert r==1,(v,p,T,r);edges+=e
        # The large-k promotion uses all other special slots on one label.
        w=next(w for w in [v,tuple(sorted((b,a) for a,b in v))]
               if any(a==1 and b>1 for a,b in w))
        assert sum(a for a,b in w)<=11
        assert any(a==1 and b>1 and sum(y for x,y in w)-b>=2 for a,b in w)
    assert edges==7266
    print('84 large repeated-stratum cores, 7266 edges PASS')
    req=set();prom=0
    for k,n in [(2,11),(3,12),(4,13),(5,16)]:
        for q in range(2,k+1):
            for v in V[:-1]:
                C=n-sum(a for a,b in v)
                for l in range(q):
                    p=q-l;T=n-l
                    if p>=2:
                        assert C>=l
                        req.add((v,p,T));assert graph(v,p,T)[0]==1,(v,p,T)
                    if l>=1:
                        assert C>=l-1 and promotion(v,p)<=T;prom+=1
    assert len(req)==315 and sum(graph(*x)[1] for x in req)==17409 and prom==420
    print('315 small-base repeated graphs, 17409 edges, 420 promotion budgets PASS')

@lru_cache(None)
def star_profiles(n,m):
    """Every second packing modulo the stabilizer of the first marked packing."""
    P=[(0,1,2,3),(4,5)]+[(i,) for i in range(6,n)]
    special=[j for j in m if j>=2];strata=P[:2]+[P[j] for j in special]
    other=tuple(i for i in range(6,n) if i-4 not in special)
    if other:strata.append(other)
    caps=tuple(map(len,strata));ret=set()
    for a in bounded_comps(4,caps):
        for b in bounded_comps(2,tuple(c-x for c,x in zip(caps,a))):
            T=tuple(x for st,u in zip(strata,a) for x in st[:u])
            R=tuple(x for st,u,v in zip(strata,a,b) for x in st[u:u+v])
            Q=[T,R]+[(i,) for i in range(n) if i not in T and i not in R]
            p=list(range(n))
            def root(i):
                while p[i]!=i:p[i]=p[p[i]];i=p[i]
                return i
            for block in P+Q:
                for i in block[1:]:p[root(i)]=root(block[0])
            G={root(i):[0,0] for i in range(n)}
            for i,block in enumerate(P):G[root(block[0])][0]+=1+3*(i==m[0])+(i==m[1])
            for block in Q:G[root(block[0])][1]+=1
            ret.add(tuple(sorted(map(tuple,G.values()))))
    return tuple(sorted(ret))

@lru_cache(None)
def options(n,k,base):
    weights=set()
    for i in range(len(base)):
        for j in range(len(base)):
            if i==j and base[i][1]<2:continue
            weights.add(tuple(sorted((a,b+3*(l==i)+(l==j)) for l,(a,b) in enumerate(base))))
    return minimize({relation(n,k,v) for v in weights},len(idx(n,k)))

def target_pairs(n,m):
    return tuple(sorted([(4,1+3*(m[0]==0)+(m[1]==0)),(2,1+3*(m[0]==1)+(m[1]==1))]+[(1,1+3*(m[0]==i)+(m[1]==i)) for i in range(2,n-4)]))

def survivors(n,k,m):
    N=len(idx(n,k));target=relation(n,k,target_pairs(n,m))
    if not target:return (),target
    current=((),)
    for q in sorted(star_profiles(n,m),key=lambda q:(sum(x!=(1,1) for x in q),len(q),q)):
        os=options(n,k,q)
        if os==((),):continue
        current=minimize({u for a in current for b in os if not contains(u:=union(a,b,N),target,N)},N)
        if not current:break
    return current,target

def candidates(n,k):
    C=comps(n,k,1);N=len(C);I=idx(n,k)
    relabels=[[I[tuple(c[p] for p in perm)] for c in C] for perm in permutations(range(k))]
    full=(1<<N)-1;ret=[];counts=[]
    for m in TYPES:
        ss,t=survivors(n,k,m);fs=set()
        for r in ss:
            part=components(r,N);ids=sorted(set(part))
            groups=[sum(1<<j for j,x in enumerate(part) if x==i) for i in ids]
            for s in range(1,1<<(len(groups)-1)):
                f=sum(g for j,g in enumerate(groups) if s>>j&1)
                if all((f>>x&1)==(f>>y&1) for x,y in t):continue
                best=f
                for p in relabels:
                    h=sum(1<<p[j] for j in range(N) if f>>j&1)
                    best=min(best,h,full^h)
                fs.add(best)
        counts.append(len(fs));ret.extend((m,f) for f in sorted(fs))
    print('finite boundary',n,k,'cases by type',counts,flush=True)
    return ret

def check_boundaries():
    here=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'global')
        subprocess.run(['c++','-O3','-std=c++17',str(here/'quad_symmetric_global6.cpp'),'-o',exe],check=True)
        for n,k,expected in [(9,2,4),(10,2,2),(10,3,369),(11,3,2)]:
            cs=candidates(n,k);assert len(cs)==expected
            data=''.join(f'{a} {b} {f}\n' for (a,b),f in cs)
            r=subprocess.run([exe,str(n),str(k)],input=data,text=True,stdout=subprocess.PIPE,check=True)
            print(r.stdout.strip(),flush=True)
            assert r.stdout.strip()==f'CASES {expected} REMAIN 0'
            clear();options.cache_clear()
        exe2=str(Path(td)/'orders')
        subprocess.run(['c++','-O3','-std=c++17',str(here/'QuadWrongPair6.cpp'),'-o',exe2],check=True)
        subprocess.run([exe2],check=True)

if __name__=='__main__':
    check_graphs()
    check_boundaries()
