#!/usr/bin/env python3
"""Exact certificate and diagnostics. Requires SymPy for polynomial identities."""
from math import comb, factorial
from fractions import Fraction
import sympy as S


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def coeff(a, b):
    N = a*b
    if a == 1 or (a == b == 2):
        return [C(N,k) for k in range(N+1)]
    d = max(b, 4) if a == 3 else b
    c = [1,N,C(N,2)]
    for k in range(3,d+1):
        c.append(2*C(b,k) if a == 2 else
                 a*C(b,k)+b*C(a,k)+factorial(k)*C(a,k)*C(b,k)
                 +C(a,2)*C(b,2)*C(4,k))
    return c


def certify():
    a,b,x,y,t=S.symbols('a b x y t')
    B=lambda z,k:S.prod(z-i for i in range(k))/S.factorial(k)
    n=a*b
    c=lambda k:a*B(b,k)+b*B(a,k)+S.factorial(k)*B(a,k)*B(b,k)+B(a,2)*B(b,2)*C(4,k)
    P=12648+12494*(x+y)+4375*(x*x+y*y)+623*(x**3+y**3)+28*(x**4+y**4)+12178*x*y+4156*x*y*(x+y)+565*x*y*(x*x+y*y)+23*x*y*(x**3+y**3)+1314*x*x*y*y+152*x*x*y*y*(x+y)+4*x*x*y*y*(x*x+y*y)+12*x**3*y**3
    assert S.expand(864*(c(3)**2*B(n,4)-c(4)*B(n,3)**2)-a**3*b**3*(a-1)*(b-1)*(n-1)*(n-2)*P.subs({x:a-4,y:b-4}))==0
    assert all(v>0 for v in S.Poly(P,x,y).coeffs())
    assert S.expand((t+4)**3-7*(t+4)**2+10*(t+4)+12-(t**3+5*t**2+2*t+4))==0
    d={2:1,3:(9*B(b,3)+12*B(b,2)+b)/B(3*b,3),4:(3*B(b,4)+3*B(b,2))/B(3*b,4),5:3*B(b,5)/B(3*b,5),6:3*B(b,6)/B(3*b,6)}
    P3=9*b**4+54*b**3-127*b*b+50*b+6
    P4=3*b**5-19*b**4-41*b**3+455*b*b-1110*b+792
    P5=b**3-23*b*b+120*b-120
    targets={3:2*P3/(3*(3*b-2)**2*(3*b-1)**2),4:-2*P4/(9*(3*b-4)*(3*b-2)**2*(3*b-1)**2),5:2*(b-4)*(b-3)*(b-2)*P5/(9*(3*b-5)*(3*b-4)**2*(3*b-2)**2*(3*b-1)**2)}
    for k,rhs in targets.items():
        assert S.cancel(d[k]**2-d[k-1]*d[k+1]-rhs)==0
    for p,shift in [(P3,3),(P4,6),(P5,16)]:
        assert all(v>0 for v in S.Poly(p.subs(b,t+shift),t).coeffs())
    assert P4.subs(b,5)<0
    assert all(P5.subs(b,j)<0 for j in range(6,16))


def diagnostic():
    pairs=ranks=0
    for a in range(1,51):
        for b in range(a,201):
            c=coeff(a,b); N=a*b
            d=[Fraction(v,C(N,k)) for k,v in enumerate(c)]
            if a==1 or (a==b==2):
                failures=set(); equal=set(range(1,len(c)-1))
            elif a==2:
                failures={3} if b>=4 else set(); equal={1}
            elif a==3:
                failures=({4} if b>=6 else set())|({5} if 6<=b<=15 else set()); equal={1}
            else:
                failures={a+1} if b>=a+2 else set(); equal={1}
            for k in range(1,len(c)-1):
                diff=d[k]**2-d[k-1]*d[k+1]
                assert (diff<0)==(k in failures),(a,b,k,diff)
                assert (diff==0)==(k in equal),(a,b,k,diff)
                ranks+=1
            signs=[(v>u)-(v<u) for u,v in zip(c,c[1:])]
            nonuni=any(s<0 and 1 in signs[i+1:] for i,s in enumerate(signs))
            expect=(a==2 and b==8 or a==3 and 11<=b<=17 or a==4 and 12<=b<=39 or a>=5 and 2*a+4<=b<=(a+1)*factorial(a-1)+2*a+1)
            assert nonuni==expect,(a,b)
            if a>=4:
                assert {k for k in range(1,len(c)-1) if c[k]**2<=c[k-1]*c[k+1]}==failures
            pairs+=1
    print(f'PASS: exact symbolic certificates; {pairs} parameter pairs; {ranks} normalized rank tests')


if __name__=='__main__':
    certify()
    diagnostic()
