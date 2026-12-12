#!/usr/bin/env python3
"""Exact rational coefficient checks for the Wan partial result.
Requires SymPy. No finite-field search or probabilistic step.
"""
import sympy as s

def P(d, delta):
    xs = s.symbols('a2:'+str(d))
    exponent = s.Rational(delta-1,d)
    terms = {}
    def go(i, rem, ks):
        if i == len(xs):
            if rem == 0:
                K = sum(ks)
                terms[tuple(ks)] = (s.prod(exponent-j for j in range(K)) /
                                    s.prod(s.factorial(k) for k in ks))
            return
        weight = i+2
        for k in range(rem//weight+1):
            go(i+1,rem-weight*k,ks+[k])
    go(0,delta,[])
    return s.Poly.from_dict(terms,xs,domain=s.QQ).as_expr()

a,b,c,e = s.symbols('a2 a3 a4 a5')
R=s.Rational
def eq(lhs,rhs):
    assert s.expand(lhs-rhs)==0,(lhs,rhs)

eq(P(3,2),a/3)
eq(P(4,2),a/4)
eq(P(4,6).subs(a,0),R(5,32)*b*b)

eq(P(6,2),a/6)
A=2*b*e+c*c
B=-10*b**3*e-15*b*b*c*c+36*c*e*e
C=22*b**5*e+55*b**4*c*c-360*b*b*c*e*e-240*b*c**3*e-12*c**5+72*e**4
eq(P(6,8).subs(a,0),R(7,72)*A)
eq(P(6,14).subs(a,0),R(91,15552)*B)
eq(P(6,20).subs(a,0),R(1729,2239488)*C)
eq(B-4*e*(5*b**3+9*c*e),-15*b*b*A)
G=s.groebner([A,5*b**3+9*c*e],b,c,e,domain=s.QQ)
eq(G.reduce(C-R(72,5)*(4*c**5+5*e**4))[1],0)
eq(G.reduce(c**6-R(72,5)*c*e**4)[1],0)

eq(P(5,2),a/5)
eq(P(5,7).subs(a,0),R(6,25)*b*c)
eq(P(5,12).subs(a,0),-R(11,625)*(b**4-5*c**3))
eq(P(5,4),-R(3,25)*(a*a-5*c))
eq(P(5,9).subs(c,a*a/5),R(8,625)*b*(a**3-5*b*b))
eq(P(5,14).subs(c,a*a/5),-R(26,15625)*a*b*b*(6*a**3-35*b*b))
eq(P(5,3),R(2,5)*b)
eq(P(5,8).subs(b,0),R(7,625)*(a*a-5*c)*(2*a*a-5*c))
eq(P(5,18).subs({b:0,c:2*a*a/5}),R(17,1953125)*a**9)
print("All exact rational coefficient identities verified.")
