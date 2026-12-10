#!/usr/bin/env python3
"""Exact rational regression tests for fixed-size weighted star switching.

All matchings are enumerated by edge labels; repeated edge supports are allowed.
No external packages. The large linear-design test checks a nonvacuous star
bound without enumerating its exponentially many matchings.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import permutations
from random import Random
from math import factorial


def prod(xs):
    p = F(1)
    for x in xs:
        p *= x
    return p


def check(n, edges, weights):
    k = len(edges[0]); r = k - 1
    E = [frozenset(e) for e in edges]
    assert all(len(e) == k and e <= set(range(n)) for e in E)
    assert all(w > 0 for w in weights)
    D = max(sum((w for e,w in zip(E,weights) if v in e),F(0)) for v in range(n))
    C = max(sum((w for e,w in zip(E,weights) if {u,v} <= e),F(0))
            for u in range(n) for v in range(u+1,n))
    linear = all(len(e & f) <= 1 for i,e in enumerate(E) for f in E[i+1:])
    cs = [C*(1+j*(k-1)) if linear else C*(j+1)*(k-1) for j in range(r)]
    L = sum(cs)
    ms = []
    def visit(i, occ, chosen, w):
        if i == len(E):
            ms.append((tuple(chosen),occ,w)); return
        visit(i+1,occ,chosen,w)
        if not (occ & E[i]):
            visit(i+1,occ|E[i],chosen+[i],w*weights[i])
    visit(0,frozenset(),[],F(1))
    N=defaultdict(F); SA=defaultdict(F); ST=defaultdict(F); SC=defaultdict(F)
    nonvacuous=0; stars=0
    for M,occ,w in ms:
        m=len(M); s=n-k*m; S=set(range(n))-occ
        free=[i for i,e in enumerate(E) if not e&occ]
        A=sum((weights[i] for i in free),F(0))
        N[m]+=w; SA[m]+=w*A
        if s:
            deg={v:sum((weights[i] for i in free if v in E[i]),F(0)) for v in S}
            T=F(0); W=F(0); Wj=[defaultdict(F) for _ in range(r)]
            for i in free:
                for piv in permutations(sorted(E[i]),r):
                    wt=weights[i]/factorial(r)
                    q=wt*prod(max(F(0),1-cs[j]/deg[v]) for j,v in enumerate(piv))
                    W+=q
                    for j,v in enumerate(piv): Wj[j][v]+=q
                    def branches(j, used, p, inds):
                        nonlocal T,stars
                        if j==r:
                            T+=wt*p; stars+=1
                            Mp=tuple(sorted(M+tuple(inds)))
                            assert all(not(E[x]&E[y]) for a,x in enumerate(Mp) for y in Mp[a+1:])
                            assert len(E[i]-set().union(*(E[x] for x in Mp)))==1
                            removed=tuple(x for x in Mp if E[x]&E[i])
                            assert set(removed)==set(inds)
                            return
                        v=piv[j]
                        for f in free:
                            if v in E[f] and E[f]&E[i]=={v} and not E[f]&used:
                                branches(j+1,used|E[f],p*weights[f],inds+[f])
                    branches(0,frozenset(),F(1),[])
            # Thinned incidence marginals: exact mass and domination.
            assert W>=max(F(0),k*A-L*s)
            for j in range(r):
                assert sum(Wj[j].values(),F(0))==W
                assert all(x<=max(F(0),deg[v]-cs[j]) for v,x in Wj[j].items())
            assert T>=s*max(F(0),k*A/s-L)**k
            assert T*s**r>=W**k
            nonvacuous+=int(k*A>L*s)
            ST[m]+=w*T
        # Reverse: central edge has exactly one vacant vertex and r distinct
        # covering edge labels, each meeting it at exactly one vertex.
        for i,e in enumerate(E):
            if len(e-occ)==1:
                covers=[j for j in M if E[j]&e]
                if len(covers)==r and all(len(E[j]&e)==1 for j in covers):
                    SC[m]+=w*weights[i]
    nu=max(N)
    for m in range(nu+1):
        assert SA[m]==(m+1)*N[m+1]
        assert ST[m]==SC[m+r]
        s=n-k*m; a=SA[m]/N[m]
        if s:
            assert ST[m]>=N[m]*s*max(F(0),k*a/s-L)**k
        sm=max(0,s-k*r)
        t=D*F(s**(k-1)*sm,k**k*prod(range(m+1,m+r+1)))
        assert a<=t+L*s
    return len(ms),stars,nonvacuous


def main():
    rng=Random(11320261210)
    examples=[]
    # Exact parallel and nonlinear weighted cases, including disjoint edges.
    examples.append((8,[(0,1,2),(0,1,2),(0,3,4),(1,5,6),(2,6,7),(3,5,7)],
                     list(map(F,['1/2','2','3/5','4/3','5/7','3']))))
    for k in (2,3,4,5):
        for _ in range(20):
            n=rng.randrange(k+2, min(15,3*k+4)); m=rng.randrange(4,11)
            E=[tuple(sorted(rng.sample(range(n),k))) for _ in range(m)]
            W=[F(rng.randrange(1,8),rng.randrange(1,8)) for _ in E]
            examples.append((n,E,W))
    # Explicit high-degree linear graphs (k=2) and a small Steiner triple system.
    for n in (5,6,7):
        E=[(u,v) for u in range(n) for v in range(u+1,n)]
        examples.append((n,E,[F(1)]*len(E)))
    E=sorted({tuple(sorted((u,v,u^v))) for u in range(1,8) for v in range(u+1,8)})
    E=[tuple(x-1 for x in e) for e in E]
    examples.append((7,E,[F(1)]*len(E)))
    totals=[0,0,0]
    for n,E,W in examples:
        for j,t in enumerate(check(n,E,W)): totals[j]+=t
    # Nonvacuous high-degree linear triple-system star count. In PG(h-1,2),
    # every two points have a unique third. For each central edge and pair
    # of pivots, each first alternative excludes exactly two second ones.
    for h in range(4,11):
        n=2**h-1; d=(n-1)//2; A=n*d//3
        assert 3*A*(d-1)*(d-3)>=n*max(0,d-4)**3
    print(f'{len(examples)} examples, {totals[0]} matching states, '
          f'{totals[1]} ordered star choices, {totals[2]} nonvacuous state bounds; '
          '7 exact high-degree STS formulas: PASS')

if __name__=='__main__': main()
