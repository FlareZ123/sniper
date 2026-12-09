#!/usr/bin/env python3
"""Exact six-vertex flow-support rank with arbitrary rooted factors.
Uses networkx for small graph operations and SymPy for rational RREF.
Enumerates the entire labeled six-vertex mask space independently.
"""
import itertools as it
from collections import defaultdict
from functools import lru_cache
from math import comb
import networkx as nx
import sympy as sp

@lru_cache(None)
def edges(n): return tuple(it.combinations(range(n),2))
@lru_cache(None)
def ep(n): return {e:j for j,e in enumerate(edges(n))}
@lru_cache(None)
def perms(n):
    return [(tuple(1<<ep(n)[tuple(sorted((p[u],p[v])))] for u,v in edges(n)), tuple(1<<p[u] for u in range(n))) for p in it.permutations(range(n))]
@lru_cache(None)
def canon(n, mask, root=0):
    js=[j for j in range(len(edges(n))) if mask>>j&1]
    rs=[j for j in range(n) if root>>j&1]
    return min((sum(a[j] for j in js),sum(b[j] for j in rs)) for a,b in perms(n))

def graph(n,mask):
    G=nx.Graph(); G.add_nodes_from(range(n)); G.add_edges_from(e for j,e in enumerate(edges(n)) if mask>>j&1); return G
@lru_cache(None)
def bridgeless(n,mask):
    G=graph(n,mask)
    return min(dict(G.degree()).values())>=2 and not list(nx.bridges(G))

def types6():
    inc=[sum(1<<j for j,e in enumerate(edges(6)) if v in e) for v in range(6)]
    remain={m for m in range(1<<15) if min((m&i).bit_count() for i in inc)>=2}
    total=len(remain); reps=[]
    while remain:
        m=min(remain); js=[j for j in range(15) if m>>j&1]
        orb={sum(a[j] for j in js) for a,b in perms(6)}
        assert min(orb)==m and orb<=remain
        remain.difference_update(orb); reps.append(m)
    types=sorted(reps,key=lambda m:(m.bit_count(),m))
    assert len(types)==62 and sum(bridgeless(6,m) for m in types)==61
    print('labeled min-degree-two masks',total,'types',len(types))
    return types

def ccount(n,E):
    P=list(range(n))
    def root(u):
        while P[u]!=u: u=P[u]
        return u
    for u,v in E: P[root(u)]=root(v)
    return len({root(u) for u in range(n)})

def poly(mask):
    L=[e for j,e in enumerate(edges(6)) if mask>>j&1]; e=len(L)
    if not bridgeless(6,mask): return [0]*26
    f=[0]*11
    for k in range(e+1):
        for S in it.combinations(L,k): f[k-6+ccount(6,S)]+=(-1)**(e-k)
    c=[0]*26
    for d,fd in enumerate(f):
        for j in range(d+1): c[e+j]+=fd*comb(d,j)*(-1)**(d-j)
    return c

def local(E,A,R):
    p=len(A); i={v:j for j,v in enumerate(A)}
    mask=sum(1<<ep(p)[tuple(sorted((i[u],i[v])))] for u,v in E if u in i and v in i)
    r=sum(1<<i[v] for v in R)
    return (p,*canon(p,mask,r))

def rows6(types):
    clique=defaultdict(lambda:[0]*len(types)); old=defaultdict(lambda:[0]*len(types)); arbitrary=defaultdict(lambda:[0]*len(types))
    for j,m in enumerate(types):
        ES={tuple(sorted(e)) for e in graph(6,m).edges()}
        for p,q in [(3,3),(3,4),(3,5),(4,4),(4,5),(5,5)]:
            s=p+q-6
            for A0 in it.combinations(range(6),p):
                A=set(A0); X=set(range(6))-A
                for R0 in it.combinations(A0,s):
                    R=set(R0); B=X|R
                    if any(tuple(sorted((u,v))) in ES for u in A-R for v in X): continue
                    PA={e for e in ES if set(e)<=A}; QB={e for e in ES if set(e)<=B}
                    re=sorted(PA & QB)
                    if len(re)==comb(s,2):
                        P=local(PA,A0,R0); Q=local(QB,sorted(B),R0)
                        key=(s,P,Q); clique[key][j]+=1
                        if bridgeless(P[0],P[1]) and bridgeless(Q[0],Q[1]): old[key][j]+=1
                    if s not in (2,3): continue
                    for choices in it.product(range(3),repeat=len(re)):
                        if len(re)==comb(s,2) and all(c==0 for c in choices): continue
                        F=PA-{e for e,c in zip(re,choices) if c==1}; H=QB-{e for e,c in zip(re,choices) if c==2}
                        P=local(F,A0,R0); Q=local(H,sorted(B),R0)
                        arbitrary[(s,P,Q)][j]+=1
    return clique,old,arbitrary

def info(types,A):
    M,p=sp.Matrix(A).rref(); ids=[types[next(j for j,x in enumerate(M.row(i)) if x)] for i in range(len(p)) if sum(bool(x) for x in M.row(i))==1]
    return len(p),len(ids),[hex(m) for m in types if m not in ids]

if __name__=='__main__':
    types=types6(); cols=list(zip(*(poly(m) for m in types))); clique,old,arbitrary=rows6(types)
    def select(d,s): return [r for k,r in d.items() if k[0]<=s]
    def check(name,A,expected):
        res=info(types,A); assert res[:2]==expected,(name,res,expected); print(name,'rank/individual',res[:2],'remaining',res[2],flush=True)
    check('prior edge',list(cols)+select(old,2),(47,37))
    check('prior triangle',list(cols)+select(old,3),(51,41))
    check('all edge factors',list(cols)+select(clique,2),(48,38))
    check('all triangle factors',list(cols)+select(clique,3),(52,42))
    check('edge/nonedge transitive',list(cols)+select(clique,2)+select(arbitrary,2),(58,50))
    check('also triangle transitive',list(cols)+select(clique,3)+select(arbitrary,2),(60,55))
    check('3-set homogeneous',list(cols)+select(clique,3)+select(arbitrary,3),(62,62))
