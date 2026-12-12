#!/usr/bin/env python3
"""Exact polynomial certificate for rectangular Ferrers shapes with two 2-cell arms.
Requires SymPy. All calculations are over ZZ or QQ; no numerical root tests.
"""
from math import comb
import sympy as sp


def coeffs(p, q):
    A = q*(p+1)*(p+2)*(p+q+1)
    B = 2*q*(p+1)*(2*p**3+7*p**2-3*p*q+5*p-4*q-4)
    C = (2*p**6+10*p**5-4*p**4*q+10*p**4-11*p**3*q-10*p**3
         +13*p**2*q**2-12*p**2*q-12*p**2+19*p*q**2+5*p*q+10*q**2+10*q)
    D = 2*(p**6+5*p**5+5*p**4-6*p**3*q-5*p**3-6*p**2*q**2
           -8*p**2*q-6*p**2-2*p*q**2-4*p*q-2*q**2-2*q)
    E = 4*p*q*(p-1)*(p+q+1)
    return [A, B, C, D, E]


def disc(c):
    A,B,C,D,E = c
    return (256*A**3*E**3-192*A**2*B*D*E**2-128*A**2*C**2*E**2
            +144*A**2*C*D**2*E-27*A**2*D**4+144*A*B**2*C*E**2
            -6*A*B**2*D**2*E-80*A*B*C**2*D*E+18*A*B*C*D**3
            +16*A*C**4*E-4*A*C**3*D**2-27*B**4*E**2+18*B**3*C*D*E
            -4*B**3*D**3-4*B**2*C**3*E+B**2*C**2*D**2)


def check_positive(f, strict=True):
    assert all(v >= 0 for v in f.coeffs())
    assert f.nth(0,0) > 0 if strict else f.nth(0,0) >= 0


def variations(signs):
    z = [v for v in signs if v]
    return sum(a != b for a,b in zip(z,z[1:]))


def sturm_positive_roots(f):
    # Explicit Sturm sequence, primitive positive rescaling, exact QQ.
    seq = [f.primitive()[1], f.diff().primitive()[1]]
    if seq[-1].is_zero:
        return 0
    while True:
        g = -seq[-2].rem(seq[-1])
        if g.is_zero:
            break
        seq.append(g.primitive()[1])
    return (variations([sp.sign(g.eval(0)) for g in seq])
            -variations([sp.sign(g.LC()) for g in seq]))


def main():
    b,r,m=sp.symbols('b r m')
    p=b+r; q=b*r; C=p-1
    binpoly=lambda v,k:sp.prod(v-i for i in range(k))/sp.factorial(k)
    # Exact specialization of the two-arm quotient formula (k=s=2).
    Q=sum(2/sp.rf(C+1,2)*binpoly(m-1,j)*binpoly(C+2,2-j)*binpoly(r+j-1,j)
          *sum((-1)**(2-l)*binpoly(b-1,2-l)*sp.rf(m+C,l)*sp.rf(b,l)
               /sp.factorial(l)/sp.rf(C,l)*(C+j)/(C+j+l) for l in range(3))
          for j in range(3))
    P=sum(c*m**(4-i) for i,c in enumerate(coeffs(p,q)))
    den=4*p**2*(p-1)*(p+1)*(p+2)*(p+3)
    assert sp.cancel(den*Q-P)==0
    # Verify standard discriminant expression against a generic quartic.
    a0,a1,a2,a3,a4=sp.symbols('a0:5')
    aa=[a0,a1,a2,a3,a4]
    assert sp.expand(sp.discriminant(sum(c*m**(4-i) for i,c in enumerate(aa)),m)-disc(aa))==0
    x,y=sp.symbols('x y'); X=sp.Poly(x,x,y,domain=sp.ZZ); Y=sp.Poly(y,x,y,domain=sp.ZZ)
    # b>=r by transposition; b=r+x, r=2+y.
    r=Y+2;b=r+X;p=b+r;q=b*r
    c=coeffs(p,q);A,B,C,D,E=c
    for f in c:check_positive(f)
    S=[sp.Poly(4,x,y,domain=sp.ZZ),-B]
    for k in range(2,5):
        S.append(-sum(c[j]*A**(j-1)*S[k-j] for j in range(1,k))
                 -k*c[k]*A**(k-1))
    H2=4*S[2]-S[1]**2
    H3=(4*(S[2]*S[4]-S[3]**2)-S[1]*(S[1]*S[4]-S[3]*S[2])
        +S[2]*(S[1]*S[3]-S[2]**2))
    check_positive(H2);check_positive(H3)
    # Positivity of P(-M-z), z>0; M=h-1.  r=2 case may have endpoint root.
    for rmin,offset in [(2,1),(3,0)]:
        r=Y+rmin;b=r+X;p=b+r;q=b*r
        c=coeffs(p,q);M=p-2+offset
        for i in range(5):
            f=sum(c[4-j]*comb(j,i)*(-M)**(j-i)*(-1)**i for j in range(i,5))
            check_positive(f,strict=(rmin==3 or i>0))
    # Discriminant: use ratio x=b/r-1, not b-r, with y=r-2.
    r=Y+2;b=r*(X+1);p=b+r;q=b*r
    delta=disc(coeffs(p,q))
    groups={}
    for (i,j),v in delta.terms():groups.setdefault(j,{})[(i,)]=v
    assert set(groups)==set(range(37))
    fs=[sp.Poly.from_dict(groups[j],x,domain=sp.QQ) for j in range(37)]
    expected=16*x**4*(x+1)**2*(x+2)**20*(x*x-2*x-2)**2*(x*x+10*x+17)*(8*x*x+24*x+17)
    assert fs[36]==sp.Poly(expected,x,domain=sp.QQ)
    for j,f in enumerate(fs[:36]):
        order=min(i[0] for i,v in f.terms())
        assert order==(2 if j==35 else 0)
        g=f.exquo(sp.Poly(x**order,x,domain=sp.QQ))
        assert g.eval(0)>0 and g.LC()>0
        assert sturm_positive_roots(g)==0, j
    assert fs[0].eval(0)>0
    print('PASS: quotient identity, 2 Hermite minors, 10 shifted coefficients, 36 exact Sturm tests, leading discriminant factorization')


if __name__=='__main__':
    main()
