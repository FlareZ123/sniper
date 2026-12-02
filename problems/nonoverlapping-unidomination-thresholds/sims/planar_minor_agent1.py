#!/usr/bin/env python3
"""Finite diagnostics for the minor-exclusion packing argument (Python 3 + networkx)."""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
from math import comb
from random import Random
import networkx as nx


def sample_potential(edges, conflicts, p, cap, assigned):
    """Exact conditional expectation of sample size minus overcounted deletions."""
    prob = [p if x is None else Fraction(x) for x in assigned]
    ans = sum(prob) - 2*sum(prob[i]*prob[j] for i,j in conflicts)
    incid = {}
    for i, e in enumerate(edges):
        for v in e:
            incid.setdefault(v, []).append(i)
    for indices in incid.values():
        a = sum(assigned[i] == 1 for i in indices)
        b = sum(assigned[i] is None for i in indices)
        ans -= sum(Fraction(a+k)*comb(b,k)*p**k*(1-p)**(b-k)
                   for k in range(max(0,cap-a+1), b+1))
    return ans


def conditional_sample(edges, conflicts, p, cap):
    a = [None]*len(edges)
    initial = sample_potential(edges, conflicts, p, cap, a)
    for i in range(len(a)):
        a[i] = 0
        z0 = sample_potential(edges, conflicts, p, cap, a)
        a[i] = 1
        z1 = sample_potential(edges, conflicts, p, cap, a)
        if z0 >= z1:
            a[i] = 0
    chosen = {i for i,x in enumerate(a) if x}
    deg = {}
    for i in chosen:
        for v in edges[i]:
            deg[v] = deg.get(v,0)+1
    bad = {i for i in chosen if any(deg[v]>cap for v in edges[i])}
    for i,j in conflicts:
        if i in chosen and j in chosen:
            bad.update((i,j))
    keep = chosen-bad
    assert len(keep) >= initial
    assert all(not ({i,j}<=keep) for i,j in conflicts)
    assert all(sum(v in edges[i] for i in keep)<=cap for v in deg)
    return keep,initial


def max_nominal(edges):
    """Exact optimum for rank <=2 (parallel edge instances share weight)."""
    g=nx.Graph()
    for i,e in enumerate(edges):
        x,y = tuple(e) if len(e)==2 else (next(iter(e)),('dummy',i))
        g.add_edge(x,y,weight=len(e)+1,index=i)
    return {g[x][y]['index'] for x,y in nx.max_weight_matching(g)}


def constructive_planar(g):
    """A direct implementation of the rank-two proof; not optimized."""
    n=len(g)
    if n==0:return set(),0
    N={v:set(g[v])|{v} for v in g}
    q=1
    while q**16<8*n:q+=1
    T=q**8
    def score(R):
        out=set()
        for v in R:
            assert not (out&N[v])
            out |= N[v]
        return len(out)
    v=max(g,key=lambda x:len(N[x]))
    if len(N[v])>=T:return {v},0
    S=set(); covered=set()
    for v in g:
        if not (N[v]&covered):
            S.add(v);covered|=N[v]
    if score(S)>=T:return S,0
    C=covered|{v for v in g if len(g[v])>=q*q}
    W={v for v in g if v not in C and len(g[v])<=q and 1<=len(N[v]&C)<=2}
    R=set(); iterations=0
    while True:
        iterations+=1
        if score(R)>=T:return R,iterations
        b={v:sum(bool(N[v]&N[w]) for w in R) for v in C}
        good=C-{v for v in C if b[v]>q**7}
        vertices=sorted(v for v in W if N[v]&C<=good)
        if not vertices:return max((S,R),key=score),iterations
        es=[frozenset(N[v]&C) for v in vertices]
        D=max(sum(v in e for e in es) for v in good)
        p=Fraction(q**3,max(D,q**7))
        extra=[(i,j) for i,j in combinations(range(len(vertices)),2)
               if (N[vertices[i]]&N[vertices[j]])-C]
        keep,_=conditional_sample(es,extra,p,q**3+q*q)
        ids=sorted(keep)
        R1={vertices[ids[i]] for i in max_nominal([es[j] for j in ids])}
        score(R1)
        nominal=lambda X:sum(len(N[v]&C)+1 for v in X)
        if nominal(R1)>nominal(R):
            R=R1
            continue
        v=max(good,key=lambda x:sum(x in e for e in es))
        joined={v}|{w for w in R if not (N[w]&N[v])}
        return max((S,R,R1,joined),key=score),iterations


def mul(a,b,q):
    if q!=4:return a*b%q
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a&4:a^=7
    return z


def projective(q):
    P=[(1,a,b) for a in range(q) for b in range(q)]+[(0,1,a) for a in range(q)]+[(0,0,1)]
    def dot(u,v):
        z=[mul(a,b,q) for a,b in zip(u,v)]
        return z[0]^z[1]^z[2] if q==4 else sum(z)%q
    L=[frozenset(i for i,p in enumerate(P) if dot(p,v)==0) for v in P]
    assert all(len(e)==q+1 for e in L)
    assert all(len(e&f)==1 for e,f in combinations(L,2))
    assert all(sum(i in e for e in L)==q+1 for i in range(len(P)))
    return L


def hub_assignments(q,L):
    h=len(L)
    if q==2:return [frozenset((0,))]*h,1
    if q==3:
        k=3;groups=[frozenset({0,1,2}-{i}) for i,c in enumerate((5,4,4)) for _ in range(c)]
    else:
        assert q==4;k=5
        groups=[frozenset((0,1))]*3+[frozenset((i,j,l)) for i in (0,1) for j,l in combinations((2,3,4),2) for _ in range(3)]
    rng=Random(q)
    for _ in range(10000):
        rng.shuffle(groups)
        if all(any(v in groups[i] for i in e) for v in range(k) for e in L):
            assert all(x&y for x,y in combinations(groups,2))
            return list(groups),k
    raise AssertionError('assignment not found')


def block_graph(q,a,b):
    L=projective(q);groups,k=hub_assignments(q,L);h=len(L)
    g=nx.complete_graph(k);allowed=list(g)
    for j in range(a):
        P=list(range(k+j*h*(b+1),k+j*h*(b+1)+h))
        allowed+=P
        for i,p in enumerate(P):
            for v in groups[i]:g.add_edge(v,p)
        for i,e in enumerate(L):
            for l in range(b):
                d=k+j*h*(b+1)+h+i*b+l
                if l==0:allowed.append(d)
                for p in e:g.add_edge(d,P[p])
    return g,allowed,L,groups,k


def exact_pack(g,allowed=None):
    if allowed is None:allowed=list(g)
    N=[set(g[v])|{v} for v in allowed]
    w=list(map(len,N))
    mask=[sum(1<<j for j,T in enumerate(N) if S&T) for S in N]
    @lru_cache(None)
    def go(s):
        if not s:return 0
        i=max((j for j in range(len(N)) if s>>j&1),key=lambda j:(mask[j]&s).bit_count())
        return max(go(s^(1<<i)),w[i]+go(s&~mask[i]))
    return go((1<<len(N))-1)


def main():
    rng=Random(9367);samples=0;hchecks=0
    for _ in range(160):
        r=rng.randint(2,5); m=rng.randint(1,11)
        es=[frozenset(rng.sample(range(8),rng.randint(1,r))) for _ in range(m)]
        conflicts=[(i,j) for i,j in combinations(range(m),2) if rng.random()<.2]
        p=Fraction(rng.randint(1,4),5);cap=rng.randint(1,5)
        keep,z=conditional_sample(es,conflicts,p,cap)
        # Independently enumerate the original probability space.
        ex=Fraction(0)
        for s in range(1<<m):
            a=[(s>>i)&1 for i in range(m)]
            zz=sum(a)-2*sum(a[i]*a[j] for i,j in conflicts)
            for v in range(8):
                d=sum(a[i] for i,e in enumerate(es) if v in e)
                if d>cap:zz-=d
            ex+=zz*p**sum(a)*(1-p)**(m-sum(a))
        assert z==ex;samples+=1
        # Uniform fractional matching, checked against exact weighted matching.
        D=max(sum(v in e for e in es) for v in range(8))
        best=0
        for s in range(1<<m):
            covered=set();w=0
            for i,e in enumerate(es):
                if s>>i&1:
                    if e&covered:break
                    covered|=e;w+=len(e)+1
            else:best=max(best,w)
        assert best*D*(r*r-r+1)>=r*(r+1)*m;hchecks+=1
    atlas=0;iters=0
    for g in nx.graph_atlas_g():
        if not nx.check_planarity(g)[0]:continue
        S,k=constructive_planar(g)
        N=[set(g[v])|{v} for v in S]
        assert all(not (a&b) for a,b in combinations(N,2))
        assert sum(map(len,N))<=exact_pack(g)
        atlas+=1;iters+=k
    blocks=0
    for q in (2,3,4):
        for a,b in ((1,1),(1,3),(2,2),(3,1)):
            g,allowed,L,groups,k=block_graph(q,a,b)
            r=q+1;h=len(L)
            pred=max(max(len(g[v])+1 for v in range(k)),a*(r+1)+r*b+max(map(len,groups))+1)
            assert len(g)==k+a*h*(b+1)
            assert exact_pack(g,allowed)==pred
            blocks+=1
        print('projective',q,'hub sets', [sorted(x) for x in groups])
    print('PASS conditional samples',samples,'rank rounding checks',hchecks,'planar atlas graphs',atlas,'iterations',iters,'projective blocks',blocks)

if __name__=='__main__':main()
