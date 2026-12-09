#!/usr/bin/env python3
"""Exact elimination of all unequal-phase checks for the symmetric five-term family."""
from symmetric_boundary_agent49 import S,Q,s,x,v,certify,controls,bisect
from math import comb
b,w,z,t=S.symbols('b w z t')
p=(1-s)**2+4*s*x*x
q=b*b+4*s*s*v*v+4*s*b*x*v
R=sum(comb(4,j)*comb(2,k)*(2*s*v)**(4-j)*b**j*s**k*S.chebyshevt(4+2*k-j,x) for j in range(5) for k in range(3))
D=(2*(q-4*p)**3+27*p*q*q+27*R).expand()
cap=1-s-7*s*s*(Q(11,50)-s)
A=S.cancel(D.subs({v:1,x:Q(1,2),b:1-s-7*s*s*(Q(11,50)-s)*w},simultaneous=True)/s).expand()
print('small-a upper cap',certify(-A,(s,w),((Q(0),Q(11,50)),(Q(0),Q(1))),True),flush=True)
C=2*t-1+s*(8*t*t-8*t+1)
K=3-2*t+s*(1-8*(1-t)**2)
U=t*K*K-4*s*s*(1-t)
V=C*C-cap**2*(1-t)
def either_nonnegative(A,B,variables,box):
    """Exhaustive shared subdivision, accepting a box iff A>=0 or B>=0."""
    da,aa=controls(A,variables,box);db,bb=controls(B,variables,box)
    stack=[(aa,bb,0)];leaves=depth_max=0
    while stack:
        a,b,dep=stack.pop();depth_max=max(depth_max,dep)
        if min(a)>=0 or min(b)>=0:leaves+=1;continue
        assert not(max(a)<0 and max(b)<0), ('both negative',box,dep)
        assert dep<60,('unresolved disjunction',box,dep)
        j=dep%len(variables)
        a1,a2=bisect(da,a,j);b1,b2=bisect(db,b,j)
        stack.append((a1,b1,dep+1));stack.append((a2,b2,dep+1))
    return leaves,depth_max
U0=S.cancel(U.subs(t,s*s*z)/s**2).expand()
V0=S.cancel(V.subs(t,s*s*z)/s**2).expand()
print('small-a disjunction',either_nonnegative(U0,V0,(s,z),((Q(0),Q(11,50)),(Q(0),Q(4)))),flush=True)
V1=S.cancel((C*C-(1-s)**2*(1-t))/t).expand()
print('large-a disjunction',either_nonnegative(U,V1,(s,t),((Q(11,50),Q(367,1000)),(Q(0),Q(1)))),flush=True)
print('PASS: symmetric stability is equivalent to equal-phase degree-eight sign test',flush=True)
