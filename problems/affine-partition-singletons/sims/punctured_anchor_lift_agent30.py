"""Finite exact F3 diagnostics for the higher-dimensional punctured-anchor lift.
Standard library only. Tests the 2-flat anchor case in AG(4,3), then lifts
it to AG(5,3). The general proof is analytic, not inferred from these tests.
"""
from collections import Counter
from itertools import combinations, product
from random import Random

q = 3
F = range(q)


def add(a,b):
    return tuple((x+y)%q for x,y in zip(a,b))


def mul(t,a):
    return tuple(t*x%q for x in a)


def sub(a,b):
    return add(a,mul(-1,b))


def span(basis,d):
    out={(0,)*d}
    for v in basis:
        out={add(x,mul(t,v)) for x in out for t in F}
    return frozenset(out)


def direction(A):
    a=min(A)
    return frozenset(sub(x,a) for x in A)


def translate(A,a):
    return frozenset(add(x,a) for x in A)


def extend_basis(given,d,rng=None):
    b=list(given)
    V=list(product(F,repeat=d))
    if rng: rng.shuffle(V)
    W=span(b,d)
    for v in V:
        if len(b)==d: break
        if v not in W:
            b.append(v)
            W=span(b,d)
    assert len(b)==d
    return b


def basis(W):
    d=len(min(W)); b=[]; U=span(b,d)
    for v in sorted(W):
        if v not in U:
            b.append(v); U=span(b,d)
    assert U==W
    return b


def linear(columns,x):
    y=(0,)*len(x)
    for t,v in zip(x,columns):
        y=add(y,mul(t,v))
    return y


def affine(P,columns,a):
    return [frozenset(add(a,linear(columns,x)) for x in B) for B in P]


def M3(z): # alpha^3 = alpha + 1, irreducible x^3-x-1 over F3
    a,b,c=z
    return (c,(a+c)%q,b)


def M4(z): # alpha^4 = 1 - alpha, irreducible x^4+x+2 over F3
    a,b,c,d=z
    return (d,(a+2*d)%q,b,c)


def T(t,z,M):
    return add(z,mul(t,M(z)))


def punctured_partition():
    # AG(4,3) = F3 x F27. Remove the index plane A and restore each
    # of its three images as a plane block; J is the one in slice 0.
    A=span([(1,0,0),(0,1,0)],3)
    P=[frozenset((t,)+T(t,z,M3) for t in F)
       for z in product(F,repeat=3) if z not in A]
    H=[frozenset((t,)+T(t,z,M3) for z in A) for t in F]
    return P+H,H[0]


def rref_subspaces(d,k):
    for piv in combinations(range(d),k):
        pset=set(piv)
        free=[(i,j) for i in range(k) for j in range(piv[i]+1,d) if j not in pset]
        for vals in product(F,repeat=len(free)):
            rows=[[0]*d for _ in range(k)]
            for i,j in enumerate(piv): rows[i][j]=1
            for (i,j),v in zip(free,vals): rows[i][j]=v
            yield span(rows,d)


def proper_flats(d):
    V=set(product(F,repeat=d))
    for k in range(1,d):
        for W in rref_subspaces(d,k):
            unseen=set(V)
            while unseen:
                a=min(unseen)
                B=translate(W,a)
                unseen-=B
                yield B


def verify(P,d,J=None):
    V=list(product(F,repeat=d)); idx={a:i for i,a in enumerate(V)}
    def mask(B):
        return sum(1<<idx[a] for a in B)
    Bmasks={mask(B) for B in P}; owner={}; seen=set()
    for B in P:
        assert len(direction(B))==len(B)
        assert span(basis(direction(B)),d)==direction(B)
        assert not seen.intersection(B)
        seen.update(B)
        m=mask(B)
        for a in B: owner[a]=m
    assert seen==set(V)
    Jm=mask(J) if J is not None else 0
    n=punctured=0
    for B in proper_flats(d):
        n+=1; m=mask(B)
        closed=all(owner[a]&m==owner[a] for a in B)
        assert not closed or m in Bmasks, B
        if J is not None:
            partial=all(owner[a]==Jm or owner[a]&m==owner[a] for a in B)
            if partial:
                punctured+=1
                assert m&Jm==m or m in Bmasks, B
    return n,punctured


def affine_image_anchor(P,J,K,rng=None):
    # The canonical J is spanned by e1,e2 in coordinates (t,x,y,z).
    # Random bases in K and random completions give affine conjugates.
    W=direction(K); b=basis(W)
    if rng:
        candidates=list(W-{(0,)*4})
        first=rng.choice(candidates)
        second=rng.choice([v for v in candidates if v not in span([first],4)])
        b=[first,second]
    e1,e2,e0,e3=extend_basis(b,4,rng)
    a=rng.choice(sorted(K)) if rng else min(K)
    P1=affine(P,[e0,e1,e2,e3],a)
    assert K in P1
    return P1


def run():
    P,J=punctured_partition()
    assert Counter(map(len,P))=={3:18,9:3}
    assert len(set(map(direction,P)))==len(P)
    n,p=verify(P,4,J)
    # Exhaust both possible incidence orbits relative to the 2-flat J.
    U=direction(J)
    orbits=Counter()
    for K in proper_flats(4):
        if K.isdisjoint(J):
            r=len(direction(K)&U)
            if len(K)==3 and r==1: orbits['line']+=1
            if len(K)==9 and r==3: orbits['plane']+=1
    assert orbits=={'line':648,'plane':288},orbits
    # Lift AG(4,3) along its distinguished plane J.  Retain every other
    # base block.  All candidate closures are determined by two slices.
    Jt={t:frozenset(T(t,z,M4) for z in J) for t in F}
    C1=[B for B in affine_image_anchor(P,J,Jt[1]) if B!=Jt[1]]
    by_dir={direction(B):B for B in C1}
    forbidden=set()
    for B0 in P:
        if B0==J: continue
        B1=by_dir.get(direction(B0))
        if B1 is not None:
            forbidden.add(translate(B0,mul(2,sub(min(B1),min(B0)))))
    rng=Random(20261206)
    for attempt in range(1,1001):
        C2=[B for B in affine_image_anchor(P,J,Jt[2],rng) if B!=Jt[2]]
        if forbidden.isdisjoint(C2): break
    else: raise AssertionError('no avoiding conjugate')
    Q=[frozenset((t,)+T(t,z,M4) for t in F) for z in J]
    Q += [frozenset((0,)+z for z in B) for B in P if B!=J]
    for t,C in [(1,C1),(2,C2)]:
        Q += [frozenset((t,)+z for z in B) for B in C]
    assert Counter(map(len,Q))=={3:63,9:6}
    n2,_=verify(Q,5)
    print('PASS:',n,'proper positive-dimensional flats in AG(4,3);',p,
          'punctured-closed; orbit counts',dict(orbits),';',n2,
          'proper positive-dimensional flats in AG(5,3);',len(forbidden),
          'candidate flats, avoiding conjugate attempt',attempt,'; lifted block counts',dict(Counter(map(len,Q))))


if __name__=='__main__': run()
