#!/usr/bin/env python3
"""Independent A34 metered universal-word/barrier/Dyck checks; stdlib only."""
from itertools import product
from collections import defaultdict
from functools import lru_cache
from fractions import Fraction
from math import factorial, prod

def parks(word,n,t):
    active=[]
    for a in word:
        p=next((x for x in range(a,n+1) if x not in active),None)
        if p is None:return False
        active=(active+[p])[-t:]
    return True

def counts(word,n):
    return tuple(word.count(a) for a in range(n,0,-1))

def safe_walk(c,t):
    h=0
    for a in c:
        h+=1-a
        if h<0:return False
        if h==t:return True
    return True

def compositions(m,n):
    if n==0:
        if m==0:yield ()
        return
    for x in range(m+1):
        for rest in compositions(m-x,n-1):yield (x,)+rest

def minimal(c,t):
    if safe_walk(c,t):return False
    return all(safe_walk(c[:i]+(a-1,)+c[i+1:],t)
               for i,a in enumerate(c) if a)

def dyck_count(k,t):
    d={0:1}
    for _ in range(2*k):
        e=defaultdict(int)
        for h,v in d.items():
            if h<t:e[h+1]+=v
            if h>0:e[h-1]+=v
        d=e
    return d.get(0,0)

def egf_count(n,t,m):
    # A_{a,b} = 1/(a+1-b)! if b<=a+1; 0 otherwise.
    # After j bounded steps, exponent is j-b.
    d={0:Fraction(1)}
    total=Fraction(0)
    for k in range(1,n+1):
        if k>=t and m>=k-t:
            # Hit t for the first time at step k (count zero at that site).
            total+=d.get(t-1,0)*Fraction(factorial(m),factorial(m-k+t))*(n-k)**(m-k+t)
        e=defaultdict(Fraction)
        for a,v in d.items():
            for b in range(min(t-1,a+1)+1):
                e[b]+=v/Fraction(factorial(a+1-b))
        d=e
    if 0<=n-m<t:
        total+=d.get(n-m,0)*factorial(m)
    assert total.denominator==1
    return total.numerator

def main():
    checks=words_checked=0
    # Group direct ordered-word successes, without using sorted-deficit theorem.
    for n in range(1,7):
        for m in range(0,8):
            words=list(product(range(1,n+1),repeat=m))
            for t in range(1,n+2):
                empirical={}
                for w in words:
                    c=counts(w,n)
                    v=parks(w,n,t)
                    empirical[c]=empirical.get(c,True) and v
                    words_checked+=1
                for c,v in empirical.items():
                    assert v==safe_walk(c,t),(n,m,t,c,v)
                    checks+=1
                observed=sum(factorial(m)//prod(factorial(a) for a in c)
                             for c,v in empirical.items() if v)
                assert observed==egf_count(n,t,m),(n,m,t,observed)
    mins=0
    for n in range(1,9):
        for t in range(1,n+2):
            byk=defaultdict(int)
            for m in range(2,n+2):
                for c in compositions(m,n):
                    if minimal(c,t):
                        k=m-1
                        assert c[k-1]>=2 and all(x==0 for x in c[k:])
                        assert sum(c[:k])==k+1
                        byk[k]+=1
                        mins+=1
            assert all(byk[k]==dyck_count(k,t) for k in range(1,n+1)),(n,t,byk)
    print(f"PASS {checks} multiset/meter cases; {words_checked} direct ordered-word cases; {mins} minimal obstructions; exact EGF and Dyck counts")

if __name__=="__main__":main()
