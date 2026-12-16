#!/usr/bin/env python3
"""Independent rational interval certificate for A3 and A70; stdlib only."""
from math import isqrt
from fractions import Fraction as F
SCALE=10**14
class R:
    def __init__(self,x=0,rad=1):
        if isinstance(x,R): self.d=x.d.copy();return
        self.d={} if x==0 else {rad:F(x)}
    def __add__(self,other):
        other=R(other); z=R();z.d=self.d.copy()
        for r,v in other.d.items(): z.d[r]=z.d.get(r,F(0))+v
        return z
    __radd__=__add__
    def __neg__(self):
        z=R();z.d={r:-v for r,v in self.d.items()};return z
    def __sub__(self,other):return self+-R(other)
    def __rsub__(self,other):return R(other)+-self
    def __mul__(self,other):
        z=R();z.d={r:F(other)*v for r,v in self.d.items()};return z
    __rmul__=__mul__
    def __truediv__(self,n):return self*F(1,n)
    def bounds(self):
        lo=hi=F(0)
        for r,v in self.d.items():
            a=isqrt(r*SCALE*SCALE); l=F(a,SCALE);u=l if a*a==r*SCALE*SCALE else F(a+1,SCALE)
            if v<0:l,u=u,l
            lo+=v*l;hi+=v*u
        return lo,hi
def gt(x,y,label):
    lo,hi=(R(x)-y).bounds();assert lo>0,(label,lo,hi);return lo
def f(i,j):return R(i+j,i*i+j*j)
def g(i):return i*(f(i,2)-f(2,2)/2)
def D(i,j):return f(i,j)-f(i,2)-f(j,2)+f(2,2)
C=D(3,3);A=D(3,4)-C;B=D(4,4)-2*D(3,4)+C;ep=A-C
alpha=2*g(2)-g(4);beta=g(4)-g(2);gamma=g(3)-g(2);K=beta-2*gamma
checks=[(C,0,'C>0'),(A,B,'A>B'),(B,ep,'B>eps'),(ep,0,'eps>0'),(K,11,'K>11'),(22,K,'K<22'),(26,gamma,'gamma<26'),(0,alpha,'alpha<0'),(6,f(2,2)/2,'f22/2<6'),(f(2,2)-f(1,2),F(9,2),'leaf charge'),(11,2*C+6*A+2*B+D(4,4),'old ell'),(F(81,10),2*C+7*A+2*B,'old n0'),(F(9,2),C+4*A+B,'old Z'),(F(37,10),2*C+3*A,'old R')]
for x,y,l in checks:gt(x,y,l)
canon={(1,0),(1,1),(2,0)}
old_bounds={(0,1):21,(0,2):6,(0,3):2,(0,4):20,(1,2):18,(0,5):61,(1,3):61,(2,1):44,(0,6):134,(1,4):136,(2,2):121,(3,0):107}
M=2*C+A;J=C+2*A+B;E=M+D(4,4)
for x,y,l in [(K-E,F(167,10),'new length gap'),(F(22,10),M,'M<2.2'),(3,J,'J<3')]:gt(x,y,l)
for d in range(1,7):
    for c in range(d//2+1):
        b=d-2*c;r=b if c!=1 else max(b-1,0);z=max(c-2,0)
        q=g(d)-alpha-beta*c-gamma*b
        old_loss=F(81,10)*(c==0)+F(9,2)*z+F(37,10)*r+4*(d==1)+b*max(d-4,0)
        new_q=q+M*(c==0)-J*z-M*r-4*(d==1)-b*max(d-4,0)
        if (c,b) in canon:
            assert all(v==0 for v in q.d.values())
            assert old_loss==0 and all(v==0 for v in new_q.d.values())
        else:
            gt(q-old_loss,old_bounds[c,b],f'old defect {(c,b)}')
            gt(new_q,F(174,10),f'new defect {(c,b)}')
            print('noncanonical',c,b,'new lower floor',int(new_q.bounds()[0]*1000)/1000)
print('PASS: every pinned radical inequality, all noncanonical d<=6, new length >16.7, new vertex >17.4')
for d in range(7,1000):
    t=d-7;assert d**3+d*d-43*d==t**3+22*t*t+118*t+91
