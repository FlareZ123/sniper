#!/usr/bin/env python3
"""Exact reproducible certificate for Q3.10; only Python standard library."""
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, product

N = 6
I_MASKS = (3, 10, 12, 21, 25, 36, 48)
J_MASKS = (7, 10, 12, 21, 25, 36, 56)
Q_MASK = 12
I_WEIGHTS = (
    ((0,1,0,1,1,1),1), ((0,2,1,1,1,1),2),
    ((0,1,1,0,1,0),1), ((0,1,1,1,0,1),1),
    ((1,1,1,1,0,2),2), ((1,0,0,1,0,1),1),
    ((1,0,1,1,1,0),1), ((1,1,1,0,0,1),1),
)
J_WEIGHTS = (
    ((0,0,1,1,0,0),1), ((0,1,1,1,1,1),2),
    ((0,1,0,1,1,1),1), ((0,1,1,0,1,0),1),
    ((1,1,1,1,0,1),2), ((1,0,0,1,0,1),1),
    ((1,1,1,0,0,1),1),
)

def vectors(masks, n=N):
    return [tuple((m >> i) & 1 for i in range(n)) for m in masks]

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def plus(*xs):
    return tuple(map(sum, zip(*xs)))

def divides(x,y):
    return all(a <= b for a,b in zip(x,y))

def member(gens,u):
    return any(divides(g,u) for g in gens)

def gauss(rows):
    """Unique rational solution of a square system, or None if rank deficient."""
    M = [[Fraction(x) for x in (*a,b)] for a,b in rows]
    for i in range(N):
        pivot = next((j for j in range(i,N) if M[j][i]), None)
        if pivot is None:
            return None
        M[i], M[pivot] = M[pivot], M[i]
        d = M[i][i]
        M[i] = [x/d for x in M[i]]
        for j in range(N):
            if j != i:
                d = M[j][i]
                M[j] = [a-d*b for a,b in zip(M[j],M[i])]
    return tuple(row[-1] for row in M)

def cover_vertices(gens):
    # A vertex of {p>=0, G^T p>=1} has six independent active constraints.
    constraints = [(g,1) for g in gens] + [(v,0) for v in vectors(1<<i for i in range(N))]
    vertices = set()
    tested = 0
    for active in combinations(constraints,N):
        tested += 1
        p = gauss(active)
        if p is not None and all(dot(p,g)>=b for g,b in constraints):
            vertices.add(p)
    return vertices, tested

def power_grid(gens,s):
    """All membership bits on {0,...,s}^6, exact upward closure."""
    base = s+1
    strides = [base**i for i in range(N)]
    packed = [dot(g,strides) for g in gens]
    A = bytearray(base**N)
    # No carries because exactly s binary vectors are added.
    for gs in combinations_with_replacement(packed,s):
        A[sum(gs)] = 1
    for d in strides:
        for start in range(0,len(A),base*d):
            for k in range(1,base):
                for j in range(start+k*d,start+(k+1)*d):
                    A[j] |= A[j-d]
    return A,strides

def verify_endpoint(name,masks,weights):
    gens = vectors(masks)
    V,nactive = cover_vertices(gens)
    expected = {tuple(Fraction(x,d) for x in p) for p,d in weights}
    assert V == expected
    assert all(0 in p for p in V)
    assert all(dot(p,g)>=d for p,d in weights for g in gens)
    print(name, 'dual active sets',nactive,'vertices',len(V),'all have a zero coordinate')
    total = 0
    # Conic Caratheodory reduction leaves degree <=6; see manuscript.
    for s in range(1,7):
        grid,strides = power_grid(gens,s)
        members=0
        for u in product(range(s+1),repeat=N):
            m = bool(grid[dot(u,strides)])
            assert m == all(dot(p,u)>=d*s for p,d in weights),(name,s,u)
            members+=m
        total+=len(grid)
        print(name,'degree',s,'grid',len(grid),'members',members)
    print(name,'all exact grid checks',total)

def verify_witness():
    I,J = vectors(I_MASKS),vectors(J_MASKS)
    raw={g if g&Q_MASK else g|(1<<i) for g in I_MASKS for i in range(N) if Q_MASK>>i&1}
    assert {g for g in raw if not any(h!=g and (g&h)==h for h in raw)}==set(J_MASKS)
    assert any(not g&Q_MASK for g in I_MASKS)
    # These are the exact minimal generators of L=J+zI after discarding multiples.
    raw=set(J_MASKS)|{g|64 for g in I_MASKS}
    L_masks={g for g in raw if not any(h!=g and g&h==h for h in raw)}
    assert L_masks==set(J_MASKS)|{3|64,48|64}
    L=vectors(sorted(L_masks),7)
    w=(1,)*7
    P=[plus(*gs) for gs in combinations_with_replacement(L,3)]
    assert not member(P,w)
    assert all(member(P,plus(w,b)) for b in vectors((1<<i for i in range(7)),7))
    wt=(1,2,2,2,1,2,1)
    assert dot(wt,w)==11 and all(dot(wt,g)>=4 for g in L)
    assert dot(wt,vectors([10],7)[0])==4
    print('L^3 witness, all 7 variable repairs, and all-power weight certificate PASS')

if __name__=='__main__':
    verify_witness()
    verify_endpoint('I',I_MASKS,I_WEIGHTS)
    verify_endpoint('J',J_MASKS,J_WEIGHTS)
    print('PASS: all powers of I and J are integrally closed and have no old maximal socle; L has one for every s>=3 (conic reduction in proof).')
