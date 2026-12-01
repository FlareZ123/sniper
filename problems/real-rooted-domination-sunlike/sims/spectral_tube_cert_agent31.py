#!/usr/bin/env python3
"""Exact rational certificate for radius 1/5 tube rigidity."""
from fractions import Fraction as F
from spectral_gap_cert_agent31 import log_upper

CO=[F(20577,10000),F(11,5),F(6553,5000),F(901,2000),F(2037,10000)]
PS=[(1,0),(1,-1),(1,-2),(1,-3,1),(1,-4,3,1)]
D=F(1,5); ETA=F(1,2000)

def add(a,b): return a[0]+b[0],a[1]+b[1]
def neg(a): return -a[1],-a[0]
def mul(a,b):
    z=[x*y for x in a for y in b]; return min(z),max(z)
def sq_upper(a): return max(a[0]**2,a[1]**2)

def abs2_upper(p,t,v):
    # Horner representation P(t+iy)=A(t,v)+iy B(t,v), v=y^2.
    A=(F(p[0]),F(p[0])); B=(F(0),F(0))
    for c in p[1:]:
        A,B=add(add(mul(A,t),neg(mul(B,v))),(F(c),F(c))),add(A,mul(B,t))
    return sq_upper(A)+v[1]*sq_upper(B)

def lower(a,b):
    assert b<=0 or a>=0
    if b<=0:
        v=(D*D-a*a,D*D-b*b)
        base=2*b*b-b-2-D*D
    else:
        v=(D*D,D*D)
        z=min(max(F(1,2),a),b)
        base=z*z-z-2-D*D
    return base-sum(c*log_upper(abs2_upper(p,(a,b),v))/2 for p,c in zip(PS,CO))

def verify():
    A=sum((len(p)-1)*c for p,c in zip(PS,CO))
    # All auxiliary roots have modulus <=3: cubic has roots in (-1,0),
    # (1,2),(2,3); quadratic roots are in (0,1),(2,3).
    # At R>=6 the real energy >=R^2-R-2-2D^2 and total log penalty
    # <=A*(3+(R-6)/9); increasing difference and positive margin at 6.
    assert A<8 and 36-6-2-2*D*D-3*A>ETA and 12-1-A/9>0
    stack=[(-D,F(0),0)]+[(F(i),F(i+1),0) for i in range(6)]
    accepted=split=depth=0
    while stack:
        a,b,d=stack.pop()
        if lower(a,b)>=ETA:
            accepted+=1; depth=max(depth,d); continue
        assert d<30,(a,b,d)
        c=(a+b)/2
        stack.extend([(a,c,d+1),(c,b,d+1)])
        split+=1
    assert accepted==7+split
    print('PASS: tube radius',D,'margin',ETA,'accepted',accepted,
          'split',split,'max depth',depth,flush=True)

if __name__=='__main__': verify()
