#!/usr/bin/env python3
"""Exact RREF-count and pairing checks for grouped separated rank-three kernels."""
from itertools import combinations, product
from collections import Counter
from math import prod


def gauss(n,k,q):
    if not 0<=k<=n:
        return 0
    return prod(q**(n-i)-1 for i in range(k))//prod(q**(k-i)-1 for i in range(k))


def support_counts(r,j,q):
    """Count j-spaces by the set of standard basis vectors they contain.
    RREF pivot row p is the vector e_p iff all its free entries vanish.
    Nonzero assignments in each pivot row are independent.
    """
    out=Counter()
    for pp in combinations(range(r),j):
        P=set(pp)
        opts=[q**sum(c>p and c not in P for c in range(r))-1 for p in pp]
        for bits in range(1<<j):
            mask=0; cnt=1
            for i,p in enumerate(pp):
                if bits>>i&1:
                    mask|=1<<p
                else:
                    cnt*=opts[i]
            if cnt:
                out[mask]+=cnt
    assert sum(out.values())==gauss(r,j,q)
    return out


def conv(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out


def moments(r,groups,q,zeros,counts):
    k=sum(groups); g=len(groups)
    c=[q**m-1 if z else -1 for m,z in zip(groups,zeros)]
    h=[1]
    for a in c: h=conv(h,[1,a])
    H=[1,0,0]+h[1:]
    Ns=[]
    for j in range(r+1):
        total=sum(v*gauss(r-d,j-d,q) for d,v in enumerate(H) if d<=j)
        e=r*(r-j)-k
        if e>=0: total*=q**e
        else:
            assert total%q**(-e)==0
            total//=q**(-e)
        direct=0
        for mask,cnt in counts[j].items():
            included=[i for i in range(g) if mask & 1 and mask>>(r-1)&1 and mask>>(i+1)&1]
            if any(not zeros[i] for i in included):continue
            exp=r*(r-j)-k+sum(groups[i] for i in included)
            assert exp>=0
            direct+=cnt*q**exp
        assert direct==total
        Ns.append(total)
    A=[0]*(r+1)
    for j in reversed(range(r+1)):
        A[j]=Ns[j]-sum(gauss(t,j,q)*A[t] for t in range(j+1,r+1))
        assert A[j]>=0
    assert sum(A)==q**(r*r-k)
    # Independent character transform for the invertible-form count.
    total=0
    for mask in range(1<<g):
        J=[i for i in range(g) if mask>>i&1]
        rank=0 if not J else len(J)+2
        total+=(-1)**rank*prod(q**i-1 for i in range(1,r-rank+1))*prod(c[i] for i in J)
    total*=q**(r*(r-1)//2)
    assert total%q**k==0 and total//q**k==A[0]
    assert A[0]>0
    return tuple(A)


def check(r,groups,q):
    counts=[support_counts(r,j,q) for j in range(r+1)]
    hist={}
    for z in product((False,True),repeat=len(groups)):
        h=moments(r,groups,q,z,counts)
        key=tuple(sorted(Counter(m for m,zz in zip(groups,z) if zz).items()))
        if key in hist:assert hist[key]==h
        hist[key]=h
    assert len(hist)==len(set(hist.values()))==prod(v+1 for v in Counter(groups).values())
    print(f'q={q} r={r} groups={groups}: {len(hist)} distinct histograms, {sum(len(x) for x in counts)} exact RREF membership strata PASS',flush=True)


def check_exponents(r,k):
    m=r-k; starts=[]; a=0
    for j in range(m):
        starts.append(a)
        a+=r+(r-1 if k<=j<2*k else 0)
    lead=[x+i for x in starts for i in range(r)]
    lead+=[starts[k+j]+r-1+i for j in range(k) for i in range(1,r)]
    assert sorted(lead)==list(range(r*r-k))
    assert 2*starts[k-1]<r*r-k


if __name__=='__main__':
    ex=0
    for r in range(3,101):
        for k in range(1,r//3+1):check_exponents(r,k);ex+=1
    print(f'{ex} optimal exponent layouts PASS')
    for q,r,g in [(2,3,(1,)),(2,6,(1,1)),(2,6,(2,)),(3,6,(1,1)),(3,6,(2,)),(2,9,(1,2)),(3,9,(1,1,1)),(5,9,(3,)),(4,12,(2,2)),(2,12,(1,3))]:
        check(r,g,q)
