#!/usr/bin/env python3
"""Independent exact per-permutation check of the weighted slot bijection.
No external dependencies. Optional max n, default 8 (all permutations).
"""
from collections import Counter, defaultdict
from itertools import permutations
from sys import argv


def core(w):
    n = len(w)
    return sum(sum(y < a for y in w[i+2:]) + sum(y < b for y in w[:i])
               for i, (a, b) in enumerate(zip(w, w[1:])) if a > b)


def slot_weight(w):
    n = len(w)
    value = 0
    for x in range(1, n+1):
        i = w.index(x)
        k = sum(w[j] >= x and (j == 0 or w[j-1] < x) for j in range(i+1))
        l = i == 0 or w[i-1] < x
        # Number of left descent edges straddling x, excluding x itself.
        cross = sum(a > x > b for a,b in zip(w[:i],w[1:i]))
        assert cross == k-1
        value += k-1+(x-1)*(not l)
    return value


def convolve(a,b):
    c=Counter()
    for i,x in a.items():
        for j,y in b.items():
            c[i+j] += x*y
    return c


def factorial(n):
    p=Counter({0:1})
    for k in range(1,n+1): p=convolve(p,Counter({j:1 for j in range(k)}))
    return p


def history(N):
    # (h, first filled?, last filled?, first endpoint filled: 0/1/2/3)
    # 0: neither; 1: first; 2: last; 3: simultaneous.
    D={(1,False,False,0):Counter({0:1})}
    for x in range(1,N+1):
        E=defaultdict(Counter)
        for (h,L,R,o),v in D.items():
            for k in range(1,h+1):
                for l in [0,1]:
                    for r in [0,1]:
                        H=h+1-l-r
                        LL=L or (l and k==1)
                        RR=R or (r and k==h)
                        O=o or (3 if LL and RR else 1 if LL else 2 if RR else 0)
                        shift=k-1+(x-1)*(not l)
                        for d,c in v.items(): E[H,LL,RR,O][d+shift]+=c
        D=E
    return D.get((0,True,True,2),Counter())


def main(N):
    for n in range(2,N+1):
        a,b,alt=Counter(),Counter(),Counter()
        for w in permutations(range(1,n+1)):
            q=core(w)
            assert q == slot_weight(w)
            assert q+core(w[::-1]) == (n-1)*(n-2)//2
            (a if w[0]>w[-1] else b)[q]+=1
            alt[q+(n-1)*(w[0]<w[-1])]+=1
        expected=convolve(factorial(n-2),Counter({j:j+1 for j in range(n-1)}))
        assert a==history(n)==expected
        assert alt==factorial(n)
        print(n,sum(a.values())+sum(b.values()),'PASS',flush=True)

if __name__=='__main__': main(int(argv[1]) if len(argv)>1 else 8)
