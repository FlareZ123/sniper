#!/usr/bin/env python3
"""Exact all-real parameter certificate for the a=2, c=b+3 annular exclusion.
Uses the sparse rational polynomial ring from scherbak_disk125.py.
No sampling of the parameter domain and no numerical root calculations.
"""
from fractions import Fraction as F
from scherbak_disk125 import P, choose


def quartic(b, h):
    n = b+h
    delta = (b+1)*(b+2)*(b+3)
    return [2*delta, 2*delta*n, delta*n*(n-1),
            h*((b+2)*(b+3)*n*(n-1)-2*(h-1)*(h-2)),
            n*h*(h-1)*((b+3)*(n-1)-2*(h-2))]


def scaled(cs, u, v):
    """v^m p((u/v)z), descending coefficients."""
    m = len(cs)-1
    return [c*u**(m-i)*v**i for i,c in enumerate(cs)]


def boundary(cs):
    A,B,C,D,E=cs
    # Nonreal unit roots require cos(theta)=-(B-D)/(2(A-E)) if A!=E.
    # Substitution in the real-part equation yields J=0.
    J=(B-D)*(E*B-A*D)+(C-A-E)*(A-E)**2
    return A-E, A-B+C-D+E, A+B+C+D+E, J


def check_positive(p, open_h=False):
    assert p and all(v > 0 for v in p.values())
    if open_h:
        assert p.get((0,0),0)>0 or any(i==0 and j>0 for i,j in p)
    else:
        assert p.get((0,0),0)>0
    return (max(i+j for i,j in p),len(p),p.get((0,0),0))


def schur_count(p):
    """Exact Rouche count with strict endpoint tests; no circle roots."""
    p=list(p)
    m=len(p)-1
    assert p[0]!=0
    if not m:
        return 0
    a,c=p[0],p[-1]
    if abs(a)<abs(c):
        return m-schur_count(p[::-1])
    assert abs(a)>abs(c)
    return 1+schur_count([a*u-c*v for u,v in zip(p,p[::-1])][:-1])


def p4_lower():
    H=P({(0,1):1}); n=H+6
    # Check the P4 coefficients against the literal recurrence formula.
    q=[3*n**2, 6*n**2, (n+1)*(5*n-6), 2*(n-2)*(n+1)]
    ratio=(n-2)*(n-3)/12
    raw=[choose(n,j)*(n/2)**(3-j) for j in range(4)]
    raw[-2]-=ratio*n/2
    raw[-1]-=ratio*n
    assert [24*c for c in raw]==[n*c for c in q]
    # t=(n-2)/4 z means y=(n-2)/(2n) z in the t=n/2 y list.
    q=scaled(q,n-2,2*n)[::-1]
    margins=[]
    while len(q)>1:
        a,c=q[0],q[-1]
        margins.extend(check_positive(p) for p in (a-c,a+c))
        q=[a*u-c*v for u,v in zip(q,q[::-1])][:-1]
    check_positive(q[0]); print('P4 reciprocal Schur margins',margins)


def main():
    k=P({(1,0):1}); H=P({(0,1):1}); h=H+2
    for name,b,u,v,sgn in [('upper',k+4,k+4+h,2,1),
                            ('lower',k+5,h+2,k+6,-1),
                            ('lower4',P(4),h+2,4,-1)]:
        cs=scaled(quartic(b,h),u,v)
        a,minus,plus,J=boundary(cs)
        tests=[check_positive(p,open_h=(name=='lower4')) for p in (sgn*a,minus,plus,J)]
        print(name,'strict boundary certificates (degree, terms, constant):',tests)
    for b in (4,5):
        h=3;n=b+h
        for rad in (F(n,2),F(h+2,4 if b==4 else b+1)):
            cs=scaled(quartic(b,h),rad.numerator,rad.denominator)
            count=schur_count(cs)
            assert count==2
            print('base exact Schur count',b,h,rad,count,cs)
    p4_lower()
    print('PASS: all parameter certificates and exact base root counts')

if __name__=='__main__':
    main()
