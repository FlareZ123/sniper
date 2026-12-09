#!/usr/bin/env python3
"""Exact finite checks for the rare marked-core decomposition and Rayleigh failure.
No numerical computation is used as evidence for the asymptotic theorems.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product, combinations
from math import comb, factorial
from random import Random

def tree_count(a):
    return 1 if a == 1 else a**(a-2)

def root_core(f, root, allowed):
    result = {root}
    for v in allowed:
        u, seen = v, set()
        while u in allowed and u not in seen:
            seen.add(u)
            u = f[u]
        if u == root:
            result.add(v)
    return result

def forest_roots(f, roots):
    out = {}
    for v in f:
        u, seen = v, set()
        while u not in roots and u not in seen:
            seen.add(u)
            u = f[u]
        if u not in roots:
            return None
        out[v] = u
    return out

def kernel(a, h, b):
    """Protected-root cluster b in a uniform Cayley tree after h deletions."""
    if h == 0:
        return Q(int(b == a))
    if not (1 <= b <= a-h):
        return Q(0)
    return (Q(h, a-b) * comb(a-h-1,b-1) *
            Q(b,a)**(b-1) * Q(a-b,a)**(a-h-b))

def exact_decomposition(N, roots, allowed):
    U = tuple(v for v in range(N) if v not in roots)
    q = len(roots)
    result = Counter()
    # Enumerate assignments of labels to full rooted components; no tree enumeration.
    # This is the multinomial coefficient-extraction identity in literal form.
    for alloc in product(range(q), repeat=len(U)):
        sets = [{v for v,j in zip(U,alloc) if j==i} for i in range(q)]
        a = tuple(1+len(s) for s in sets)
        h = tuple(len(s-allowed[i]) for i,s in enumerate(sets))
        w = 1
        for ai in a:
            w *= tree_count(ai)
        for b in product(*(range(1,ai-hi+1) for ai,hi in zip(a,h))):
            p = Q(w)
            for ai,hi,bi in zip(a,h,b):
                p *= kernel(ai,hi,bi)
            if p:
                result[a,b] += p
    return result

def literal(N, roots, allowed):
    U = tuple(v for v in range(N) if v not in roots)
    out = Counter()
    for par in product(range(N), repeat=len(U)):
        f = dict(zip(U,par))
        dest = forest_roots(f,roots)
        if dest is None:
            continue
        a = tuple(1+sum(r == u for r in dest.values()) for u in roots)
        b = tuple(len(root_core(f,u,E)) for u,E in zip(roots,allowed))
        out[a,b] += 1
    return out

def coefficient(N, M):
    # H_i=xH_(i-1) or Delta H_(i-1), exact coefficient recurrence.
    n = N-1
    p = [1]
    for i in range(1,n+1):
        if i not in M:
            p = [0]+p
        else:
            p = [p[j]-sum(p[k]*comb(k,j)*(-1)**(k-j)
                         for k in range(j,len(p))) for j in range(len(p)-1)]
            if not p:
                return 0
    return sum(c*N**j for j,c in enumerate(p))-sum(j*c*N**(j-1) for j,c in enumerate(p) if j)

def park(word, b):
    occupied=set()
    for i,w in enumerate(word,1):
        if w not in occupied:
            occupied.add(w); continue
        if i in b and w > 1 and w-1 not in occupied:
            occupied.add(w-1); continue
        for z in range(w+1,len(word)+1):
            if z not in occupied:
                occupied.add(z); break
        else:
            return False
    return True

def main():
    rng=Random(601)
    laws=0; cells=0; masses=0
    for N in range(1,7):
        for a in range(1,N+1):
            for h in range(a):
                assert sum(kernel(a,h,b) for b in range(1,a+1))==1
                masses += 1
        for q in range(1,N+1):
            for roots in combinations(range(N),q):
                U=set(range(N))-set(roots)
                variants=[tuple(set(U) for _ in roots),
                          tuple({v for v in U if v<r} for r in roots)]
                if N<=5 or q>=3:
                    variants += [tuple({v for v in U if rng.randrange(2)} for _ in roots)]
                for E in variants:
                    A=literal(N,roots,E)
                    B=exact_decomposition(N,roots,E)
                    assert A==B,(N,roots,E)
                    assert sum(A.values()) == (q*N**(N-q-1) if q<N else 1)
                    laws+=1;cells+=len(A)
    # Independent literal preference counts and finite differences.
    for n in range(2,7):
        subsets=[frozenset(c) for k in range(n) for c in combinations(range(2,n+1),k)]
        F={M:sum(park(w,M) for w in product(range(1,n+1),repeat=n)) for M in subsets}
        for M in subsets:
            diff=sum((-1)**(len(M)-k)*F[frozenset(S)] for k in range(len(M)+1) for S in combinations(M,k))
            assert diff==coefficient(n+1,M)
    ray=0
    for n in range(4,51):
        N=n+1
        # Scale the six coefficients by N if n=4 to avoid negative powers.
        c={M:coefficient(N,M) for k in range(4) for M in combinations((2,3,4),k)}
        a0,a2,a3,a4,a24,a34=[c[M] for M in ((),(2,),(3,),(4,),(2,4),(3,4))]
        assert c[(2,3)]==c[(2,3,4)]==0
        assert a34==2*a24 and 2*a2-a3==4*N**(n-4)
        assert Q(a0)==N**(n-1)
        assert Q(a2)==3*N**(n-3)
        assert Q(a3)==(6*N-4)*N**(n-4)
        assert Q(a4)==(9*N*N-12*N+5)*Q(N)**(n-5)
        assert Q(a24)==5*Q(N)**(n-5)
        threshold=Q(a3*a4-a0*a34,a2*a34-a3*a24)
        assert threshold==Q(44*N**3-108*N*N+78*N-20,20)
        z=threshold+1
        assert a3*(a4+a24*z)-a34*(a0+a2*z)<0
        ray+=1
    print(f"PASS: {laws} exact joint full/core laws, {cells} support cells, "
          f"{masses} normalized kernels, literal parking differences through n=6, "
          f"{ray} all-order Rayleigh formula tests")
if __name__=="__main__":
    main()
