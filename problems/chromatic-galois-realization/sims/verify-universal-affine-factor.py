#!/usr/bin/env python3
"""Exact compressed witnesses for the universal affine chromatic-factor theorem.
SymPy is used only for rational polynomials and certified rational root isolation.
"""
from math import lcm
import sympy as s

X = s.symbols('X')
H0 = s.Rational(5, 4)

def poly(expr):
    return s.Poly(expr, X, domain=s.QQ)

def residues(P, cs, singleton):
    factors = ([poly(X)] if singleton else []) + [poly(X**2+c) for c in cs]
    Q = poly(1)
    for q in factors:
        Q *= q
    quotient, _ = P.div(Q)
    a = -quotient.nth(0)
    assert quotient == poly(X-a)
    terms = []
    check = quotient * Q
    for q in factors:
        other = Q.exquo(q)
        residue = (P * s.invert(other, q)).rem(q)
        terms.append(residue)
        check += residue * other
    assert check == P
    u0 = terms.pop(0).nth(0) if singleton else s.Integer(0)
    pairs = [(r.nth(1), r.nth(0)) for r in terms]
    return a, u0, pairs, Q

def feasible(u0, pairs, cs, singleton):
    return ((not singleton or u0 > 0) and all(
        u > abs(v)/H0 and (u+abs(v)/H0)/2 < c+H0**2 < u
        for (u,v),c in zip(pairs,cs)))

def solve(P):
    d = P.degree()
    assert d >= 2 and P.LC() == 1
    singleton = d % 2 == 0
    Qtemplate = poly(((1+X)**d-(-1)**d*(1-X)**d)/(2*d))
    Cpoly = poly(sum(Qtemplate.nth(2*i+int(singleton))*(-X)**i
                     for i in range((d-1-int(singleton))//2+1)))
    den = 16
    while True:
        intervals = Cpoly.intervals(eps=s.Rational(1,den))
        cs = [(lo+hi)/2 for (lo,hi), mult in intervals if mult == 1]
        if len(cs) == (d-1-int(singleton))//2 and all(c>0 for c in cs):
            _,u0,pairs,_ = residues(poly((1+X)**d),cs,singleton)
            if feasible(u0,pairs,cs,singleton):
                break
        den *= 2
    eps = s.Rational(1,2)
    while True:
        Pe = poly(eps**d*P.as_expr().subs(X,(X+1)/eps))
        a,u0,pairs,Q = residues(Pe,cs,singleton)
        if feasible(u0,pairs,cs,singleton):
            break
        eps /= 2
    scale = lcm(*(int(s.denom(x)) for x in [a,u0,eps,H0,*cs,*[t for uv in pairs for t in uv]]))
    M = scale
    while True:
        A,n0 = int(M*a),int(M*M*u0)
        edge_data = []
        H = int(M*H0)
        for c,(u,v) in zip(cs,pairs):
            C,S,L = int(M*M*c),int(M*M*u),int(M**3*v)
            top = 2*L+S
            dmax = top//(2*H+1)
            residue = top*pow(2*H+1,-1,4)%4
            D = dmax-(dmax-residue)%4
            nb = (top-(2*H+1)*D)//4
            np,nm = (S-2*nb+D)//2,(S-2*nb-D)//2
            assert np+nm+2*nb == S and H*np-(H+1)*nm+nb == L
            z1,z2,z12 = -H,1+H,-H*H-H-C
            Eb = A+1+z12+np+nm+nb
            E1,E2 = z1-z12-nm,z2-z12-np
            edge_data.append((C,S,L,np,nm,nb,Eb,E1,E2,z1,z2,z12))
        e0 = A+1+n0 if singleton else 0
        if (not singleton or min(n0,e0)>0) and all(min(row[3:9])>=0 and min(row[3],row[4])>0 for row in edge_data):
            break
        M *= 2
    c0 = n0+sum(sum(row[3:6]) for row in edge_data)
    T = c0+A
    N = c0+e0+sum(sum(row[6:9]) for row in edge_data)
    b = N-T-M  # P_e argument is (X+1)/eps
    Lscale = int(M*eps)
    assert Lscale>0
    # Verify from raw palette class counts, for d+1 distinct integer y>=1.
    # This proves the residual degree-d polynomial identity for these witnesses.
    for y in range(1,d+2):
        unused = [y+c0-n0+e0-1] if singleton else []
        changes = [(1,n0)] if singleton else []
        for C,S,L,np,nm,nb,Eb,E1,E2,z1,z2,z12 in edge_data:
            ca = c0-np-nb+Eb+E1
            cb = c0-nm-nb+Eb+E2
            cab = c0-np-nm-nb+Eb
            pa,pb,pc = y+ca-1,y+cb-1,y+cab-1
            unused.append(pa*pb-pc)
            changes.append(((pb-1,np),(pa-1,nm),(pa+pb,nb)))
        total = (y+c0)*s.prod(unused)
        for j,change in enumerate(changes):
            residue = change[0]*change[1] if singleton and j==0 else sum(x*n for x,n in change)
            total += residue*s.prod(unused[:j]+unused[j+1:])
        expected = Lscale**d*P.eval(s.Rational(N+y-b,Lscale))
        assert total == expected, (d,y,total,expected)
    return N, Lscale, b, eps, len(cs)

if __name__ == '__main__':
    cases = [X**2+X+1,X**3-2,X**4+X+1,X**5-X+1,
             (X**2+1)**3, X**7+X**2+3, X**8+X+2,
             X**9-X**4+1, X**10+X**3+1,
             X**5+s.Rational(1,7)*X+1]
    for expr in cases:
        P=poly(expr)
        N,Lscale,b,eps,edges=solve(P)
        print(f'd={P.degree()} edge_modules={edges} epsilon={eps} scale={Lscale} clique_digits={len(str(N))} PASS')
