#!/usr/bin/env python3
"""Independent integer diagnostics for the minus-divisor proof; no search premise."""
from collections import Counter
from itertools import accumulate
from math import gcd
import random


def kernel(r, m, t):
    k = m*r-2; K = k+1; l = t*K+r-1
    q = [0]*K; q[0]=1; q[1]=-1
    for a in range(1,m): q[a*r-1]=1; q[a*r]=-1
    b = [-q[i]-(0 if i==1 else (-1)**i) for i in range(1,K)]
    c = [q[i%K]-(i==l) for i in range(1,l+1)]
    return k,l,b,c


def pref(w): return list(accumulate(w,initial=0))


def paired(d,bits):
    u=[];v=[]
    for z,b in zip(d,bits):
        u.append(1 if z==1 else 0 if z==-1 else b)
        v.append(0 if z==1 else 1 if z==-1 else b)
    return u,v


def coeff(c,n,a):
    c[n]+=a
    if not c[n]: del c[n]


def xm1(c,n,a):
    coeff(c,n+1,a);coeff(c,n,-a)


def complement_hist(k,l,b,c,o,p,deficit):
    """Direct combinatorial counting, not a series identity."""
    B,C,F=pref(b[::-1]),pref(c[::-1]),pref(c)
    H=Counter()
    for short in (0,1):
        for j in range(k+1):
            q=deficit-short-j
            if 0<=q<=l: H[B[j]+C[q]+p*short]+=1
    i=deficit-(k+2)
    if i>=0:
        for j in range(i+1): H[o+p+B[-1]+F[j]+C[i-j]]+=1
    return H


def hist_delta(U,V):
    D=Counter(U);D.subtract(V);return {j:v for j,v in D.items() if v}


def alternating_direct(k,l,b,c,wb,wc,o):
    H=0
    for D,W in [(pref(b),pref(wb)),(pref(c),pref(wc))]:
        for i in range(len(D)):
            for j in range(i+1,len(D)):
                H+=(-1)**(j-i)*(D[j]-D[i])*(W[j]-W[i])
    B,C,W,Z=pref(b),pref(c),pref(wb),pref(wc)
    for a in (0,1):
        for i in range(k+1):
            for j in range(l+1):
                H+=(-1)**(1+a+i+j)*(a+B[i]+C[j])*(o+W[i]+Z[j])
    return H


def first_direct(k,l,b,c):
    F=[0]*(k+l+3);B,C=pref(b),pref(c);F[1]=1
    for D in (B,C):
        for i in range(len(D)):
            for j in range(i+1,len(D)): F[j-i]+=D[j]-D[i]
    for a in (0,1):
        for i in range(k+1):
            for j in range(l+1): F[1+a+i+j]+=a+B[i]+C[j]
    return F


def check(r,m,t,rng):
    h=r//2;M=m*r;k,l,b,c=kernel(r,m,t);T=m*(h+1)-2
    assert k==M-2 and gcd(k,l)==1
    assert pref(b)==[int(i%r in range(1,r-2,2)) for i in range(k+1)]
    assert pref(c)[-1]==-1
    rev=pref(c[::-1]);assert rev[:M]==[-int(i%r==r-1) for i in range(M)]
    assert rev[M:M+r]==[-int(i==r-2) for i in range(r)]
    assert not any(first_direct(k,l,b,c))
    wb=[rng.choice((-1,1)) if z==0 else 0 for z in b]
    wc=[rng.choice((-1,1)) if z==0 else 0 for z in c]
    o=rng.choice((-1,1))
    expected=(h-1)*sum(-(m-a)*wb[a*r-2]+a*wb[a*r-1] for a in range(1,m))
    assert alternating_direct(k,l,b,c,wb,wc,o)==expected
    bu,bv=paired(b,[1]*k);assert sum(bu)==sum(bv)==T
    count=0
    for _ in range(4):
        last=[0]*(h-1)+[1]*(h-1);rng.shuffle(last)
        reverse_bits=[0,1]*h*(m-1)+last+[0,1]
        cbits=[rng.randrange(2) for _ in c]
        cbits[-M:]=reverse_bits[::-1]
        cu,cv=paired(c,cbits)
        R=pref(cu[::-1]);F=pref(cu);L=pref(last)
        for o in (0,1):
            for n in range(M):
                assert not hist_delta(complement_hist(k,l,bu,cu,o,1,n),complement_hist(k,l,bv,cv,o,0,n))
            for i in range(r):
                pred=Counter()
                if i<=r-3:
                    xm1(pred,T+o+i//2,1);xm1(pred,T+1+i//2,-1)
                    for j,extra in ((i+1,0),(i,1)):
                        xm1(pred,h*m-1+extra+L[j],1)
                        xm1(pred,h*m-1+extra+j//2,-1)
                elif i==r-2:
                    xm1(pred,T+o+h-1,1);xm1(pred,R[M+r-2],-1)
                else:
                    xm1(pred,h*m+h-1,1)
                    xm1(pred,R[M+r-2],-1);xm1(pred,R[M+r-2]+1,-1)
                    xm1(pred,T+o+F[r-1],1)
                actual=hist_delta(complement_hist(k,l,bu,cu,o,1,M+i),complement_hist(k,l,bv,cv,o,0,M+i))
                assert actual==dict(pred),(r,m,t,o,i,actual,pred)
                count+=1
    return count


if __name__=='__main__':
    rng=random.Random(4343990);cases=rows=0
    for r in range(4,15,2):
        for m in range(2,8):
            for t in (2,4,6):
                k,l,_,_=kernel(r,m,t)
                if gcd(k,l)!=1: continue
                rows+=check(r,m,t,rng);cases+=1
    print(f'PASS {cases} coprime parameter triples; {rows} exact high complement coefficient comparisons; first and alternating moments checked.')
