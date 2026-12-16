#!/usr/bin/env python3
"""Exact binomial-sum formula for the next-to-leading P47 coefficient."""
from collections import Counter
from math import comb, factorial
from check_top_slack143 import exact_slack_row

def states(n):
    out=[]
    def visit(prefix,lower,i):
        if i>n:
            out.append(tuple(prefix)); return
        for x in range(lower,i+1):
            visit(prefix+[x],x,i+1)
    visit([],1,1)
    return out

def admissible(h):
    return all(x<=i for i,x in enumerate(h,1)) and all(h[i-1]<=h[i] for i in range(1,len(h)))

def cutoff(n,u):
    if n==0: return 1
    if u<1: return 0
    return comb(n+u-1,u-1)-(comb(n+u-1,u-2) if u>=2 else 0)

def b_by_parent(j,M):
    n=j-2
    exact_max=cutoff(n,M)-cutoff(n,M-1)
    below_max=cutoff(n,M-1)
    return (j-M)*((j+M-2)*exact_max+below_max)

def b_factorial(j,M):
    return ((j-M)*(j*j-j+1-j*M)*factorial(j+M-3)
            // (factorial(M-1)*factorial(j-1)))

def b_by_suffix(h):
    n=len(h)
    t=max(i for i,x in enumerate(h,1) if x>=i-1)
    threshold=h[t-1]
    first=next(i for i,x in enumerate(h,1) if x==threshold)
    suffix=h[first-1:]
    repeats=len(suffix)-len(set(suffix))
    return (n-h[-1])*repeats

def extension(L,a):
    top=2*L+a+1
    return comb(top,L)-(comb(top,L-1) if L else 0)

def extension_brute(j,m,maximum):
    current=[()]
    for i in range(j+1,m+1):
        nxt=[]
        for prefix in current:
            lower=prefix[-1] if prefix else maximum
            for x in range(max(maximum,lower),i+1):
                nxt.append(prefix+(x,))
        current=nxt
    return len(current)

def direct_b(h):
    j=len(h); M=h[-1]; total=0
    for v,c in Counter(h).items():
        if c<2: continue
        remainder=list(h); remainder.remove(v); remainder.remove(v)
        for u in range(M,j):
            parent=tuple(sorted(remainder+[u]))
            if admissible(parent): total+=c-1
    return total

def direct_one_b_rows(max_n):
    counts={():0}; rows={}
    for n in range(1,max_n+1):
        row={h:counts[h[:-1]]+direct_b(h) for h in states(n)}
        counts.update(row); rows[n]=row
    return rows

def coefficient_formula(m):
    return sum(b_factorial(j,M)*extension(m-j,j-M)
               for j in range(2,m+1) for M in range(1,j))

def main():
    for j in range(2,11):
        for M in range(1,j):
            assert b_by_parent(j,M)==b_factorial(j,M)
        for h in states(j):
            assert direct_b(h)==b_by_suffix(h),(j,h)
    for j in range(1,8):
        for m in range(j,11):
            for h in states(j):
                assert extension(m-j,j-h[-1])==extension_brute(j,m,h[-1])
    expected={2:1,3:8,4:49,5:268,6:1374,7:6752,8:32197,9:150116,10:687778}
    rows=direct_one_b_rows(10)
    for m in range(2,11):
        direct=sum(rows[m].values())
        formula=coefficient_formula(m)
        assert direct==formula==expected[m],(m,direct,formula)
        print(f"m={m}: a[m,m-1]={formula}")
    full,_=exact_slack_row(10)
    assert full[9]==coefficient_formula(10)
    for m in range(2,101):
        assert coefficient_formula(m)>0
    print("PASS: statewise B count, parent aggregation, ballot extension, full-row cross-check, and coefficient formula")

if __name__=="__main__":
    main()
