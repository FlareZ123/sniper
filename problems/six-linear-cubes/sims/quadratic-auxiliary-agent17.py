#!/usr/bin/env python3
"""Exact discriminant certificates for quadratic-auxiliary exclusion.
All polynomial divisions and resultant discriminants are over Q.
The finite-field nonroot tests exclude rational roots of the residual factors.
"""
import sympy as S
x,q,r=S.symbols('x q r')
f=x**3-q*x**2-q*x+r
inv=(q*x-x*x+x-1)/(r-1)
assert S.cancel(S.rem((x+1)*inv-1,f,x))==0
spec={
 2:((r-2)**2,-256*r**6*(r-1)**4*(r-2)**8,2,7,[6,5,2]),
 3:((r*r-3*r+3)**2,4096*r**14*(r-1)**14*(r*r-3*r+3)**11,6,17,[2,13,9,0,9,13,7]),
 4:((r-2)**2*(r*r-2*r+2)**2,-1048576*r**28*(r-1)**28*(r-2)**14*(r*r-2*r+2)**14,14,29,[9,22,4,4,25,17,20,17,14,9,22,8,26,3,12]),
 5:((r**4-5*r**3+10*r*r-10*r+5)**2,-1048576*r**48*(r-1)**48*(r**4-5*r**3+10*r*r-10*r+5)**17,22,5,[2,1,2,3,2,4,0,0,3,3,3,1,4,2,2,4,0,3,1,0,2,1,4]),
}
for d,(leading,prefactor,degree,prime,expected) in spec.items():
    h=S.rem(x**(2*d+2),f,x)
    for _ in range(d):
        h=S.rem(h*inv,f,x)
    A,B,C=[S.Poly(h,x).nth(i) for i in (2,1,0)]
    N=S.Poly(S.cancel((B*B-4*A*C)*(r-1)**(2*d)/r**2),q,r,domain=S.QQ)
    assert N.degree(q)==2*d
    assert S.expand(S.Poly(N.as_expr(),q).LC()-leading)==0
    D=S.discriminant(N.as_expr(),q)
    quotient=S.cancel(D/prefactor)
    H=S.Poly(quotient,r,domain=S.ZZ)
    assert H.degree()==degree
    assert [int(a)%prime for a in H.all_coeffs()]==expected
    assert expected[0]!=0
    assert all(int(H.eval(a))%prime!=0 for a in range(prime))
    if d==2:
        assert S.expand(N.as_expr().subs(r,2))==16*(q*q+6*q-11).expand()
        assert S.discriminant(q*q+6*q-11,q)==80
    if d==4:
        R=S.Poly(N.as_expr().subs(r,2),q)
        assert R.degree()==6 and S.gcd(R,R.diff()).degree()==0
    print('PASS d=%d: discriminant degree %d, residual degree %d, no roots modulo %d'%(d,S.degree(D,r),degree,prime))
print('PASS: all four quadratic auxiliary patterns excluded')
