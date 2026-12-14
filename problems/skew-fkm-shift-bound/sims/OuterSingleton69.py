#!/usr/bin/env python3
"""Exact constructive certificates for (1,q,r,1), Agent 69.
No solver dependency. All coefficient vectors in descending degree order.
"""
from math import comb, factorial
from itertools import permutations
from collections import Counter

def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return tuple(z)

def add(p,q):
    z=[0]*max(len(p),len(q))
    for i,a in enumerate(p): z[i]+=a
    for i,b in enumerate(q): z[i]+=b
    return tuple(z)

def scale(p,c): return tuple(c*a for a in p)

def word(shifts):
    p=(1,)
    for a in shifts: p=mul(p,(1,a))
    return p

def rootpol(q,r,k):
    w=q+r-k; N=q+r+2
    F=comb(N,q+1); C=comb(N,k-1)
    fine=tuple(range(1,q))+tuple(range(1,r))
    coarse=tuple(range(1,w))+tuple(range(1,k))
    T=F*q*r,F*(q+r),F,0
    B=-C*(w*w+3*w+1),C*(w*w-w-6),C*(4*w+1),6*C
    return add(mul(T,word(fine)),mul(B,word(coarse)))

def checkdet(q,r,k):
    left=(q-1,0,k-r,k-r); right=(q-1,q-1,k-1,k-r)
    N=q+r+2; P=(0,)*(N+1)
    for perm in permutations(range(4)):
        sign=(-1)**sum(perm[i]>perm[j] for i in range(4) for j in range(i+1,4))
        lengths=[right[i]-left[j]+1-i+j for i,j in enumerate(perm)]
        if min(lengths)<0: continue
        roots=[]; den=1
        for i,j,m in zip(range(4),perm,lengths):
            den*=factorial(m); roots.extend(range(i-j,i-j+m))
        assert len(roots)==N and factorial(N)%den==0
        P=add(P,scale(word(roots),sign*factorial(N)//den))
    assert P==rootpol(q,r,k)+(0,), (q,r,k,P,rootpol(q,r,k)+(0,))

def allocate_linear(M,A):
    assert M>=0 and A>=1
    q,r=divmod(M,A)
    return Counter({(A,):q, **({(r,):1} if r else {})})

def lift_with_low(c2,c1,c0,A):
    W=Counter()
    t0=allocate_linear(c0,A); n0=sum(t0.values())
    for (a,),m in t0.items(): W[tuple(sorted((1,1,a)))]+=m
    c1-=2*c0+n0
    t1=allocate_linear(c1,A); n1=sum(t1.values())
    for (a,),m in t1.items(): W[(0,1,a)]+=m
    c2-=c0+2*n0+c1+n1
    t2=allocate_linear(c2,A)
    for (a,),m in t2.items(): W[(0,0,a)]+=m
    return sum(W.values()),W

def put(W,roots,count):
    assert count>=0
    if count: W[tuple(sorted(roots))]+=count

def cert_big(q,r,k):
    assert 1<=k<=q<=r
    w=q+r-k; assert w>=6
    N=q+r+2; F=comb(N,q+1); C=comb(N,k-1)
    fine=tuple(range(1,q))+tuple(range(1,r))
    coarse=tuple(range(1,w))+tuple(range(1,k))
    W=Counter(); A=w-1
    if k==q==r:
        A=w; L=F*q*r-C*(w*w+3*w+1)
        B=F*(q+r)+C*(w*w-w-6); D=F+C*(4*w+1); E=6*C
        c,rem=divmod(E,w); assert not rem
        b=B-w*L; assert D==w*b+c
        put(W,fine+(w,0,0),L-b+c)
        put(W,fine+(w,0,1),b-2*c)
        put(W,fine+(w,1,1),c)
    elif k==q:
        L=F*q*r-C*(w*w+3*w+1)
        B=F*(q+r)+C*(w*w-w-6); D=F+C*(4*w+1); E=6*C
        cnt,T=lift_with_low(B,D,E,A)
        for shifts,m in T.items(): put(W,fine+shifts,m)
        put(W,fine+(0,0,0),L-cnt)
    else:
        put(W,coarse+(1,2,3),C)
        for b in (w-2,w-2,w-3,w-3): put(W,coarse+(0,1,b),C)
        rem=w*w-5*w-6
        linear=allocate_linear(rem,A); L=5+sum(linear.values())
        for (a,),m in linear.items(): put(W,coarse+(0,0,a),m*C)
        assert L<=w+1
        K=C*(w*w+3*w+1+L)
        put(W,fine+(0,1,1),F)
        linear=allocate_linear(F*(q+r-2),A)
        cost=F+sum(linear.values()); assert cost<=3*F
        for (a,),m in linear.items(): put(W,fine+(0,0,a),m)
        n=K
        for i in range(q-k):
            low=k+i; high=r+i
            n1=(n*high+low-1)//low
            d=n1-n; delta=n1*low-n*high
            assert 0<=delta<=d*low
            base=tuple(range(1,r))+tuple(range(1,k))+tuple(range(k,k+i))+tuple(range(r+i+1,w))+(0,0,0)
            a,rem=divmod(delta,low)
            put(W,base+(low,),a)
            put(W,base+(rem,),bool(rem))
            put(W,base+(0,),d-a-bool(rem))
            n=n1
        put(W,fine+(0,0,0),F*q*r-cost-n)
    return A,W

# Quotient by H_r H_k, exact integer coefficients.
SMALL={
    (1,1,1):(3,[((1,2,3),1)]),
    (1,2,1):(2,[((0,0,2),4),((0,1,2),2),((1,1,2),3)]),
    (2,2,2):(2,[((0,0,2),2),((1,1,2),10),((2,2,2),2)]),
    (1,3,1):(2,[((0,0,1),3),((0,0,2),12),((0,1,2),5),((1,1,1),6)]),
    (2,2,1):(2,[((0,0,0,0),12),((0,0,0,1),17),((0,0,1,2),13),((0,1,1,1),16),((1,1,2,2),3)]),
    (2,3,2):(2,[((0,0,1),31),((0,0,2),9),((0,1,2),30),((1,1,1),2),((2,2,2),5)]),
    (3,3,3):(3,[((0,0,3),28),((0,1,3),14),((1,1,3),56)]),
    (1,4,1):(3,[((0,0,1),16),((0,0,3),12),((0,1,1),25),((1,1,2),1),((1,2,2),1)]),
    (2,3,1):(3,[((0,0,0,0),47),((0,0,0,1),52),((0,0,1,1),1),((0,0,1,2),26),((0,1,1,1),52),((1,1,1,1),2),((2,2,2,2),1)]),
    (2,4,2):(3,[((0,0,1),72),((0,0,3),7),((0,1,1),134),((2,2,3),1),((2,3,3),2)]),
    (3,3,2):(3,[((0,0,0,0),102),((0,0,0,2),170),((0,0,3,3),48),((0,1,1,2),1),((0,2,3,3),5),((1,1,1,2),72)]),
    (3,4,3):(3,[((0,0,0),176),((0,0,3),226),((0,3,3),58),((3,3,3),8)]),
    (4,4,4):(4,[((0,0,4),396),((0,3,4),141),((3,4,4),15)]),
    (1,5,1):(4,[((0,0,0),36),((0,0,2),1),((0,0,4),25),((0,1,1),31),((1,1,1),6)]),
    (2,4,1):(4,[((0,0,0,0),1),((0,0,0,1),336),((0,0,1,1),40),((0,0,2,4),1),((0,0,3,4),23),((0,1,4,4),1),((0,2,2,3),2),((0,3,4,4),1),((1,1,2,4),1),((1,2,2,4),1)]),
    (2,5,2):(4,[((0,0,0),3),((0,0,1),241),((0,0,2),3),((0,0,4),2),((0,1,1),215),((1,1,1),6),((3,4,4),1)]),
    (3,3,1):(4,[((0,0,0,0,1),240),((0,0,0,0,3),1),((0,0,0,0,4),197),((0,0,0,3,4),1),((0,0,0,4,4),60),((0,0,1,1,1),1),((0,0,2,3,3),1),((0,0,4,4,4),7),((0,1,1,1,2),2),((0,1,1,1,3),1),((0,1,1,2,2),2),((0,1,2,2,3),5),((1,1,1,1,1),70),((1,1,1,1,2),1)]),
    (3,4,2):(4,[((0,0,0,1),660),((0,0,1,3),15),((0,0,3,4),54),((0,1,1,1),198),((1,1,1,1),216)]),
    (3,5,3):(4,[((0,0,1),362),((0,0,4),4),((0,1,1),930),((1,1,2),1),((1,1,3),4),((4,4,4),4)]),
    (4,4,3):(4,[((0,0,0,1),660),((0,0,1,3),249),((0,0,3,4),144),((0,1,3,3),54),((1,1,1,1),1080)]),
    (4,5,4):(4,[((0,0,4),280),((0,1,1),1929),((0,1,2),1),((0,1,4),205),((1,1,3),6),((2,3,3),54)]),
    (5,5,5):(5,[((0,0,5),1254),((0,1,5),957),((1,1,5),594)]),
}

def cert(q,r,k):
    assert 1<=k<=q<=r
    if q+r-k>=6: return cert_big(q,r,k)
    A,T=SMALL[q,r,k]; W=Counter()
    common=tuple(range(1,r))+tuple(range(1,k))
    for shifts,m in T: put(W,common+shifts,m)
    return A,W

def verify(q,r,k,A,W):
    n=q+r+2; w=q+r-k; P=(0,)*n
    expected=(3 if w==1 else w if w==2 or q==r==k else w-1)
    assert A==expected
    for shifts,m in W.items():
        assert m>=0 and len(shifts)==n-1 and min(shifts,default=0)>=0 and max(shifts,default=0)<=A
        P=add(P,scale(word(shifts),m))
    assert P==rootpol(q,r,k), (q,r,k,A,P,rootpol(q,r,k))
    checkdet(q,r,k)

if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser()
    ap.add_argument('--max',type=int,default=20)
    a=ap.parse_args()
    expected_small={(q,r,k) for q in range(1,6) for r in range(q,6) for k in range(1,q+1) if q+r-k<=5}
    assert set(SMALL)==expected_small
    for q,r,k in sorted(SMALL): verify(q,r,k,*cert(q,r,k))
    n=0
    for q in range(1,a.max+1):
        for r in range(q,a.max+1):
            for k in range(1,q+1):
                if q+r-k<6: continue
                verify(q,r,k,*cert(q,r,k)); n+=1
    print('PASS small certificates',len(SMALL),'analytic constructor diagnostics',n)
