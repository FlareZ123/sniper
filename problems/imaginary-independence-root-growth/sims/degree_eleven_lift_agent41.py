#!/usr/bin/env python3
"""Exact rational bounds and compact integer replay for degree eleven.

No numerical optimization: these checks supplement the analytic proof.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb


def elementary(weights, cap=11):
    out = [1] + [0]*cap
    for w in weights:
        for j in range(cap, 0, -1):
            out[j] += w*out[j-1]
    return out


def concrete():
    s, h = F(5600), F(1,8)
    t = (28-8/s)/h
    w = (t-56)/81
    d4 = 70+81+108*w
    z3 = (d4-t/s)/h
    z = (z3-56-108-54*w)/196
    e = z3/s+h*s-(28+54+12*w+196+28*z)
    blocks = [[F(1)]*8, [F(3)]*4+[w], [F(14),F(14),z], [F(1),e]]
    assert 0<e<10 and sum(map(sum,blocks))<80
    S = [F(1)]+[sum(elementary(b)[j] for b in blocks) for j in range(1,12)]
    assert S[7]==8 and S[8]==8*h
    assert S[6]==8/s+h*S[5] and S[4]==S[5]/s+h*S[3]
    assert S[2]==S[3]/s+h*s and S[1]<s
    return s,h,blocks,S


def bounds():
    # K=56*(56/63)^(5/4)/21^(15/8)<1/5; all powers cleared.
    assert 56**18*5**8 < 63**10*21**15
    assert 5600**15 < 135**8*16**33
    assert 1300**15 < 135**8*8**33
    assert 135**16 > 35**15*16**9
    assert 5600**15 < 2500**8*8**33
    assert F(1,2)-F(15,280)-F(1,35)>F(2,5)
    assert F(11,70)+F(4,35)<F(3,10)
    assert F(3,14)*(F(8,35)+F(1,5))<F(1,10)
    assert F(9,3136)+F(501)*F(3,10)*F(1,8)/224+F(1,4)/259<F(1,8)
    print('PASS rational domain and mass bounds')


def attachments(blocks,q,t):
    for i,b in enumerate(blocks):
        for Q in combinations(range(len(b)),q):
            p=F(1)
            for k in Q:p*=b[k]
            yield t*p,i,tuple(k for k in range(len(b)) if k not in Q)


def weighted_repair(s,h,blocks,S,delta=F(1,100),eta=F(1,1000)):
    L=s+delta
    B={j:F(comb(9,j+1))*eta**j for j in range(2,9)}
    Y,V,W=S[7]+B[7],S[8]+B[8],S[6]+B[6]
    H=V/Y
    T=(W-Y/L)/H
    C5=70*S[8]
    u=(T-S[5]-B[5])/C5
    C4=35*S[7]; C3=15*S[6]; C2=5*S[5]
    Z=(S[4]+C4*u+B[4]-T/L)/H
    v=(Z-S[3]-C3*u-B[3])/(28*S[8])
    i,k=max(((i,k) for i,b in enumerate(blocks) for k in range(len(b))),key=lambda ik:blocks[ik[0]][ik[1]])
    c=blocks[i][k]
    E=Z/L+H*L
    leaf=(E-S[2]-C2*u-7*S[7]*v-B[2])/c
    assert min(u,v,leaf)>0
    aa=list(attachments(blocks,4,u))+list(attachments(blocks,6,v))+[(leaf,i,(k,))]
    # Directly check every repaired clique coefficient using actual links.
    repaired=S[:]
    for weight,i,N in aa:
        e=elementary([blocks[i][k] for k in N])
        for j in range(1,12):repaired[j]+=weight*e[j-1]
    assert [repaired[j]+B[j] for j in range(2,9)]==[E,Z,T/L+H*Z,T,W,Y,V]
    assert repaired[1]+35*eta<L
    print('PASS exact weighted repair',len(aa),'attachments')
    return L,H,Z,T,Y,aa


def iroot(n,k):
    if n<2:return n
    lo,hi=0,1<<((n.bit_length()+k-1)//k)
    while lo+1<hi:
        mid=(lo+hi)//2
        if mid**k<=n:lo=mid
        else:hi=mid
    return lo


def convolution(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return out


def lift(n,blocks,repair):
    L,H,Z,T,Y,aa=repair
    k=n//L
    A1=int(Z/L*k**2);A2=int(T/L*k**4);A3=int(Y/L*k**6);U=int(H*L*k**2)
    target=convolution([1,0,A1,0,A2,0,A3,0,1],[1,n,U,1])
    bb=[[int(w*k) for w in b] for b in blocks]
    actual=[1]+[sum(elementary(b)[j] for b in bb) for j in range(1,12)]
    for weight,i,N in aa:
        a=int(weight*k); e=elementary([bb[i][l] for l in N])
        for j in range(1,12):actual[j]+=a*e[j-1]
    added=0
    for j in range(11,1,-1):
        R=target[j]-actual[j]
        assert R>0,(j,R)
        while R:
            a=iroot(R,j)
            assert a>0 and a**j<=R<(a+1)**j
            R-=a**j;added+=1
            for i in range(1,j+1):actual[i]+=comb(j,i)*a**i
    assert actual[1]<=n
    actual[1]=n
    assert actual==target
    # Evaluate the monic quartic at negative bracket endpoints, exactly.
    def poly(z):return 1+A1*z+A2*z*z+A3*z**3+z**4
    assert poly(-F(999,1000)*A3)<0<poly(-F(1001,1000)*A3)
    print('PASS n=10^%d, %d residual blocks, vertex slack positive'%(len(str(n))-1,added))

if __name__=='__main__':
    bounds()
    s,h,blocks,S=concrete()
    repair=weighted_repair(s,h,blocks,S)
    for e in (40,60,90):lift(10**e,blocks,repair)
