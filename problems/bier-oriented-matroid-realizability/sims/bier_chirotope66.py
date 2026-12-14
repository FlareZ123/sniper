#!/usr/bin/env python3
"""Exact signed-simplex chirotope and lexicographic uniformization.
Labels 2*i,2*i+1 are i+,i- (i=0,...,n-1); g=2*n.
No external dependency. Diagnostic only: the general proof is in the manuscript.
"""
from itertools import combinations
from math import prod


def sign_order(xs):
    if len(set(xs)) != len(xs):
        return 0
    return -1 if sum(x > y for i,x in enumerate(xs) for y in xs[i+1:]) % 2 else 1


def a_det(n, xs):
    """Signed maximal minor of q_0,...,q_(n-1), q_last=-sum q_i."""
    labels = [x//2 for x in xs]
    if len(xs) != n-1 or len(set(labels)) != n-1:
        return 0
    missing = next(i for i in range(n) if i not in labels)
    return sign_order(labels) * (-1)**(n-1-missing+sum(x%2 for x in xs))


def original(n, inside, xs):
    """Closed formula for chi_L, where inside is a set of subset bitmasks."""
    assert len(xs) == n
    if not sign_order(xs):
        return 0
    g=2*n
    if g in xs:
        k=xs.index(g)
        return (-1)**(n-1-k)*a_det(n,xs[:k]+xs[k+1:])
    labels={x//2 for x in xs}
    if len(labels)<n-1:
        return 0
    if len(labels)==n:
        S=sum(1<<(x//2) for x in xs if x%2==0)
        sigma=1 if S in inside else -1
        k=n-1
        return a_det(n,xs[:k])*(-sigma)*(-1)**(xs[k]%2)
    k=next(k for k,x in enumerate(xs) if (x^1) in xs)
    return (-1)**(n-1-k)*a_det(n,xs[:k]+xs[k+1:])


def get_value(table, xs):
    s=sign_order(xs)
    return s*table[tuple(sorted(xs))] if s else 0


def table_for(n, inside, elements):
    return {xs:original(n,inside,xs) for xs in combinations(elements,n)}


def uniformize(n, table, elements):
    """Replace each element by a positive lexicographic extension at a basis.
    All computations are signs of old maximal minors, not numeric perturbation.
    """
    table=dict(table)
    for x in elements:
        B=next(B for B,v in table.items() if x in B and v)
        order=(x,)+tuple(y for y in B if y!=x)
        new={}
        for xs,v in table.items():
            if x not in xs or v:
                new[xs]=v
                continue
            k=xs.index(x)
            new[xs]=next((w for y in order if (w:=get_value(table,xs[:k]+(y,)+xs[k+1:]))),0)
        table=new
    assert all(table.values())
    return table


def check_gp(n, table, elements):
    count=0
    for R in combinations(elements,n-2):
        for a,b,c,d in combinations([e for e in elements if e not in R],4):
            v=lambda x,y:get_value(table,R+(x,y))
            signs={v(a,b)*v(c,d), -v(a,c)*v(b,d), v(a,d)*v(b,c)}
            assert signs=={0} or {-1,1}<=signs,(R,a,b,c,d,signs)
            count+=1
    return count


def bier_facets(n, inside):
    return {tuple(2*j+int(not (S>>j&1)) for j in range(n) if j!=i)
            for S in inside for i in range(n) if not(S>>i&1) and S|(1<<i) not in inside}


def positive_facets(n, table, elements):
    F=set()
    for R in combinations(elements,n-1):
        vals={get_value(table,R+(e,)) for e in elements if e not in R}
        if vals in ({1},{-1}):
            F.add(R)
    return F


def all_downsets(n):
    masks=sorted(range(1,2**n-1),key=lambda x:(x.bit_count(),x))
    def walk(k, K):
        if k==len(masks):
            yield frozenset(K);return
        S=masks[k]
        yield from walk(k+1,K)
        if all((S^(1<<i)) in K for i in range(n) if S>>i&1):
            K.add(S);yield from walk(k+1,K);K.remove(S)
    yield from walk(0,{0})


def run(n, downsets):
    counts=[0,0,0,0]
    for K in downsets:
        E=tuple(range(2*n)); G=E+(2*n,)
        L=table_for(n,K,G)
        counts[1]+=check_gp(n,L,G)
        F=bier_facets(n,K)
        vertices=tuple(sorted(set().union(*map(set,F))))
        N=table_for(n,K,E)
        U=uniformize(n,N,E)
        counts[2]+=check_gp(n,U,E)
        assert positive_facets(n,U,E)==F,(n,K,F,positive_facets(n,U,E))
        restricted={B:v for B,v in U.items() if set(B)<=set(vertices)}
        counts[3]+=check_gp(n,restricted,vertices)
        assert positive_facets(n,restricted,vertices)==F
        for S in range(2**n):
            B=tuple(2*i+int(not(S>>i&1)) for i in range(n))
            assert U[B]*(-1)**(n-S.bit_count()) == (-1 if S in K else 1)
        counts[0]+=1
    print(f'n={n}: complexes, GP(lift), GP(full uniform), GP(actual uniform) = {counts}',flush=True)


if __name__=='__main__':
    for n in range(2,5):
        run(n,all_downsets(n))
    import random
    rng=random.Random(66)
    def sample():
        for _ in range(50):
            selected=[m for m in range(31) if rng.random()<0.15]
            yield frozenset(m for m in range(31) if m==0 or any(m&s==m for s in selected))
    run(5,sample())
