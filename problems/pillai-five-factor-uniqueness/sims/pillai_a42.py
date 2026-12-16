#!/usr/bin/env python3
from math import gcd,isqrt,prod
from collections import Counter
from functools import lru_cache

@lru_cache(maxsize=None)
def prime(p):
    if p<2: return False
    if p%2==0: return p==2
    return all(p%d for d in range(3,isqrt(p)+1,2))

def check(k):
    counts=Counter(); hits=[]; maxwidth=0; rangesum=0
    def rec(c, ps,A,B,r):
        nonlocal maxwidth,rangesum
        counts['prefix',r]+=1
        m=ps[-1]+1 if ps else 2
        U=(B*2**r-c*A)
        if U<=0 or B*(2*m-1)**r >= c*A*m**r: return
        if ps and ps[0]>2 and c%8!=2: return
        if r==2:
            D=U; K=4*B*B-D*(B+1)
            if K<=0: return
            lo=max(m,(2*B)//D+1); hi=(2*B+isqrt(K-1))//D
            if hi<lo:return
            counts['terminal_intervals']+=1
            maxwidth=max(maxwidth,hi-lo+1); rangesum+=hi-lo+1
            for x in range(lo,hi+1):
                # No factorization or divisor enumeration: solve for y directly.
                num=2*B*x-B-1; den=D*x-2*B
                if den<=0 or num%den:continue
                y=num//den
                if y<=x: raise RuntimeError(('invalid bound',ps,x,y))
                counts['integer_pairs']+=1
                if not prime(x) or not prime(y):continue
                pp=ps+(x,y); n=prod(pp)
                if prod(2*p-1 for p in pp)+1!=c*n:raise RuntimeError('invalid hit')
                hits.append((n,pp,c))
            return
        # No Bernoulli cap: exact binary search of monotone ratio.
        def permitted(q):return B*(2*q-1)**r<c*A*q**r
        low=m; high=2*m
        while permitted(high): high*=2
        while high-low>1:
            q=(low+high)//2
            if permitted(q):low=q
            else:high=q
        for q in range(m,low+1):
            if gcd(B,q)!=1 or gcd(A,2*q-1)!=1: continue
            if prime(q):rec(c,ps+(q,),A*q,B*(2*q-1),r-1)
    for c in range(4,2**k,2):rec(c,(),1,1,k)
    print(k,dict(counts),'max interval',maxwidth,'total x',rangesum,'hits',hits,flush=True)
    return hits

if __name__=='__main__':
    hits=sum((check(k) for k in range(2,6)),[])
    if hits!=[(23492890653051,(3,37,43,42307,116341),26)]:raise RuntimeError(hits)
    print('PASS: independent fixed-quotient direct-last-prime census',flush=True)
