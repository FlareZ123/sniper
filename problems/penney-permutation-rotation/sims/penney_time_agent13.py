#!/usr/bin/env python3
"""Exact signed-cluster insertion and weighted stopping-time certificates."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import permutations
from math import factorial, comb

def standardize(seq):
    return tuple(sorted(range(len(seq)), key=seq.__getitem__))

def rotate(A):
    return A[-1:] + A[:-1]

def overlap(U,V,d):
    k=len(U)
    if standardize(U[d:]) != standardize(V[:k-d]): return 0
    sa=sorted(U[d:]); sb=sorted(V[:k-d]); al=[0]*(k-d+1); be=al.copy()
    for a in U[:d]: al[sum(v<a for v in sa)]+=1
    for b in V[k-d:]: be[sum(v<b for v in sb)]+=1
    out=1
    for a,b in zip(al,be): out*=comb(a+b,a)
    return out

def coeffs(A,maxd,reach_h):
    k=len(A);B=rotate(A);m=(1<<k)-1
    tags={standardize(A):1,standardize(B):-1}
    states={(U[1:],0,1):1 for U in (A,B)}
    cs=[0]; reach=Q(0)
    for d in range(1,maxd+1):
        n=k+d-1; nxt=defaultdict(int);c=0;reachcount=0
        for (ranks,gap,bits),count in states.items():
            prev=bits&1
            for r in range(n+1):
                adj=tuple(x+(x>=r) for x in ranks)
                window=adj+(r,);tag=tags.get(standardize(window),0)
                if tag:
                    bit=(bits>>(k-1))&1;w=prev-bit
                    c+=count*w*tag
                    if d>=reach_h and d-gap-1<reach_h:reachcount+=count
                    g=0
                else:
                    bit=prev;g=gap+1
                    if g>=k-1: continue
                state=(window[1:],g,((bits<<1)|bit)&m)
                nxt[state]+=count
        cs.append(c); states=nxt
        if d>=reach_h: reach+=Q(reachcount,factorial(k+d))
    return cs,reach

def weighted_tail(k,lam,h,reach):
    R=h+2*k-2;L=2*k-2;p=Q(2,factorial(k));q=(k-1)*p
    assert q*lam**L<1
    return factorial(k)*reach*p*lam**(R-1)*sum(lam**r for r in range(L))/(1-q*lam**L)

def robust_prefix(c,lam,tail):
    vals=[]
    for end in range(1,len(c)):
        v=Q(0)
        for i in range(end,0,-1):v=c[i]+(lam*v if v<0 else v)
        vals.append(v)
    return min(vals+[vals[-1]-tail])

def exact_cert(A,h,lam):
    k=len(A);R=h+2*k-2
    cs,reach=coeffs(A,R-1,h)
    c=[Q(v*factorial(k),factorial(k+d)) for d,v in enumerate(cs)]
    assert cs[1]==overlap(A,A,1)+overlap(rotate(A),A,1)-overlap(A,rotate(A),1)-overlap(rotate(A),rotate(A),1)
    return robust_prefix(c,lam,weighted_tail(k,lam,h,reach))

def overlap_cert(A,lam):
    k=len(A);B=rotate(A);p=Q(2,factorial(k));q=(k-1)*p;L=2*k-2
    first=overlap(A,A,1)+overlap(B,A,1)-overlap(A,B,1)-overlap(B,B,1)
    assert 1<=first<=3 and q*lam**L<1
    s=sum(Q((overlap(A,B,d)+overlap(B,B,d))*factorial(k),factorial(k+d))*lam**(d-1) for d in range(2,k))
    tail=factorial(k)*p*p*lam**(k-1)*sum(lam**r for r in range(L))/(1-q*lam**L)
    return Q(first,k+1)-s-tail

def reps(k):
    for A in permutations(range(k)):
        if A<tuple(k-1-x for x in A): yield A

def check(k):
    lam=Q(8,7) if k==4 else 1/(1-Q(4,factorial(k)))
    x=1-1/lam;p=Q(2,factorial(k))
    assert x*(1-x)**(k-1)>=p
    best=None;N=0
    thresholds={4:Q(108,1000),5:Q(39,1000),6:Q(58,1000),7:Q(83,1000)}
    for A in reps(k):
        b=overlap_cert(A,lam) if k>=6 else exact_cert(A,10 if k==4 else 1,lam)
        assert b>thresholds[k],(k,A,b)
        if best is None or b<best[0]:best=(b,A)
        N+=1
    assert N==factorial(k)//2
    print('PASS k',k,'lambda',lam,'representatives',N,'minimum',best[0],'at',tuple(x+1 for x in best[1]),flush=True)

if __name__=='__main__':
    import sys
    for k in map(int,sys.argv[1:] or ['4','5','6','7']):check(k)
