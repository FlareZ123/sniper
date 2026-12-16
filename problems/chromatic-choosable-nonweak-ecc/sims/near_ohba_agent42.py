#!/usr/bin/env python3
"""Independent exact checks for the near-Ohba and matched-clique constructions."""
from collections import Counter
from fractions import Fraction
from itertools import product, permutations
from math import comb, factorial, prod


def count_coloring(k, h, missing):
    """Direct enumeration of S choices and clique permutations, without formulas."""
    d=h//2
    T=tuple(range(k-h)); A=tuple(range(k-h,k)); B=tuple(range(k,k+h))
    C=T+A; D=T+B
    S=[T+A[i*d:(i+1)*d]+B[j*d:(j+1)*d] for i,j in product(range(2),repeat=2)]
    n=0
    for s in product(*S):
        c_choices=[c for c in permutations(C,k-1)
                   if all(x not in c for x in s[1:])
                   and (s[0] not in c[1:] if missing else s[0] not in c)]
        d_choices=[a for a in permutations(D,k-1) if not set(a).intersection(s)]
        n+=len(c_choices)*len(d_choices)
    return n


def count_formula(k,h,missing):
    d=h//2
    N=Fraction(k-h)
    if missing:
        N+=Fraction(d*(k-h)+2*d**3,k-1)
    return N*factorial(k-1)**2


def partitions(k):
    m,a=divmod(k,3)
    ds=[m+int(i<a) for i in range(3)]
    rs=[(k+d-1)//d for d in ds]
    es=[r*d-k for r,d in zip(rs,ds)]
    assert sum(es)<=k and max(rs)<=4 and sum(rs)<=11
    return ds,rs,es


def group_counts(d,r,f):
    """Exact count using precisely j distinct outside colors, f forced positions."""
    return [comb(d,j)*sum((-1)**(j-i)*comb(j,i)*i**f*(i+1)**(r-f)
                          for i in range(j+1))
            for j in range(min(d,r)+1)]


def conv(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c


def outside_counts(k):
    ds,rs,es=partitions(k)
    # Double-omission intervals are disjoint by shifting each group's
    # consecutive cyclic d-blocks by the previous total excess.
    types=[(k-sum(es),(1,1,1))]
    for i,e in enumerate(es):
        types.append((e,tuple(1+int(j==i) for j in range(3))))
    total=[0]*(sum(rs)+1)
    for mult,fs in types:
        if mult==0: continue
        c=[1]
        for d,r,f in zip(ds,rs,fs): c=conv(c,group_counts(d,r,f))
        for j,x in enumerate(c): total[j]+=mult*x
    return total,sum(rs)


def falling(n,t):
    if t<0 or t>n: return 0
    x=1
    for i in range(t): x*=n-i
    return x


def matched_upper(k):
    counts,r=outside_counts(k)
    # Matching restriction is automatic for disjoint lists on C and R.
    # Ordinary count on each R clique is at least 1/3 of the injection count.
    return 9*sum(Fraction(c,k)*Fraction(falling(r,s-1),falling(k-1,s-1))**2
                 for s,c in enumerate(counts) if c and s>=1)


def brute_group(d,r,f):
    out=Counter()
    for a in product(*([range(1,d+1)]*f+[range(d+1)]*(r-f))):
        out[len(set(a)-{0})]+=1
    return [out[i] for i in range(min(d,r)+1)]


if __name__=='__main__':
    cases=0
    for k in range(3,7):
        for h in range(2,k+1,2):
            for missing in (False,True):
                assert count_coloring(k,h,missing)==count_formula(k,h,missing),(k,h,missing)
                cases+=1
    print('direct clique permutation counts:',cases)
    gc=0
    for d in range(1,8):
        for r in range(1,5):
            for f in range(1,r+1):
                assert group_counts(d,r,f)==brute_group(d,r,f)
                gc+=1
    print('outside-color distribution brute comparisons:',gc)
    for k in range(12,101):
        ds,rs,es=partitions(k)
        off=0; fs=[]
        for d,r,e in zip(ds,rs,es):
            coverage=[0]*k
            for j in range(r):
                for i in range(d): coverage[(off+j*d+i)%k]+=1
            assert all(x in (1,2) for x in coverage)
            fs.append(coverage);off+=e
        assert all(sum(x)<=4 for x in zip(*fs))
        counts,_=outside_counts(k)
        assert sum(counts)==sum(prod(d**fs[i][x]*(d+1)**(rs[i]-fs[i][x])
                                     for i,d in enumerate(ds)) for x in range(k))
    print('coverage and total-coloring checks: 89')
    for k in [100,1000,10000,100000,100001,100002,1000000,1000001,1000002,2000000]:
        v=matched_upper(k)
        print('k=',k,'matched ratio rigorous upper=',float(v),'strict=',v<1)
    for k in range(2000000,2000003): assert matched_upper(k)<1
    k=2000000
    bound=Fraction(1769472,k)+Fraction(9*16**4*12**6,24*k*k)/(1-Fraction(2304,5*k))
    assert bound<Fraction(91,100)
    print('PASS')
