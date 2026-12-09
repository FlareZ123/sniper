"""Exact independent endpoint-subset / small multiset oracle for the pivot solver."""
from itertools import combinations,combinations_with_replacement
from math import inf
import random
import networkx as nx
from hub_pivot_agent4 import optimum,bounded_optimum


def data(T):
    V=list(T);P=[(u,v) for i,u in enumerate(V) for v in V[i:]]
    routes={p:tuple(nx.shortest_path(T,*p)) for p in P}
    return P,routes


def evaluate(T,R,cover,paths,K,ec,vc,ce,cv,cp):
    seen=set();H={v:0 for v in T};z=H.copy();b=H.copy();load={frozenset(e):0 for e in T.edges}
    paths=[tuple(nx.shortest_path(T,*p)) for p in paths]
    for r in R:
        sig=tuple(i for i,p in enumerate(paths) if r in p)
        if sig in seen or (cover and not sig):return inf
        seen.add(sig)
    for p in paths:
        if len(p)==1:
            b[p[0]]+=1
            if b[p[0]]>1:return inf
        else:
            z[p[0]]+=1;z[p[-1]]+=1
            for v in p:H[v]+=1
            for u,v in zip(p,p[1:]):load[frozenset((u,v))]+=1
    if any(H[v]+b[v]>min(K,cv.get(v,K)) or z[v]+2*b[v]>cp.get(v,2*K) for v in T):return inf
    if any(d>min(K,ce.get(e,K)) for e,d in load.items()):return inf
    return sum(ec[e](d) for e,d in load.items())+sum(vc[v](H[v],z[v],b[v]) for v in T)


def brute(T,R,cover,K,ec,vc,ce,cv,cp,multi=False):
    P,_=data(T);best=inf
    # Every path has at least one vertex visit, so bounded load K allows <= nK paths.
    for k in range((len(T)*K if multi else K)+1):
        it=combinations_with_replacement(P,k) if multi else combinations(P,k)
        for x in it:
            best=min(best,evaluate(T,R,cover,x,K,ec,vc,ce,cv,cp))
    return best


def main():
    rng=random.Random(741284);mon=mul=0;feas=0
    for n in range(1,7):
        for rep in range(35 if n<6 else 15):
            T=nx.random_labeled_tree(n,seed=rng.randrange(10**9)) if n>1 else nx.empty_graph(1)
            R={v for v in T if rng.random()<.78};cover=bool(rng.randrange(2));K=max(0,len(R)-int(not cover))
            ec={frozenset(e):(lambda d,a=rng.randrange(5):a*d*d) for e in T.edges}
            vc={}
            for v in T:
                a,c,s,q=[rng.randrange(5) for _ in range(4)];cap=rng.randrange(1,4*K+2)
                vc[v]=lambda H,z,b,a=a,c=c,s=s,q=q,cap=cap: inf if H+z+2*b>cap else a*H*H+c*z*z+s*b+q*(H+z+b)**2
            ce={frozenset(e):rng.randrange(K+1) for e in T.edges if rng.random()<.28}
            cv={v:rng.randrange(K+1) for v in T if rng.random()<.28}
            cp={v:rng.randrange(2*K+1) for v in T if rng.random()<.28}
            expected=brute(T,R,cover,K,ec,vc,ce,cv,cp)
            got,X=optimum(T,R,cover,edge_cost=ec,vertex_cost=vc,edge_cap=ce,vertex_cap=cv,endpoint_cap=cp)
            assert got==expected,(n,R,cover,expected,got,X)
            if got!=inf:
                feas+=1;assert len(X)<=K and len({frozenset(p) for p in X})==len(X)
                assert evaluate(T,R,cover,X,K,ec,vc,ce,cv,cp)==got
            mon+=1
    # Arbitrary nonmonotone finite cost tables on bounded multisets, n <= 3.
    for n in range(1,4):
        T=nx.path_graph(n)
        for rep in range(30):
            K=rng.randrange(3);R={v for v in T if rng.random()<.7};cover=bool(rng.randrange(2))
            ec={frozenset(e):dict((d,rng.randrange(-3,6)) for d in range(K+1)).__getitem__ for e in T.edges}
            vc={v:(lambda H,z,b,C={(h,z,b):rng.randrange(-5,9) for h in range(K+1) for z in range(K+1) for b in (0,1)}:C[H,z,b]) for v in T}
            expected=brute(T,R,cover,K,ec,vc,{},{},{},True)
            got,X=bounded_optimum(T,K,R,cover,edge_cost=ec,vertex_cost=vc)
            assert got==expected,(n,K,R,cover,expected,got,X)
            if got!=inf:assert evaluate(T,R,cover,X,K,ec,vc,{},{},{})==got
            mul+=1
    print(f'{mon} monotone nonlinear distinct-family instances ({feas} feasible), {mul} nonmonotone bounded-multiset instances passed')

if __name__=='__main__':main()
