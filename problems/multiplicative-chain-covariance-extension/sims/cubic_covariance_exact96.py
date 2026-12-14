"""Exact rational decision procedure for the two-prime cubic covariance case.

Input coefficients (a,b,c,d) prescribe c(q^3), c(pq^2), c(p^2q), c(p^3);
all other off-identity values vanish. The proof reduces extension to six
quadratic sign conditions in one parameter, with separate endpoint cases.

This program uses only the Python standard library. All comparisons are
exact, including isolated feasible quadratic-irrational parameter values.
It does not call a numerical semidefinite solver.
"""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction as F
from functools import cmp_to_key
from math import gcd, isqrt, lcm
import json


def sign(x):
    return (x > 0) - (x < 0)


@dataclass(frozen=True)
class QuadraticRoot:
    """One irrational root of a primitive A*t^2+B*t+C, A>0."""
    A: int
    B: int
    C: int
    branch: int

    def interval(self, bits):
        D = self.B*self.B - 4*self.A*self.C
        v = isqrt(D << (2*bits))
        lo, hi = F(v, 1 << bits), F(v+1, 1 << bits)
        p = F(-self.B, 2*self.A)
        q = F(self.branch, 2*self.A)
        return (p+q*lo, p+q*hi) if q > 0 else (p+q*hi, p+q*lo)

    def certificate(self):
        return {'kind':'quadratic','polynomial':[self.A,self.B,self.C],
                'branch':self.branch}


def same_root(a,b):
    return a == b


def interval(a, bits):
    return (a,a) if isinstance(a,F) else a.interval(bits)


def compare(a,b):
    if same_root(a,b):
        return 0
    if isinstance(a,F) and isinstance(b,F):
        return sign(a-b)
    # Distinct irrational roots cannot coincide: each is stored with its
    # unique primitive irreducible quadratic and branch. Thus refinement
    # terminates; rational/irrational pairs are distinct as well.
    bits=8
    while True:
        al,ah=interval(a,bits)
        bl,bh=interval(b,bits)
        if ah < bl:
            return -1
        if bh < al:
            return 1
        bits *= 2


def between(a,b):
    assert compare(a,b) < 0
    bits=8
    while True:
        _,ah=interval(a,bits)
        bl,_=interval(b,bits)
        if ah < bl:
            return (ah+bl)/2
        bits *= 2


def roots(poly):
    """All distinct real roots of (constant,linear,quadratic)."""
    c,b,a=map(F,poly)
    if a == 0:
        return [] if b == 0 else [-c/b]
    den=lcm(a.denominator,b.denominator,c.denominator)
    A,B,C=(int(q*den) for q in (a,b,c))
    g=gcd(gcd(abs(A),abs(B)),abs(C))
    A,B,C=A//g,B//g,C//g
    if A < 0:
        A,B,C=-A,-B,-C
    D=B*B-4*A*C
    if D < 0:
        return []
    v=isqrt(D)
    if v*v == D:
        r1,r2=F(-B-v,2*A),F(-B+v,2*A)
        return [r1] if r1 == r2 else [r1,r2]
    return [QuadraticRoot(A,B,C,-1),QuadraticRoot(A,B,C,1)]


def sign_at(poly,t):
    c,b,a=map(F,poly)
    if isinstance(t,F):
        return sign((a*t+b)*t+c)
    # Reduce modulo the exact quadratic minimal polynomial.
    linear=b-a*F(t.B,t.A)
    constant=c-a*F(t.C,t.A)
    if linear == 0:
        return sign(constant)
    return sign(linear)*compare(t,-constant/linear)


def six_quadratics(x):
    a,b,c,d=map(F,x)
    u,v,w,z=a+d,a-d,b+c,b-c
    D=(u*z-v*w)**2
    P=(-u*u,1+u*u-v*v,F(-1))
    Q=(-w*w,1+w*w-z*z,F(-1))
    GL=(u*w-2*w*w,1+2*w*w+v*z-u*w,F(-1))
    GU=(-u*w,1-2*z*z-v*z+u*w,F(-1))
    AL=(u+w)**2-(v+z)**2-4*w*w
    BL=D-(u+w)**2+4*w*w*(1+w*w-u*w+v*z)
    CL=4*w**3*(u-w)
    AU=(v-z)**2-(u-w)**2-4*z*z
    BU=2*(u-w)**2-(v-z)**2-D+4*z*z*(1-z*z-v*z+u*w)
    CU=D-(u-w)**2-4*u*w*z*z
    return tuple(tuple(map(F,p)) for p in (P,Q,GL,GU,(CL,BL,AL),(CU,BU,AU)))


def accepted_signs(s):
    p,q,lo,hi,qlo,qhi=s
    return p>=0 and q>=0 and (lo>=0 or qlo>=0) and (hi>=0 or qhi>=0)


def palindromic(a,b):
    a,b=F(a),F(b)
    if abs(a)>F(1,2) or abs(b)>F(1,2):
        return False
    f=16*b**3-3*b
    return not (b>=F(1,4) and a<f or b<=F(-1,4) and a>f)


def endpoint_test(x,which):
    """Original, unscaled residual constraints at lambda=0 or lambda=1."""
    a,b,c,d=map(F,x)
    u,v,w,z=a+d,a-d,b+c,b-c
    if which==1:
        if v or z:
            return False
        P,Q,C,L=1-u*u,1-w*w,u*w,2*w*w-1
        return P>=0 and Q>=0 and (C>=L or (C-L)**2<=P*Q)
    if u or w:
        return False
    P,Q,C,U=1-v*v,1-z*z,v*z,1-2*z*z
    return P>=0 and Q>=0 and (C<=U or (C-U)**2<=P*Q)


def decide(x):
    x=tuple(map(F,x))
    assert len(x)==4
    # Endpoints MUST use unscaled constraints: h=0 annihilates the barred
    # polynomials and would otherwise give false feasible certificates.
    for endpoint in (0,1):
        if endpoint_test(x,endpoint):
            return True,{'kind':'endpoint','lambda':endpoint}
    polys=six_quadratics(x)
    rs=[F(0),F(1)]
    for p in polys:
        rs.extend(r for r in roots(p) if compare(F(0),r)<0 and compare(r,F(1))<0)
    rs.sort(key=cmp_to_key(compare))
    rs=[r for i,r in enumerate(rs) if i==0 or compare(r,rs[i-1])]
    assert len(rs)<=14
    points=rs[1:-1]+[between(a,b) for a,b in zip(rs,rs[1:])]
    assert len(points)<=25
    for t in points:
        signs=tuple(sign_at(p,t) for p in polys)
        if accepted_signs(signs):
            cert=({'kind':'rational','numerator':t.numerator,'denominator':t.denominator}
                  if isinstance(t,F) else t.certificate())
            cert['signs']=list(signs)
            return True,cert
    return False,{'kind':'infeasible','interior_cells_and_points':len(points)}


def tests():
    # Distinct minimal polynomials, conjugate roots, rational comparison,
    # repeated roots, and exact zero evaluations.
    sq2=roots((F(-2),F(0),F(1)))[1]
    sq3=roots((F(-3),F(0),F(1)))[1]
    assert sq2==roots((F(6),F(0),F(-3)))[1]
    assert compare(roots((F(-2),F(0),F(1)))[0],sq2)<0
    assert compare(sq2,sq3)<0 and compare(F(7,5),sq2)<0 and compare(sq2,F(3,2))<0
    assert sign_at((F(-2),F(0),F(1)),sq2)==0
    assert roots((F(1),F(-2),F(1)))==[F(1)]
    endpoint_cases=0
    for i in range(-10,11):
        for j in range(-10,11):
            a,b=F(i,20),F(j,20)
            assert endpoint_test((a,b,b,a),1)==palindromic(a,b)
            assert endpoint_test((a,b,-b,-a),0)==palindromic(a,-b)
            assert decide((a,b,b,a))[0]==palindromic(a,b)
            assert decide((a,b,-b,-a))[0]==palindromic(a,-b)
            endpoint_cases+=2
    isolated=decide((F(1,2),0,0,0))
    assert isolated[0] and isolated[1]['kind']=='rational'
    assert F(isolated[1]['numerator'],isolated[1]['denominator'])==F(1,2)
    samples=[(0,0,0,0),(F(1,2),)*4,(F(1,10),F(9,20),F(9,20),F(1,10)),
             (F(1,2),0,0,F(1,2)),(F(1,2),F(-1,2),F(-1,2),F(1,2)),
             (F(1,10),F(-3,10),F(2,5),F(1,20))]
    print(json.dumps({'endpoint_and_full_solver_comparisons':endpoint_cases,
                      'isolated_parameter_example':isolated,
                      'examples':[{'x':list(map(str,x)),'result':decide(x)} for x in samples]},indent=2))


if __name__=='__main__':
    import sys
    if len(sys.argv)==5:
        print(json.dumps({'x':sys.argv[1:],'result':decide(sys.argv[1:])},indent=2))
    else:
        tests()
