#!/usr/bin/env python3
# Exact rational continuum certificates for the rank-three one-band law.
# Companion file middle_pf96.py supplies I, abc, disc, T, bracket.
from fractions import Fraction as F
try:
    from middle_pf96 import I,abc,disc,bracket
except ImportError: # local development name
    from middle_pf import I,abc,disc,bracket

def U(q,v):
    A,B,C=abc(q,v);return C-2*B+4*A-8

def edge(q,v):
    if disc(q.l,v.l)>0:return 'excluded',None
    S=bracket(q,v)
    A0,_,C0=abc(q.l,v.l);A1,_,C1=abc(q.h,v.h)
    if A0<=S.h:return 'split',None
    f=(A0-S.h)**2-C1/S.l-3
    if f<=0:return 'split',None
    M=max(F(2),S.h);k=(2*M*256).__floor__()
    while F(k,256)**2-2*M*F(k,256)-4<=0 or 3*F(k,256)<=7*S.h:k+=1
    R=F(k,256);Z=(R+1/R)**2
    p=Z**2-(C0/S.h+4)*Z+(A1-S.l)**2
    if p<0:return 'accepted',(S,R,f,-p)
    return 'split',None

def angle(q,v):
    if disc(q.l,v.l)>0 or U(q.l,v.l)>=0:return 'excluded',None
    S=bracket(q,v);S1=min(S.h,F(2))
    if S.l>=S1:return 'excludedS',S
    A0,_,C0=abc(q.l,v.l);A1,_,C1=abc(q.h,v.h)
    if A0>S1:
        p=S1**4-C0*S.l-4*S.l**2+(A1-S.l)**2
        if p<0:return 'accepted',(S,-p)
    return 'split',None

def cover(fn,ql,qh,vl,vh):
    ql,qh,vl,vh=map(F,(ql,qh,vl,vh));stack=[(I(ql,qh),I(vl,vh),0)]
    counts={};maxd=0;worst=None;leaves=[]
    while stack:
        q,v,d=stack.pop();maxd=max(maxd,d);status,cert=fn(q,v)
        counts[status]=counts.get(status,0)+1
        if status=='split':
            if d>=28:raise RuntimeError(('uncertified',q,v))
            if (q.h-q.l)/(qh-ql)>=(v.h-v.l)/(vh-vl):
                m=(q.l+q.h)/2;stack.append((I(m,q.h),v,d+1));stack.append((I(q.l,m),v,d+1))
            else:
                m=(v.l+v.h)/2;stack.append((q,I(m,v.h),d+1));stack.append((q,I(v.l,m),d+1))
        else:
            if status=='accepted' and (worst is None or cert[-1]<worst):worst=cert[-1]
            leaves.append((q,v,status,cert))
    print('PASS',fn.__name__,counts,'max depth',maxd,'min p margin',float(worst))
    return leaves

# Small exact bivariate ring for the two unbounded coefficient identities.
class P(dict):
    def __init__(self,x=0):
        if isinstance(x,dict):super().__init__((k,v) for k,v in x.items() if v)
        else:super().__init__({(0,0):x} if x else {})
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
        for (i,j),v in a.items():
            for (k,l),w in b.items():s[i+k,j+l]=s.get((i+k,j+l),0)+v*w
        return P(s)
    __rmul__=__mul__
    def __pow__(a,n):
        r=P(1)
        for _ in range(n):r=r*a
        return r

def shifted():
    q=P({(1,0):1,(0,0):9});v=P({(0,1):1,(0,0):1});A,B,C=abc(q,v)
    p=C-46*A;h=-19**3+3610*A-1900*B+1000*C
    expected1=[[7,2833,3555,729],[546,1499,1196,243],[114,221,134,27],[6,10,5,1]]
    expected2=[[24951,2852110,1998900,729000],[31290,984290,698200,243000],[5910,112910,80800,27000],[300,4300,3100,1000]]
    for pp,ee in [(p,expected1),(h,expected2)]:
        assert pp==P({(i,j):ee[i][j] for i in range(4) for j in range(4)})
        assert min(pp.values())>0
    assert F(3,4)+F(1,13)==F(43,52)<F(5,6)
    assert 18*3**9*10*16 < 4*11**10
    assert (F(1)+F(1,22**2))**4*(F(1)+F(1,22))**4<2
    print('PASS two shifted polynomials and phase constants')

if __name__=='__main__':
    shifted();cover(edge,2,11,1,7);cover(angle,2,9,1,2)
