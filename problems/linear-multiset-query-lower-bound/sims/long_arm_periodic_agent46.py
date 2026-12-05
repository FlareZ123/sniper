#!/usr/bin/env python3
"""Exact small cyclotomic certificate and recurrence-identity diagnostics.
No external libraries. The finite norm check is a proof premise (see manuscript);
randomized identity tests are diagnostics only.
"""
from functools import lru_cache
from math import gcd
from random import Random

def trim(p):
    p=list(p)
    while p and p[-1]==0: p.pop()
    return p

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return trim(c)

def neg(a): return [-x for x in a]
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    if not a or not b: return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return trim(c)

def shift(a,j): return [0]*j+a if a else []
def rev(a,d):
    assert len(a)<=d+1
    return trim((a+[0]*(d+1-len(a)))[::-1])

def divmonic(a,b):
    assert b and b[-1]==1
    a=trim(a); q=[0]*max(0,len(a)-len(b)+1)
    while len(a)>=len(b):
        j=len(a)-len(b); c=a[-1]; q[j]=c
        for i,x in enumerate(b): a[j+i]-=c*x
        a=trim(a)
    return trim(q),a

def divz(a):
    assert not a or a[0]==0
    return a[1:]

def S(l): return [1]*l

def R(m): return list(range(1,m+1))+[1]

def phi(n): return sum(gcd(n,j)==1 for j in range(1,n+1))

@lru_cache(None)
def cyclo(n):
    p=[-1]+[0]*(n-1)+[1]
    for e in range(1,n):
        if n%e==0:
            p,rem=divmonic(p,cyclo(e)); assert not rem
    return p

def bareiss(a):
    a=[row[:] for row in a]; n=len(a); sign=1; last=1
    if n==0: return 1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None: return 0
            a[k],a[j]=a[j],a[k]; sign=-sign
        pivot=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=pivot*a[i][j]-a[i][k]*a[k][j]
                assert x%last==0
                a[i][j]=x//last
            a[i][k]=0
        last=pivot
    return sign*a[-1][-1]

def norm(poly,cp):
    d=len(cp)-1
    cols=[]
    for j in range(d):
        _,r=divmonic(shift(poly,j),cp)
        cols.append(r+[0]*(d-len(r)))
    return abs(bareiss(list(map(list,zip(*cols)))))

def norm_certificate():
    # phi(d)^2 >= d/2; phi(d) is even for d>=3, so phi(d)<24 => d<=968.
    orders=[d for d in range(2,2*22**2+1) if phi(d)<24]
    mins={}
    for m in (4,5):
        C=mul([1,-1],R(m)); vals=[]
        for d in orders:
            p=cyclo(d); deg=len(p)-1; assert deg==phi(d)
            a=norm(C,p)
            if (m,d)==(4,2): assert a==2; continue
            assert a>2**deg,(m,d,a,deg)
            vals.append((a,2**deg,d))
        from fractions import Fraction
        a,b,d=min(vals,key=lambda t:Fraction(t[0],t[1]))
        mins[m]=(d,a,b)
    assert 9**24>16*8**24
    print('cyclotomic certificate:',len(orders),'orders',orders)
    print('min norm/2^phi (order, numerator, denominator):',mins)


def arm_profiles(a):
    l=len(a); H=[]; V=[]
    for j,x in enumerate(a,1):
        H=add(H,[x]*j)
        V=add(V,[x*c for c in mul(S(j),S(l+1-j))])
    assert mul([1,-1],V)==sub(H,shift(rev(H,l-1),1))
    return H,V

def core_profiles(arms):
    q=[1]
    for a in arms: q=mul(q,S(len(a)+1))
    h=[];v=[];W=[]
    for a in arms:
        H,V=arm_profiles(a); q0,rem=divmonic(q,S(len(a)+1));assert not rem
        h=add(h,mul(H,q0));v=add(v,V);W=add(W,mul(V,q0))
    s=sum(map(len,arms))
    assert sub(h,shift(rev(h,s-1),1))==mul([1,-1],W)
    return q,h,v

def recurrence_check(m,arms,long,cycle):
    q,h,v=core_profiles(arms); s=sum(map(len,arms));b=len(long);d=m+s
    H,V=arm_profiles(long);U=arm_profiles(cycle)[1];r=R(m);A=S(b+1)
    assert rev(U,m-1)==U
    C=add(mul(q,U),mul(r,h));D0=add(U,v)
    J=divz(sub(mul([1,-1],D0),C))
    P=divz(sub(mul(mul([1,-1],r),q),[1]));Pv=rev(P,d)
    assert len(P)==d+1 and len(C)<=d and len(J)<=d
    L=sub(mul(Pv,J),rev(C,d-1));M=sub(mul(Pv,C),rev(J,d-1))
    denom=sub(mul(P,Pv),shift([1],d))
    assert len(denom)==2*d+1 and denom[0]==-(len(arms)+1)
    residual=sub(add(mul(sub(mul(q,A),[1]),U),mul(r,add(mul(q,H),mul(A,h)))),add(v,V))
    e=divz(mul([1,-1],residual))
    assert sub(add(mul(P,H),rev(H,b-1)),add(J,shift(C,b)))==e
    # Elimination, keeping the residual to test arbitrary signed inputs.
    lhs=mul(denom,H)
    rhs=add(add(L,shift(M,b)),sub(mul(Pv,e),rev(e,b+d-1)))
    assert lhs==rhs
    # Reverse-limit numerator and exact reverse elimination.
    K=sub(mul(P,rev(C,d-1)),shift(J,d));Khi=sub(mul(P,rev(J,d-1)),shift(C,d))
    rhs2=add(add(K,shift(Khi,b)),sub(mul(P,rev(e,b+d-1)),shift(e,d)))
    assert mul(denom,rev(H,b-1))==rhs2


def identity_diagnostics():
    rnd=Random(461208)
    for i in range(1000):
        m=rnd.randrange(4,16); lens=[rnd.randrange(1,10) for _ in range(rnd.randrange(1,5))]; b=rnd.randrange(1,25)
        draw=lambda n:[rnd.choice((-1,0,1)) for _ in range(n)]
        recurrence_check(m,[draw(a) for a in lens],draw(b),draw(m))
    print('1000 exact signed recurrence/reciprocity diagnostics PASS')

if __name__=='__main__':
    norm_certificate(); identity_diagnostics()
