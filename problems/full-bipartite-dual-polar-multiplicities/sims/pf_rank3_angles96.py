#!/usr/bin/env python3
# Exact algebra and compact continuum cover for monotone rank-three angles.
from fractions import Fraction as F
try:
    from middle_pf96 import I,abc,disc,T
except ImportError:
    from middle_pf import I,abc,disc,T

class P(dict):
    def __init__(self,x=0):
        if isinstance(x,dict):super().__init__((k,F(v)) for k,v in x.items() if v)
        else:super().__init__({(0,0,0):F(x)} if x else {})
    def __add__(a,b):
        b=b if isinstance(b,P) else P(b);s=dict(a)
        for k,v in b.items():s[k]=s.get(k,0)+v
        return P(s)
    __radd__=__add__
    def __neg__(a):return P({k:-v for k,v in a.items()})
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        b=b if isinstance(b,P) else P(b);s={}
        for i,v in a.items():
            for j,w in b.items():
                k=tuple(x+y for x,y in zip(i,j));s[k]=s.get(k,0)+v*w
        return P(s)
    __rmul__=__mul__
    def __pow__(a,n):
        r=P(1)
        for _ in range(n):r=r*a
        return r
    def der(a,j):
        return P({tuple(x-(i==j) for i,x in enumerate(k)):v*k[j] for k,v in a.items() if k[j]})
    def row(a,i,j):return {k[2]:v for k,v in a.items() if k[:2]==(i,j)}

def lower(row,a,b):return sum(c*(a if c>=0 else b)**k for k,c in row.items())

def algebra():
    q=P({(1,0,0):1,(0,0,0):2});v=P({(0,1,0):1,(0,0,0):1});d=P({(0,0,1):1});D=v*(q*q-1)-d;N=(q+1)*(1+(v+1)*q)
    pq=(2*v*q*N-N.der(0)*D)*(q-1)**2-d*D**2
    for i,a in enumerate([9,24,22,8,1]):
        assert pq.row(i,2)=={0:F(a),1:F(-a)}
        assert lower(pq.row(i,1),F(0),F(7,6))>a
        assert lower(pq.row(i,0),F(0),F(7,6))>0
    assert all(i<=4 and j<=2 for i,j,k in pq)
    assert N.der(1)*D-N*D.der(1)==-(q+1)*(q*d+(q+1)*(q*q-1))
    S=v+d;A,B,C=abc(q,v);L=A-S
    Q=2*A.der(0)*C-L*C.der(0)
    V=(L+2*(q+q*q)*S)*C-S*L*C.der(1)
    for pp in [Q,V]:
        pairs=set((i,j) for i,j,k in pp)
        assert all(lower(pp.row(i,j),F(2,5),F(7,6))>=0 for i,j in pairs)
        assert lower(pp.row(0,0),F(2,5),F(7,6))>0
    assert all(c>0 for c in T(q,v,F(2,5)).values())
    assert T(q,v,1)==(v-1)*(q-2)**3+(5*v-7)*(q-2)**2+(7*v-17)*(q-2)+3*v-12
    assert (F(35,6)*F(7,6)>4 and (F(117,16)-F(7,6))*(F(117,16)-2-F(7,2))>4)
    print('PASS shifted polynomial identities and coefficient sign bounds')

def cover():
    stack=[(I(F(2),F(11)),I(F(1),F(7)),0)];c={'accepted':0,'excluded':0,'split':0};worst=None;md=0;leaves=[]
    while stack:
        q,v,depth=stack.pop();md=max(md,depth)
        if disc(q.l,v.l)>0:status='excluded';cert=None
        else:
            cap=1+(q.h+1)/(v.h*v.h*(q.h-1))
            if cap>=F(7,6):status='accepted';cert=F(1)
            elif T(q.h,v.h,cap)<0:status='accepted';cert=-T(q.h,v.h,cap)
            else:status='split';cert=None
        c[status]+=1
        if status=='split':
            if depth>=24:raise RuntimeError(('uncertified',q,v))
            if (q.h-q.l)/9 >= (v.h-v.l)/6:
                m=(q.l+q.h)/2;stack.extend([(I(m,q.h),v,depth+1),(I(q.l,m),v,depth+1)])
            else:
                m=(v.l+v.h)/2;stack.extend([(q,I(m,v.h),depth+1),(q,I(v.l,m),depth+1)])
        else:
            leaves.append((q,v,status))
            if cert is not None:worst=cert if worst is None else min(worst,cert)
    print('PASS',c,'max depth',md,'min margin',worst)
    return leaves

if __name__=='__main__':algebra();cover()
