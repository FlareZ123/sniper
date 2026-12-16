#!/usr/bin/env python3
"""Exact branch replay for the A51 two-hub strategy, K_{2,n}."""
from collections import Counter
from itertools import product


def first_profile(n, bits):
    A = 0
    s = []
    for i, inward in enumerate(bits, 1):
        a = i if not A else n
        if inward:
            A += a
            s.append(0)
        else:
            s.append(a)
        assert all(x != A for x in s)
    return A, s


def second_order(n, A, s):
    zeros = [x for x in s if x == 0]
    small = sorted(x for x in s if 0 < x < n)
    big = [x for x in s if x == n]
    if A == 0 or A == n or n < A < 2*n:
        return small + big + zeros
    return zeros + small + big


def safe(n,A,B,P,s,b):
    return 1 <= b <= n and s+b != A and s+b != B and B+b != s and B+b not in P


def choose(n,A,B,P,s,U,z,p,t):
    # U is the ordered list including the current preload s.
    if A == 0:
        if B == 0:
            b = n if s<n else n-1
            assert safe(n,A,B,P,s,b)
            return b
    elif A < n:
        if not P: # the unique zero
            b = next((b for b in range(1,n-1) if b!=A), 2)
            assert safe(n,A,B,P,s,b)
            return b
        if B == 0:
            b = n if s<n else n-1
            if n==3 and A==1: b=1
            assert safe(n,A,B,P,s,b)
            return b
    elif A == n:
        if B == 0:
            b = n if s>0 else 1
            assert safe(n,A,B,P,s,b)
            return b
    elif A < 2*n:
        if s>0 and (B==0 or (B==n-1 and s==n)):
            b = n if s<n else n-1
            assert safe(n,A,B,P,s,b)
            return b
        if B==0 and s==0:
            b = 1 if len(U)==2 else 2
            assert safe(n,A,B,P,s,b)
            return b
    else: # no fixed-A constraint
        if B==0:
            if s==0:
                if p==0: labels=list(range(1,n+1))
                elif p==1:
                    reserve=n-1 if t==n else n
                    labels=[i for i in range(1,n+1) if i!=reserve]
                else: labels=list(range(1,z+1))
                b=labels[len(P)]
            else: b=n if s<n else n-1
            assert safe(n,A,B,P,s,b)
            return b
    # Greedy step, guaranteed by the free-leaf/duplicate counting lemma.
    return next(b for b in range(1,n+1) if safe(n,A,B,P,s,b))


def replay(n, A, preloads):
    order=second_order(n,A,preloads)
    z=preloads.count(0); p=n-z; t=next((x for x in preloads if x),0)
    branches=0; moves=0
    def rec(B,P,i):
        nonlocal branches,moves
        if i==n:
            branches+=1
            return
        s=order[i]
        b=choose(n,A,B,P,s,order[i:],z,p,t)
        assert safe(n,A,B,P,s,b),(n,A,order,B,P,i,b)
        moves+=1
        rec(B+b,P+[s],i+1)
        rec(B,P+[s+b],i+1)
    rec(0,[],0)
    return branches,moves


def profiles(n):
    # First inward occurs at t, then q further inward moves; only multiset matters.
    yield 0,list(range(1,n+1))
    for t in range(1,n+1):
        for q in range(n-t+1):
            yield t+q*n,[0]*(q+1)+list(range(1,t))+[n]*(n-t-q)


if __name__=='__main__':
    total=Counter()
    for n in range(3,14):
        states=set((A,tuple(sorted(s))) for A,s in profiles(n))
        if n<=10:
            direct=set((A,tuple(sorted(s))) for bits in product((False,True),repeat=n) for A,s in [first_profile(n,bits)])
            assert direct==states
        b=m=0
        for A,s in states:
            x,y=replay(n,A,list(s)); b+=x;m+=y
        total.update(profiles=len(states),branches=b,moves=m)
        print(n,len(states),b,m,flush=True)
    print(dict(total))
