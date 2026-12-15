#!/usr/bin/env python3
"""Exact rational certificate for a half-area convex region beating the circle.
Uses only the integer arithmetic in Python's standard library."""
from fractions import Fraction as F
from math import isqrt

# Coordinates relative to the center, one octant, scale 10^6.
# Small outward rounding ensures polygon area >= 1/2.
raw=[(398016,0),(395130,38917),(387597,77098),(377614,114548),
     (366261,151710),(352696,188520),(335340,224067),(313406,257206),
     (287162,287162)]
P=[(F(x,10**6),F(y,10**6)) for x,y in raw]

def det(a,b):return a[0]*b[1]-a[1]*b[0]
area=4*sum(det(a,b) for a,b in zip(P,P[1:]))
assert area>=F(1,2)
assert all(0<=y<=x<F(1,2) for x,y in P)
slopes=[(x-X)/(Y-y) for (x,y),(X,Y) in zip(P,P[1:])]
assert 0<slopes[0] and slopes[-1]<1 and all(a<b for a,b in zip(slopes,slopes[1:]))
# At s in [slopes[i-1], slopes[i]], support h=x_i+s*y_i.
# Integrate the exact one-sided miss expression, with a lower log enclosure.
def log_lo(z,terms=12):
    assert z>=1
    t=(z-1)/(z+1)
    return 2*sum(t**(2*k+1)/F(2*k+1) for k in range(terms))

sends=[F(0)]+slopes+[F(1)]
I=F(0)
for (x,y),u,v in zip(P,sends,sends[1:]):
    crossing=(F(1,2)-x)/(F(1,2)+y)
    a=min(v,max(u,crossing))
    # g=1/2+b_- = 1-x-(1/2+y)*s where b_->=0.
    I+=(1-x)*(a-u)-(F(1,2)+y)*(a*a-u*u)/2
    if a<v:
        assert a>0
        A=F(1,2)-y; B=F(1,2)-x
        I+=(A*A*(v-a)+2*A*B*log_lo(v/a)+B*B*(1/a-1/v))/2
polygon_lower=F(4,3)*I
assert polygon_lower>F(34549,100000)

# Circle of radius r=(2*pi)^(-1/2). Since pi<22/7, r>39885/100000.
r=F(39885,100000)
assert 2*F(22,7)*r*r<1
# g_circle(s) decreases; left Riemann sum bounds integral from above.
# Use integer square-root lower bounds for sqrt(1+s^2), then ceil each g.
N=4096; Q=10**8; R=10**12
sum_upper=0
for j in range(N):
    s=F(j,N)
    sqrt_lo=F(isqrt((N*N+j*j)*Q*Q),N*Q)
    h=r*sqrt_lo
    b=(1-s)/2-h
    if b>=0:g=F(1,2)+b
    else:
        assert j>0
        g=(s+b)**2/(2*s*s)
    z=g*R
    sum_upper+=(z.numerator+z.denominator-1)//z.denominator
circle_upper=F(4*sum_upper,3*N*R)
assert circle_upper<F(34497,100000)
print('area =',area, float(area))
print('polygon lower > 34549/100000; approximate rational bound',float(polygon_lower))
print('circle upper =',circle_upper, float(circle_upper),'< 34497/100000')
print('PASS: scaled polygon has area 1/2 and miss probability exceeds circle by >13/25000')
