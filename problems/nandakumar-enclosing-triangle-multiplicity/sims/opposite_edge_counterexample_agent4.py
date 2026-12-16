#!/usr/bin/env python3
"""Exact rational certificate for the opposite-edge dominance counterexample.

Uses only Fraction and integer square roots. The interval implementation follows
positive_component_limit_agent4.py; decimal output is display only.
"""
from fractions import Fraction as Q
from math import isqrt

class I:
    def __init__(self,a,b=None):
        if isinstance(a,I):
            assert b is None
            self.a,self.b=a.a,a.b
        else:
            self.a=Q(a);self.b=Q(a if b is None else b)
        assert self.a<=self.b
    def __add__(self,o):
        o=I(o);return I(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,o):return self+-I(o)
    def __rsub__(self,o):return I(o)+-self
    def __mul__(self,o):
        o=I(o);xs=[self.a*o.a,self.a*o.b,self.b*o.a,self.b*o.b]
        return I(min(xs),max(xs))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=I(o);assert o.a*o.b>0
        return self*I(1/o.b,1/o.a)
    def __rtruediv__(self,o):return I(o)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        z=I(1)
        for _ in range(n):z=z*self
        return z
    def sqrt(self):
        assert self.a>=0
        scale=10**30
        def floor(x):return isqrt(x.numerator*scale**2//x.denominator)
        return I(Q(floor(self.a),scale),Q(floor(self.b)+1,scale))

count=0
def pos(name,x):
    global count
    x=I(x);assert x.a>0,(name,x.a,x.b)
    count+=1
    print(name,'>',float(x.a))

sub=lambda a,b:tuple(x-y for x,y in zip(a,b))
dot=lambda a,b:sum(x*y for x,y in zip(a,b))
det=lambda a,b:a[0]*b[1]-a[1]*b[0]
norm=lambda a:I(dot(a,a)).sqrt()
P=[(Q(152,625),Q(0)),(Q(893,1250),Q(0)),
   (Q(11,17),Q(18,85)),(Q(126,725),Q(24,145))]
L=(Q(0),Q(0));R=(Q(19,25),Q(0));V=(Q(63,125),Q(12,25))
assert dot(sub(V,L),sub(V,L))==Q(87,125)**2
assert dot(sub(V,R),sub(V,R))==Q(68,125)**2
assert Q(19,25)+Q(87,125)+Q(68,125)==2
assert det(sub(V,L),sub(P[3],L))==0
assert det(sub(V,R),sub(P[2],R))==0
assert dot(sub(P[3],L),sub(P[3],L))==Q(6,25)**2
assert dot(sub(P[2],R),sub(P[2],R))==Q(6,25)**2
pos('base extouch left margin',Q(38,125)-P[0][0])
pos('base extouch right margin',P[1][0]-Q(38,125))
for j in range(4):
    pos('strict convexity '+str(j),det(sub(P[(j+1)%4],P[j]),sub(P[(j+2)%4],P[(j+1)%4])))
    pos('left triangle containment '+str(j),det(sub(P[j],L),sub(V,L))) if j!=3 else None
    pos('right triangle containment '+str(j),det(sub(V,R),sub(P[j],R))) if j!=2 else None
sqdiff=dot(sub(P[3],P[2]),sub(P[3],P[2]))-dot(sub(P[1],P[0]),sub(P[1],P[0]))
assert sqdiff==Q(3150447,770312500)
pos('opposite edge squared-length excess',sqdiff)

# Every local optimum with one flush side uses the two off-base vertices.
# The scalar profile has at most one stationary local minimum. Bracket it
# strictly inside its stable interval and bound its perimeter below by two.
root_intervals={
    1:('0.48628889163293136168120','0.48628889163293136168121'),
    2:('0.24438358093630438158425','0.24438358093630438158426'),
    3:('0.45175525723451339210193','0.45175525723451339210194'),
}
for i in range(4):
    e=sub(P[(i+1)%4],P[i]);d=sub(P[(i-1)%4],P[i]);c=sub(P[(i+2)%4],P[i])
    p=det(e,d);q=det(e,c);delta=dot(e,sub(c,d));ell=norm(e)
    pos('positive left height '+str(i),p)
    pos('positive right height '+str(i),q)
    kap=p/q+q/p
    def rad(m):return (p*q*(m+1/m)-p*p-q*q).sqrt()
    def G(m):
        m=I(m);rr=rad(m)
        return delta+rr-(1-m)*p*q*(1-m*m)/(2*m*m*rr)
    def stable(m):return 3+6*m*m-m**4-4*kap*m
    if i==0:
        m=Q(6,25);u=Q(2,5);v=Q(3,5)
        assert u*v==m
        assert u*u==m*(p-q*m)/(q-p*m)
        # The base length and profile square root are rational here.
        assert dot(e,e)==Q(589,1250)**2
        ell_exact=Q(589,1250)
        rr_exact=ell_exact*(1-m)-delta
        assert rr_exact>0 and rr_exact*rr_exact==p*q*(m+1/m)-p*p-q*q
        assert delta+rr_exact-(1-m)*p*q*(1-m*m)/(2*m*m*rr_exact)==0
        pos('base-zero stable critical point',stable(I(m)))
        continue
    a,b=root_intervals[i];m=I(a,b)
    pos('root lower derivative sign '+str(i),-G(m.a))
    pos('root upper derivative sign '+str(i),G(m.b))
    pos('root below height-ratio bound '+str(i),min(p/q,q/p)-m)
    pos('root stable interval '+str(i),stable(m))
    cost=2*(delta+rad(m))/(ell*(1-m))
    pos('one-flush perimeter excess '+str(i),cost-2)

# The unconstrained two-flush minimum at each polygon corner already exceeds
# two. This also covers all three-flush competitors and any endpoint-constrained
# corner minimum, without needing feasibility of the unconstrained candidate.
for i in range(4):
    a=sub(P[(i-1)%4],P[i]);b=sub(P[(i+1)%4],P[i]);z=sub(P[(i+2)%4],P[i])
    cross=det(a,b);lam=det(z,b)/cross;mu=det(a,z)/cross
    pos('corner coefficient lambda '+str(i),lam)
    pos('corner coefficient mu '+str(i),mu)
    an=norm(a);bn=norm(b)
    semiperim=lam*an+mu*bn+(2*lam*mu*(an*bn-dot(a,b))).sqrt()
    pos('two-flush semiperimeter excess '+str(i),semiperim-1)
print('PASS:',count,'strict rational inequalities; unique perimeter minimum 2')
