#!/usr/bin/env python3
"""All-exponent zero-gap mark-index-one frontier, exact integer/Fraction arithmetic."""
from collections import Counter, defaultdict
from functools import lru_cache
from fractions import Fraction
from itertools import product
import sys

@lru_cache(None)
def words(n):
    out=[()]
    def rec(w,g):
        for t in range(w[-1]+g,n+1):
            v=w+(t,)
            out.append(v)
            rec(v,t-w[-1])
    for t in range(1,n+1):
        out.append((t,))
        rec((t,),t+1)
    return out

def pairs(h,n):
    pre=defaultdict(list)
    for w in words(n):
        pre[tuple(t for t in w if t<h)].append(w)
    for ws in pre.values():
        A=[w for w in ws if h not in w]
        B=[w for w in ws if h in w]
        yield from product(A,B)

def coeff(a,b,h,n):
    A=set(a);B=set(b);H=[1]
    E=[int(h+j in B)-int(h+j in A) for j in range(1,n+1)]
    for j in range(1,n+1):
        H.append(1-int(j in B)-sum(E[i-1]*H[j-i] for i in range(1,j+1)))
    return H

def init_state(w):
    bits=sum(1<<j for j in w)
    if not w:return (bits,0,1)
    return (bits,w[-1],w[-1]-w[-2] if len(w)>1 else w[-1]+1)

def can(st,j):return j-st[1]>=st[2]
def put(st,j):
    b,t,g=st
    return (b|(1<<j),j,j-t if t else j+1)
def bit(st,j):return (st[0]>>j)&1
def exts(a,b,j):
    ca=can(a,j);cb=can(b,j)
    yield a,b
    if ca and cb:yield put(a,j),put(b,j)
    if ca:yield put(a,j),b
    if cb:yield a,put(b,j)
def hnext(a,b,h,H,n):
    return 1-bit(b,n)-sum((bit(b,h+j)-bit(a,h+j))*H[n-j] for j in range(1,n+1))

def trim(a):
    a=tuple(a);n=len(a)
    while n>1 and not a[n-1]:n-=1
    return a[:n]
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return trim(c)
def neg(a):return tuple(-x for x in a)
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:c[i+j]+=x*y
    return trim(c)
def sh(a,d):return (0,)*d+a
def wtuple(a):return tuple(j for j in range(1,a[1]+1) if bit(a,j))
def wp(w,N,upper):
    a=[0]*(max(w,default=0)+1)
    for i in w:a[i]=1
    a=tuple(a)
    if not upper:return a,(1,)
    l=w[-1] if w else 0
    g=w[-1]-w[-2] if len(w)>1 else l+1
    t=max(N+1,l+g);d=t-l if l else t+1
    b=(1,)+(0,)*(d-1)+(-1,)
    return add(mul(a,b),(0,)*t+(1,)),b

@lru_cache(maxsize=16384)
def hinterval(a,b,h,N):
    a0,a1=wp(a,N,False),wp(a,N,True)
    b0,b1=wp(b,N,False),wp(b,N,True)
    def H(A,B):
        an,ad=A;bn,bd=B
        n=mul(sub(bd,mul((1,-1),bn)),ad)
        d=mul((1,-1),sub(mul(bn,ad),mul(an,bd)))
        assert d[:h]==(0,)*h and d[h]==1
        return n,d[h:]
    return H(a0,b1),H(a1,b0)

@lru_cache(maxsize=4096)
def homopowers(F,n):
    p=[(1,)]
    for _ in range(n):p.append(mul(p[-1],F))
    return p

@lru_cache(maxsize=16384)
def transform(H,F,h):
    n,d=H;D=max(len(n),len(d))-1;p=homopowers(F,D)
    def hp(a):
        r=(0,)
        for j,c in enumerate(a):
            if c:r=add(r,sh(tuple(c*x for x in p[D-j]),h*j))
        return r
    return mul(F,hp(n)),hp(d)

def positive(a,C):
    j=next((i for i,x in enumerate(a) if x),None)
    if j is None or a[j]<0:return False
    a=a[j:];n=len(a)-1
    return a[0]*C**n+sum(c*C**(n-i) for i,c in enumerate(a) if i and c<0)>0

def lt(a,b,C):return positive(sub(mul(b[0],a[1]),mul(a[0],b[1])),C)
def disjoint(a,b,C):return lt(a[1],b[0],C) or lt(b[1],a[0],C)

@lru_cache(None)
def nearness(h):
    m1=m2=0
    for a,b in pairs(h,2*h):
        H=tuple(coeff(a,b,h,h));A=init_state(a);B=init_state(b)
        for a1,b1 in exts(A,B,2*h+1):
            x=hnext(a1,b1,h,H,h+1);m1=max(m1,abs(x))
            for a2,b2 in exts(a1,b1,2*h+2):
                y=hnext(a2,b2,h,H+(x,),h+2);m2=max(m2,abs(y))
    C=3
    while Fraction(m1,C)+Fraction(m2,C*C)+Fraction(2**(h+3),C*C*(C-2))+Fraction(4,C)>=1:C+=1
    return m1,m2,C

def large(h,C,maxN):
    assert C>=nearness(h)[2]
    st=[];counts=[]
    for a,b in pairs(h,2*h):
        H=tuple(coeff(a,b,h,h));c=1-sum(H)%2
        F=H[:-1]+(H[-1]-c,)
        if not F[-1]:continue
        ca=init_state((2,) if c else ());cb=init_state((1,))
        st.append((F,init_state(a),init_state(b),ca,cb))
    initial=len(st);qN=2
    for N in range(2*h,maxN+1):
        if N>2*h:
            qN1=max(2,1+(N-h)//h)
            if qN1>qN:
                st=[(F,A,B,c,d) for F,A,B,C0,D0 in st for c,d in exts(C0,D0,qN1)]
                qN=qN1
            st=[(F,a,b,C0,D0) for F,A,B,C0,D0 in st for a,b in exts(A,B,N)]
        ns=[];checked=len(st)
        for F,A,B,C0,D0 in st:
            ha=hinterval(wtuple(A),wtuple(B),h,N)
            hb=hinterval(wtuple(C0),wtuple(D0),1,qN)
            hb=tuple(transform(v,F,h) for v in hb)
            if not disjoint(ha,hb,C):ns.append((F,A,B,C0,D0))
        st=ns;counts.append((N,qN,checked,len(st)))
        if not st:break
    return initial,counts,st

def wval(w,N,p,upper):
    v=sum((Fraction(1,p**m) for m in w),Fraction(0))
    if upper:
        l=w[-1] if w else 0;g=w[-1]-w[-2] if len(w)>1 else l+1
        t=max(N+1,l+g);d=t-l if l else t+1
        v+=Fraction(p**d,p**t*(p**d-1))
    return v

@lru_cache(maxsize=32768)
def uint(a,b,N,p):
    A0,A1=wval(a,N,p,False),wval(a,N,p,True)
    B0,B1=wval(b,N,p,False),wval(b,N,p,True)
    C=Fraction(p,p-1)
    assert B0>A1
    return (C-B1)/(B1-A0),(C-B0)/(B0-A1)

def isprime(n):
    if n<2:return False
    if not n%2:return n==2
    if not n%3:return n==3
    d=5
    while d*d<=n:
        if not n%d or not n%(d+2):return False
        d+=6
    return True

def possible_prime(n):
    # Rejection is a compositeness proof; acceptance need not be a prime proof.
    if n<2:return False
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n%a==0:return n==a
    d=n-1;s=0
    while d%2==0:d//=2;s+=1
    for a in (2,3,5,7,11,13,17):
        if a>=n:continue
        x=pow(a,d,n)
        if x in (1,n-1):continue
        for _ in range(s-1):
            x=x*x%n
            if x==n-1:break
        else:return False
    return True

def small(h,C,N,maxN):
    candidates=[];counters=Counter()
    for p in range(3,C,2):
        if not isprime(p):continue
        for a,b in pairs(h,N):
            l,u=uint(a,b,N,p)
            for T in range(l.numerator//l.denominator,u.numerator//u.denominator+1):
                c=1-T%2;q=T-c
                if q<=p or q<5:continue
                counters['integer']+=1
                ca=(2,) if c else ();cb=(1,);qN=2
                ql,qu=uint(ca,cb,qN,q)
                if u<ql or qu<l:continue
                counters['interval']+=1
                if not possible_prime(q):continue
                candidates.append((p,q,init_state(a),init_state(b),init_state(ca),init_state(cb),qN))
    counts=[]
    for j in range(N+1,maxN+1):
        ns=[];checked=0
        for p,q,A,B,CA,CB,qN in candidates:
            qN1=max(qN,1+(j-h)//h)
            qc=[(CA,CB)]
            for qq in range(qN+1,qN1+1):
                qc=[(c,d) for ca,cb in qc for c,d in exts(ca,cb,qq)]
            for a,b in exts(A,B,j):
                l,u=uint(wtuple(a),wtuple(b),j,p)
                for ca,cb in qc:
                    checked+=1
                    ql,qu=uint(wtuple(ca),wtuple(cb),qN1,q)
                    if not (u<ql or qu<l):ns.append((p,q,a,b,ca,cb,qN1))
        candidates=ns;counts.append((j,checked,len(ns)))
        if not ns:break
    return counters,counts,candidates

EXPECTED={
    6:((9,12,17),82,19,654,[(3,1229),(3,1511)]),
    7:((17,25,24),364,22,4542,[(3,4919),(5,122069)]),
    8:((20,28,28),463,24,5447,[(7,7709267)]),
    9:((36,53,44),1496,28,27210,[]),
    10:((34,47,44),1843,31,32325,[(5,14764999),(5,14770499)]),
    11:((77,113,85),6003,34,173737,[(3,297719),(3,300149),(3,387017),(5,52965499),(7,2644141723)]),
    12:((60,84,72),6584,37,160287,[(3,827873),(3,873989),(3,1099223),(5,317792999)]),
}
if __name__=='__main__':
    for h in map(int,sys.argv[1:] or EXPECTED):
        m1,m2,C=nearness(h)
        init,L,ls=large(h,C,3*h+12)
        assert not ls
        c,D,ss=small(h,C,2*h,5*h+6)
        residual=sorted({(s[0],s[1]) for s in ss})
        assert all(isprime(q) for p,q in residual)
        got=((m1,m2,C),init,L[-1][0],c['integer'],residual)
        assert got==EXPECTED[h],(h,got,EXPECTED[h])
        print('PASS',h,got,flush=True)
        print('symbolic levels:',L,flush=True)
        print('numeric levels:',D,flush=True)
