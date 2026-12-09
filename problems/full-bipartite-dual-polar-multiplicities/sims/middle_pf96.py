#!/usr/bin/env python3
from fractions import Fraction as F
from dataclasses import dataclass
from math import isqrt
@dataclass(frozen=True)
class I:
    l:F; h:F
    def __add__(a,b):
        b=b if isinstance(b,I) else I(F(b),F(b));return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return b+-a
    def __mul__(a,b):
        b=b if isinstance(b,I) else I(F(b),F(b));s=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h];return I(min(s),max(s))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=b if isinstance(b,I) else I(F(b),F(b));assert b.l>0;return a*I(1/b.h,1/b.l)
    def __pow__(a,n):
        if n==0:return I(F(1),F(1))
        assert a.l>=0 and n>=1;return I(a.l**n,a.h**n)
def abc(q,v):
    A=v*(q*q+q+1)
    B=v*v*(q+q*q+q**3)+(q-1)*(v+2)+(q*q-1)*(1+(v+1)*q)
    C=v**3*q**3+(q-1)*(v+2)*v*q*q+(q*q-1)*(1+(v+1)*q)*v
    return A,B,C
def disc(q,v):
    A,B,C=abc(q,v);return A*A*B*B-4*B**3-4*A**3*C-27*C*C+18*A*B*C
def T(q,v,d):
    # T(v+d)
    return ((q-1)*(v+2)-d*v*(q-1)+d*d)*(v*(q*q-1)-d)-(q*q-1)*(1+(v+1)*q)*d

def bracket(q,v,depth=12):
    # Lower bisection: each positive interval certifies d <= root.
    l=F(0);h=F(7,6)
    for _ in range(depth):
        d=(l+h)/2
        if T(q,v,d).l>0:l=d
        else:h=d
    lo=l;l=F(0);h=F(7,6)
    for _ in range(depth):
        d=(l+h)/2
        if T(q,v,d).h<0:h=d
        else:l=d
    return I(v.l+lo,v.h+h)

def check(q,v):
    if disc(q.l,v.l)>0:return 'excluded',None
    S=bracket(q,v)
    # A,C strictly increasing by their displayed positive forms
    A0,B0,C0=abc(q.l,v.l);A1,B1,C1=abc(q.h,v.h)
    if A0<=S.h:return 'split',None
    cos=(A0-S.h)**2-C1/S.l-3
    if cos<=0:return 'split',None
    M=max(F(2),S.h)
    # R ceil of positive root of R^2-2MR-4 to 1/256
    k=(2*M*256).__floor__()
    while F(k,256)**2-2*M*F(k,256)-4<=0:k+=1
    R=F(k,256);Z=(R+1/R)**2
    p=Z**2-(C0/S.h+4)*Z+(A1-S.l)**2
    if p<0:return 'accepted',(S,R,cos,-p)
    return 'split',None

def run():
    stack=[(I(F(2),F(11)),I(F(1),F(7)),0)]
    counts={'accepted':0,'excluded':0,'split':0};maxd=0;worst=[None,None];leaves=[]
    while stack:
        q,v,d=stack.pop();maxd=max(maxd,d)
        status,cert=check(q,v);counts[status]+=1
        if status=='split':
            if d>40:raise RuntimeError(('failed',q,v))
            if (q.h-q.l)/9 >= (v.h-v.l)/6:
                m=(q.l+q.h)/2;stack.append((I(m,q.h),v,d+1));stack.append((I(q.l,m),v,d+1))
            else:
                m=(v.l+v.h)/2;stack.append((q,I(m,v.h),d+1));stack.append((q,I(v.l,m),d+1))
        else:
            if cert:
                if worst[0] is None or cert[2]<worst[0]:worst[0]=cert[2]
                if worst[1] is None or cert[3]<worst[1]:worst[1]=cert[3]
            leaves.append((q,v,status,cert))
        if sum(counts.values())%1000==0:print(counts,maxd,flush=True)
    print('PASS',counts,'depth',maxd,'min margins',list(map(float,worst)))
    return leaves
if __name__=='__main__':run()
