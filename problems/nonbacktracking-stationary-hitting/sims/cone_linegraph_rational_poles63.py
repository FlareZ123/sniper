#!/usr/bin/env python3
"""Exact symbolic certificate for all-fixed-b line-graph finiteness.

Requires SymPy.  All finite loops below are over analytically proved
small-case bounds; no order or degree cutoff is used as evidence.
"""
from fractions import Fraction
from math import gcd
import sympy as S


X, k, q, d, m, h, Z = S.symbols("X k q d m h Z")
u = k + q
H = k + 2
b = q - 1
J = S.expand(X * (q*d-u) * (d-H) - b*q*d)
E = q*d-q-u
Feta = q*d*(d-1)-u*H
LW = X*k*(q*d-u)+2*q*u
BW = X*k*k*(q-1)+2*X*k*q+2*k*q*(q+1)+4*q*q
Beta = X*X*k*k*(q-1)+2*X*X*k*q+2*X*k*q*(q+1)+6*X*q*q+q*q*(q-1)


def same(a, b):
    assert S.cancel(a-b) == 0, S.factor(a-b)


# These are complete resultant identities, including every scalar factor.
same(S.resultant(J, E, d), -q*q*(q-1)*(X*k+k+2*q))
same(S.resultant(J, d-2, d), X*k*(k-q)-2*q*(q-1))
same(S.resultant(J, q*d-2*u, d),
     -q*u*(X*k*(q-2)+2*q*(q-1)))
same(S.resultant(J, X*(d-H)-b, d), -X*X*u*b)
same(S.resultant(J, Feta, d), -q*H*u*b*Beta)
same(S.resultant(J, LW, d), X*q*q*u*BW)
same(J.subs(d, 0), X*u*H)
same(J.subs(d, H), -b*q*H)


# The unshifted local scalar at a root of J, and its Vieta trace.
x = q*(d-2)/k + u+1 + q*(d-u-1)*(d-2)/E
xdivision = u*d/k + (k*k-2*q*q)/(k*q)-k*u*(q-1)/(q*E)
same(x, xdivision)
sum_d = k+2+u/q+(q-1)/X
product_E = -q*(q-1)*(X*k+q+u)/X
same(S.resultant(J, E, d)/(X*q), product_E)
trace = u*sum_d/k+2*k/q-4*q/k + k*u*X*(q*sum_d-2*(q+u))/(q*q*(X*k+q+u))


# Check the pre-existing trace separation's k>0 polynomial certificate.
A = k**4*(q-1)+k**3*(2*q*q+q)+k*k*(q**3-q*q)-k*q**3
B = 2*k**3*q*(q+1)+k*k*q*q*(5*q+4)+k*q**3*(3*q-2)-2*q**4
C = q*q*(q-1)*(k+q)*(k+2*q)
same((trace-4)*X*k*q*q*(X*k+k+2*q), X*X*A+X*B+C)
K, Q = S.symbols("K Q")
for polynomial in (A, B, C):
    shifted = S.Poly(S.expand(polynomial.subs({k: K+1, q: Q+2})), K, Q)
    assert all(coefficient > 0 for coefficient in shifted.coeffs())

# The h>=2 trace certificate.  Its monotonicity in X is explicit in the
# two negative rational terms; the minimum uses X=u+2h+1.
V, VV = S.symbols("V VV")
qh=V+h
trace_h=trace.subs({k:-h,q:qh})
trace_h_form=V*V*(qh-1)/(qh*qh)+qh/h-3*h/qh \
    -V*(qh-1)/(h*X) \
    -V*(h*V*(qh-1)+qh*(qh+V))/(qh*qh*(X*h-qh-V))
same(trace_h-4,trace_h_form)
trace_den=h*(h+V)**2*(2*h+V+1)*(2*h*h+h*V-2*V)
trace_min_num=S.cancel(trace_h_form.subs(X,V+2*h+1)*trace_den)
trace_coefficients=[h**4*(3*h-5)*(6*h*h+h+3),
    h**3*(57*h**3-45*h*h-h-51),
    2*h*h*(34*h**3-27*h*h-12*h-29),
    h*(38*h**3-41*h*h-19*h-26),
    10*h**3-15*h*h-4*h-4,h*(h-2)]
same(trace_min_num.subs(V,VV+h),
     sum(coefficient*VV**j for j,coefficient in enumerate(trace_coefficients)))
for coefficient in trace_coefficients:
    shifted=S.Poly(S.expand(coefficient.subs(h,K+2)),K)
    assert all(value>0 for value in shifted.coeffs())


# Certificates for the only nontrivial scalar-resultant signs, h>=3.
same(Beta.subs({k:-h, X:q+Z}),
     q*q*((h*h-4*h+7)*q-(h+1)**2)
     +2*q*((h*h-3*h+3)*q-h*(h+1))*Z
     +h*((h-2)*q-h)*Z*Z)
same(BW.subs({k:-h, X:q+Z}),
     q*((h-2)**2*q-h*(h+2)) + h*((h-2)*q-h)*Z)
HH, QQ = S.symbols("HH QQ")
eta_shifted = S.Poly(S.expand(Beta.subs({k:-h, X:q+Z})
                             .subs(q, 2*h+QQ).subs(h, HH+3)), HH, QQ, Z)
assert all(coefficient > 0 for coefficient in eta_shifted.coeffs())
w_shifted = S.Poly(S.expand(BW.subs({k:-h, X:q+Z})
                           .subs(q, 2*h+QQ).subs(h, HH+4)), HH, QQ, Z)
assert all(coefficient > 0 for coefficient in w_shifted.coeffs())
same(BW.subs({k:-3, X:q+4}), q*q-3*q-36)
assert S.Poly(S.expand((q*q-3*q-36).subs(q, QQ+8)), QQ).all_coeffs() == [1,13,4]
assert BW.subs({X:10,k:-3,q:6}) == -18
assert Beta.subs({X:10,k:-3,q:6}) == 720


def necessary(mm, uu, qq):
    xx = uu+2*mm+1
    if not (mm>=2 and uu>=mm*(mm-1)//2 and qq>=2):
        return False
    if 2*xx % (mm+1) or not xx*uu>(qq-1)*qq or qq-1>=xx or uu==qq:
        return False
    return gcd((qq-1)//gcd(qq-1,xx), uu//gcd(uu,qq)) == 1


# h=1 compatibility forces u|(2m+1), hence m<=5.  Enumerate that proved set.
h1 = []
for mm in range(2,6):
    for uu in range(mm*(mm-1)//2, 2*mm+2):
        if (2*mm+1)%uu == 0 and necessary(mm,uu,uu+1):
            h1.append((mm,uu,uu+1,uu+2*mm+1))
assert h1 == [(2,1,2,6),(3,7,8,14)]
for mm,uu,qq,xx in h1:
    sub = {X:xx,k:-1,q:qq}
    assert BW.subs(sub) != 0 and Beta.subs(sub) != 0
    assert (X*k+k+2*q).subs(sub) != 0
    assert (X*k*(k-q)-2*q*(q-1)).subs(sub) != 0
    assert (X*k*(q-2)+2*q*(q-1)).subs(sub) != 0
same(trace.subs({X:6,k:-1,q:2}), 4)
same(trace.subs({X:14,k:-1,q:8}), S.Rational(1023,32))
same(x.subs({X:6,k:-1,q:2})-2, -2*(d-1)*(d-2)/(2*d-3))
assert S.discriminant(J.subs({X:6,k:-1,q:2}), d) == 112


# h=3, q=6 or 7: simplicity and integral order leave only K5, q=6.
h3small = []
for qq in (6,7):
    uu=qq-3
    for mm in range(3,uu+1):
        xx=uu+2*mm+1
        if uu>=mm*(mm-1)//2 and 2*xx%(mm+1)==0:
            h3small.append((mm,uu,qq,uu+2*mm+1))
assert h3small == [(3,3,6,10)]


# H=0: exact x(d*) and the corrected necessary integrality condition.
X0=2*m+q-1
d0=(q-2)/q+(q-1)/X0
x0=S.cancel(x.subs({k:-2,d:d0}))
N0=-q**4+(m*m-m+5)*q**3+(9*m-9)*q*q+(4*m*m-16*m+7)*q-2*(2*m-1)**2
same(x0, N0/(m*q*q*X0))
t=2*m-1
same(S.rem(N0, q*q, q), t*((q-2)*t-6*q))
same(S.factor(J.subs({k:-2,X:X0})), d*(X0*(q*d-q+2)-(q-1)*q))
same(LW.subs({k:-2,X:X0,d:d0}), -2*q)
same(Feta.subs(k,-2), q*d*(d-1))

# The proof gives q|2(2m-1), hence m<=8; all loops use that bound.
linear_cases=[]
for mm in range(2,9):
    for qq in range(max(3,mm*(mm-1)//2+2), 4*mm-1):
        if (2*(2*mm-1))%qq or not necessary(mm,qq-2,qq):
            continue
        xx=qq+2*mm-1
        value=x0.subs({m:mm,q:qq})
        assert value.is_Rational and value.q>1
        linear_cases.append((mm,qq,2*xx//(mm+1),str(value)))
assert linear_cases == [(2,6,6,'13/18'),(3,5,5,'3/2'),
                        (5,18,9,'163/135'),(8,30,10,'997/360')]

# Feta can share the linear pole only at d*=1.  Simplicity rules out q>=6.
same(S.factor((d0-1)*q*X0), (q-1)*(q-2)-4*m)
eta_linear=[]
for qq in range(3,6):
    numerator=(qq-1)*(qq-2)
    if numerator%4==0:
        mm=numerator//4
        if necessary(mm,qq-2,qq):
            eta_linear.append((mm,qq))
assert eta_linear == [(3,5)]

print('PASS: all six scalar resultant identities and pole specializations')
print('PASS: exact positivity certificates and all proved small-case bounds')
print('PASS: H=0 rational local scalar; four candidates all nonintegral')
print('PASS: unique eta collision (N,r,b)=(5,4,4), handled separately')
print('This is a same-invocation symbolic verification, not persistent review.')
