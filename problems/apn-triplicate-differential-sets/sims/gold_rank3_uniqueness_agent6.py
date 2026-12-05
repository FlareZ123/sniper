#!/usr/bin/env python3
"""Exact characteristic-2 certificate for exclusion of Gold shear rank three.

Python 3 + SymPy.  All ideal memberships below are checked by XOR row span
of explicit polynomial multiples, not by a finite-field search or a CAS
Groebner-basis black box.  See the accompanying manuscript for the reduction.
"""
from itertools import permutations, combinations
from functools import reduce
from operator import mul
from sympy import symbols, Poly


def strip_nonzero(f, divisors):
    """Cancel factors of polynomials known nonzero at any valid point."""
    if f.is_zero:
        return f
    for h in divisors:
        while True:
            g = f.gcd(h)
            if g.total_degree() == 0:
                break
            f = f.exquo(g)
    return f


def check_span(gens, targets, bound):
    """Check membership in span of all monomial multiples of total degree <= bound.

    This is a finite linear identity over GF(2).  Every inserted vector is a
    polynomial multiple of an original generator; every XOR keeps membership.
    A zero target residual certifies membership in the original ideal, without
    any reliance on completeness of the chosen degree bound.
    """
    assert all(len(f.gens) == 2 for f in gens + targets)
    mons = [(i, d-i) for d in range(bound+1) for i in range(d+1)]
    index = {m: j for j, m in enumerate(mons)}
    def encode(f, a=0, b=0):
        return sum(1 << index[i+a, j+b] for (i,j), c in f.terms() if c % 2)
    basis = {}
    def reduce_row(v):
        while v:
            k = v.bit_length()-1
            if k not in basis:
                break
            v ^= basis[k]
        return v
    for f in gens:
        if f.is_zero:
            continue
        for d in range(bound-f.total_degree()+1):
            for i in range(d+1):
                v = reduce_row(encode(f, i, d-i))
                if v:
                    basis[v.bit_length()-1] = v
    assert all(reduce_row(encode(t)) == 0 for t in targets)
    return len(basis), len(mons)


def orbits():
    """GL(3,2) acts on labels by M on A and M^(-T) on the dual B."""
    actions = []
    for m in permutations(range(1,8),3):
        if m[0]^m[1] == m[2]:
            continue
        a = {i: reduce(int.__xor__, (m[j] for j in range(3) if i>>j&1), 0)
             for i in range(1,8)}
        b = {i: next(j for j in range(1,8)
                     if all((a[k]&j).bit_count()%2 == (k&i).bit_count()%2
                            for k in (1,2,4))) for i in range(1,8)}
        actions.append((a,b))
    assert len(actions) == 168
    result = []
    for e in (0,1):
        ps = {p for p in permutations(range(1,8))
              if all((a&p[a-1]).bit_count()%2 == e for a in range(1,8))}
        while ps:
            p = min(ps)
            orb = set()
            for a,b in actions:
                pp = [0]*7
                for i in range(1,8):
                    pp[a[i]-1] = b[p[i-1]]
                orb.add(tuple(pp))
            assert orb <= ps
            ps -= orb
            result.append((e,p,len(orb)))
    assert result == [
        (0,(2,1,4,3,5,7,6),24),
        (1,(1,2,5,4,6,3,7),56),
        (1,(1,2,5,6,4,3,7),24),
        (1,(1,2,5,7,6,3,4),56),
        (1,(1,3,6,7,4,5,2),8),
    ]
    return result


def linear_labels(F, x, y):
    return {i: F(int(bool(i&1))+int(bool(i&2))*x+int(bool(i&4))*y)
            for i in range(1,8)}


def exclude_conic(p):
    s,t = symbols('s t')
    F = lambda v: Poly(v,s,t,modulus=2)
    B = linear_labels(F,s,t)
    D = reduce(mul,B.values())
    I = {i:D.exquo(B[i]) for i in B}
    P = sum(I.values(),F(0))
    q = {i:I[p[i-1]] for i in range(1,8)}
    a,b,c = q[1],q[2],q[4]
    u,v,w = q[3]+a+b,q[5]+a+c,q[6]+b+c
    C = a*w**2+b*v**2+c*u**2+u*v*w
    C = strip_nonzero(C.rem(P),[D])
    assert not C.is_zero
    dims = check_span([P,C],[D**3],30)
    print('excluded conic',p,'degrees',P.total_degree(),C.total_degree(),
          'D^3 in span',dims,flush=True)


def uniqueness(p):
    x,y,u = symbols('x y u')
    F = lambda v: Poly(v,u,y,x,modulus=2)
    A = linear_labels(F,x,y)
    j = p.index(p[0]^p[1])+1
    assert j&4
    # U=(1,u,v), v = numerator/denominator from the B-line (p1,p2,pj).
    d = A[j]*F(1+x*u)
    v = F(x*u)+F(int(bool(j&1))+int(bool(j&2))*u)*d
    U = {i:F(int(bool(i&1))+int(bool(i&2))*u)*d+(v if i&4 else F(0))
         for i in range(1,8)}
    H = {i:A[i]*U[i] for i in A}
    eq = []
    for i,l in combinations(range(1,8),2):
        m = i^l
        if m < l:
            continue
        a,b,c = [p.index(k)+1 for k in (i,l,m)]
        q = strip_nonzero(H[a]*H[b]+H[a]*H[c]+H[b]*H[c], list(H.values())+[d])
        if not q.is_zero and q not in eq:
            eq.append(q)
    assert len(eq)==6 and all(q.degree(u)<=3 for q in eq)
    Fy = lambda v: Poly(v,y,x,modulus=2)
    M = [[Fy(q.as_expr().coeff(u,k)) for k in range(4)] for q in eq]
    DA = reduce(mul,[Fy(a.as_expr()) for a in A.values()])
    minors = []
    for ii in combinations(range(len(M)),3):
        for jj in combinations(range(4),3):
            det = sum((reduce(mul,[M[ii[i]][jj[k]] for i,k in enumerate(perm)])
                       for perm in permutations(range(3))),Fy(0))
            det = strip_nonzero(det,[DA])
            if not det.is_zero and det not in minors:
                minors.append(det)
    assert len(minors)==80
    # If two distinct u roots solve all six equations, rank M<=2.  Every
    # stripped minor vanishes.  These ideal memberships then force x,y in GF8.
    dims = check_span(minors,[Fy(x**32+x**4),Fy(y**32+y**4)],40)
    print('unique outside GF8',p,'six cubics, 80 minors, span',dims,flush=True)


if __name__ == '__main__':
    for e,p,size in orbits():
        print('orbit',e,p,size,flush=True)
        if size == 56:
            exclude_conic(p)
        else:
            uniqueness(p)
    print('PASS: all rank-three pairing classes excluded or Frobenius partner unique outside GF8')
