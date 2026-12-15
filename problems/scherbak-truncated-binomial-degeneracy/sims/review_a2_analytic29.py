#!/usr/bin/env python3
"""Independent exact analytic coefficient checks for the A125 a=2 review.
Requires SymPy; no floating-point calculation is used in the certificates."""
import math
from fractions import Fraction as F
import sympy as sp

H,K,n,h,b,t=sp.symbols('H K n h b t')
def positive_poly(expr, variables=(H,)):
    pol=sp.Poly(sp.cancel(expr),*variables,domain=sp.QQ)
    assert pol.coeffs() and min(pol.coeffs())>0
    const=pol.eval({v:0 for v in variables}) if len(variables)>1 else pol.eval(0)
    assert const>0
    return (pol.total_degree(),len(pol.coeffs()),const)
def binom_sym(n,j):
    return sp.prod(n-i for i in range(j))/math.factorial(j)
def P_b_poly(bb):
    cs=[binom_sym(n,j) for j in range(bb)]
    ratio=sp.prod(n-i for i in range(2,bb))*sp.Rational(2,math.factorial(bb))
    cs[-2]-=ratio
    cs[-1]-=n*ratio
    return cs
def scaled_schur(bb,radius,base,reverse=False):
    coeffs=[sp.Poly(sp.expand((c*radius**(bb-1-i)).subs(n,base+H)),H,domain=sp.QQ) for i,c in enumerate(P_b_poly(bb))]
    if reverse: coeffs=coeffs[::-1]
    margins=[]
    while len(coeffs)>1:
        a,c=coeffs[0],coeffs[-1]
        for x in (a-c,a+c):
            assert min(x.coeffs())>0 and x.eval(0)>0
            margins.append((x.degree(),len(x.coeffs())))
        coeffs=[a*coeffs[i]-c*coeffs[-1-i] for i in range(len(coeffs)-1)]
    assert coeffs[0].eval(0)>0
    return margins
for bb in (4,5,6):
    print("upper disk",bb,scaled_schur(bb,n/2,bb+1))
print("lower reciprocal b=4",scaled_schur(4,(n-2)/4,6,True))
N=b+h
D=(b+1)*(b+2)
B2=N*(N-1)/2
Q=B2-h*(h-1)/D
C=B2*h/(b+1)-N*h*(h-1)/D
r=h/b
assert sp.cancel(C-b*(N+1)*N*h/(2*D))==0
print("cubic sign L",positive_poly((2*D*b**2*(r*r-N*r+Q-C/r)).subs(b,K+4),(K,h)))
print("cubic sign M",positive_poly((4*D*b**2*(Q-N*r+r*r-N*N/4)).subs(b,K+4),(K,h)))
Delta=D*(b+3)
R1=h/(b+1);R2=h*(h-1)/D;R3=h*(h-1)*(h-2)/Delta
quart=sp.Poly(sp.cancel(2*Delta*((t+N)*(t**3-R3)+B2*(t**2+R1*t+R2))),t)
def quart_margins(bb,hh,u,v,sign,variables):
    coeffs=[sp.Poly(sp.expand(sp.cancel(c*u**(4-i)*v**i).subs({b:bb,h:hh},simultaneous=True)),*variables,domain=sp.QQ) for i,c in enumerate(quart.all_coeffs())]
    A,B,C,D,E=coeffs
    margins=[sign*(A-E),A-B+C-D+E,A+B+C+D+E,(B-D)*(E*B-A*D)+(C-A-E)*(A-E)**2]
    out=[]
    for j,M in enumerate(margins):
        assert min(M.coeffs())>0
        if not (bb==4 and j in (0,3) and v==4): assert M.eval({x:0 for x in variables})>0
        out.append((M.total_degree(),len(M.coeffs()),M.eval({x:0 for x in variables})))
    return out
print("outer",quart_margins(K+4,H+2,N,2,1,(K,H)))
print("inner >=5",quart_margins(K+5,H+2,h+2,b+1,-1,(K,H)))
print("inner b4",quart_margins(4,H+2,h+2,4,-1,(H,)))
def count_inside(co):
    if len(co)==1:
        assert co[0]!=0
        return 0
    a,c=co[0],co[-1]
    assert a!=0 and abs(a)!=abs(c)
    if abs(a)<abs(c):
        return len(co)-1-count_inside(co[::-1])
    q=[a*co[i]-c*co[-1-i] for i in range(len(co)-1)]
    return 1+count_inside(q)
for bb,uu,vv in [(4,7,2),(4,5,4),(5,8,2),(5,5,6)]:
    co=[int(c.subs({b:bb,h:3}))*uu**(4-i)*vv**i for i,c in enumerate(quart.all_coeffs())]
    assert count_inside(co)==2
    print("base count",bb,uu,vv,2,co)
v=lambda j:F(67*(64-j),65*(65+j))
w=lambda j:(j-2)*math.prod(v(i) for i in range(2,j))
for j,cut in [(3,F(19,20)),(5,F(47,20)),(7,F(14,5))]:
    z=min(w(j),w(j+1))
    assert z>cut
    print("paired loss",j,z)
assert F(68,945)<F(3,4)**8
assert F(711,3640)<F(2,9) and F(211,1040)<F(2,9) and F(34,195)<F(2,9)
assert F(583,450)**2-8*F(191,900)==-F(3911,202500)
assert 2*11**25<12**25 and F(4,3)+F(8,25)+F(32,625)<2
assert sum(4*b+1 for b in range(4,64))==8100
assert sum(4*b+3 for b in range(4,64))==8220
print("PASS independent exact analytic coefficient margins and counts")
