#!/usr/bin/env python3
"""Exact local root histograms and first-hit branch census for the branch-moment theorem."""
from collections import Counter
from math import isqrt

def scan_counts(p):
    branches = Counter()
    total = 0
    for r in range(p):
        j = (r*r-r-1) % p
        i = 0
        while j > i:
            i += 1
            j = (j-r) % p
        branches[i,j] += 1
        total += i
    return branches,total

def predicted_hist(q,b,delta):
    p=q**b
    hist=Counter()
    if q==2 and delta==1:
        hist[2]=p//2
    else:
        hist[q**(b//2)]+=1
        for s in range((b-1)//2+1):
            m=b-2*s
            if q!=2:
                roots,num=2,(q-1)*q**(m-1)//2
            elif m==1:
                roots,num=1,1
            elif m==2:
                roots,num=2,1
            else:
                roots,num=4,2**(m-3)
            hist[roots*q**s]+=num
    hist[0]=p-sum(hist.values())
    return +hist

def actual_hist(q,b,delta):
    p=q**b
    counts=[0]*p
    for u in range(p):
        counts[(u*u+delta*u)%p]+=1
    return Counter(counts)

def main():
    tests=0
    for q in range(2,257):
        if any(q%d==0 for d in range(2,isqrt(q)+1)):
            continue
        b=1
        while q**b<=4096:
            for delta in (0,1):
                assert actual_hist(q,b,delta)==predicted_hist(q,b,delta),(q,b,delta)
                tests+=1
            b+=1
    print("exact local root histograms:",tests)
    print("p branches max_fiber mean/sqrt(p)")
    for p in (256,4096,65536,729,19683,15625,7776,30030):
        branches,total=scan_counts(p)
        print(p,len(branches),max(branches.values()),f"{total/p**1.5:.6f}")

if __name__=="__main__":
    main()
