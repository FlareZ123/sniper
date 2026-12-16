#!/usr/bin/env python3
"""Exact diagnostics of the repeated-endpoint theorem for B={1,...,r}."""
from bisect import bisect_left
from collections import Counter
from itertools import combinations_with_replacement, product


def run(w, available):
    free = list(available)
    mask = 0
    for i,x in enumerate(w):
        j = bisect_left(free,x)
        if j < len(free):
            v=free.pop(j)
            if v==x: mask |= 1<<i
    return mask


def rc(mask,n):
    return ((1<<n)-1)^sum(((mask>>i)&1)<<(n-1-i) for i in range(n))


def valid(w,u,r):
    return all(x<=y for x,y in zip(sorted(w),u[r-1:]))


def encode(p,cap):
    c=Counter(cap)
    out=[]
    for x in reversed(p):
        assert c[x]>0
        out.append(sum(a<=x for a in c))
        c[x]-=1
        if not c[x]: del c[x]
    return tuple(reversed(out))


def decode(v,cap):
    c=Counter(cap)
    out=[]
    for k in reversed(v):
        labels=sorted(c)
        if not (1<=k<=len(labels)): return None
        x=labels[k-1]
        out.append(x)
        c[x]-=1
        if not c[x]: del c[x]
    return tuple(reversed(out))


def main():
    cases=words_checked=codewords=strict_witnesses=0
    eq=Counter()
    for n in range(1,5):
        for r in range(1,5):
            d=n+r-1
            for u in combinations_with_replacement(range(1,6),d):
                M=u[-1]
                if M<r or M**n>20000: continue
                cases+=1
                f=Counter(); a=Counter()
                for w in product(range(1,M+1),repeat=n):
                    if not valid(w,u,r):continue
                    words_checked+=1
                    f[run(w,u)]+=1
                    a[rc(run(w,range(r+1,M+1)),n)]+=1
                s=len(set(u))
                predicted=s==d or (r==1 and u==(1,)*d) or (r<=2 and u==(1,)*(d-1)+(2,))
                assert (a==f)==predicted,(n,r,u,f,a)
                assert (a[(1<<n)-1]==f[(1<<n)-1])==predicted,(n,r,u,f,a)
                assert a[(1<<n)-1]>=f[(1<<n)-1]
                if predicted: eq[r,s==d]+=1
    for n in range(1,5):
        for r in range(1,5):
            d=n+r-1
            for cut in product((False,True),repeat=d-1):
                u=[1]
                for b in cut:u.append(u[-1]+int(b))
                s=u[-1]
                if s**n>10000: continue
                mult=Counter(u)
                seen=set()
                for p in product(range(1,s+1),repeat=n):
                    if not all(c<=mult[x] for x,c in Counter(p).items()):continue
                    w=encode(p,u)
                    assert w not in seen and decode(w,u)==p
                    assert all(1<=x<=r+i-1 and x<=y for i,(x,y) in enumerate(zip(w,p),1))
                    assert valid(w,u,r)
                    seen.add(w);codewords+=1
                if r<=s<d and s>=2 and not (s==2 and mult[2]==1):
                    j=next(j for j in range(1,s) if mult[j]<=d-s)
                    c=mult[j]
                    w=(1,)*(n-c-1)+(s,)+(j,)*c
                    assert len(w)==n
                    assert all(1<=x<=r+i-1 for i,x in enumerate(w,1))
                    assert valid(w,u,r) and decode(w,u) is None
                    strict_witnesses+=1
    print(f'PASS cases={cases}, words={words_checked}, codewords={codewords}, strict witnesses={strict_witnesses}, equality classes={dict(eq)}')

if __name__=='__main__':main()
