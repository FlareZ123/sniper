#!/usr/bin/env python3
"""Independent integer diagnostics for the CRT simplex gap theorem."""
from fractions import Fraction
from itertools import combinations, product
from math import comb, gcd, prod, factorial


def data(a, w):
    n = prod(a)
    t = tuple((n//ai) * pow((n//ai)*wi, -1, ai) for ai,wi in zip(a,w))
    s = sum((Fraction(wi,ai) for ai,wi in zip(a,w)), Fraction(0))
    assert s != 1 and len(set(t+(0,))) == len(a)+1
    return n,t,s


def shift(a,w,i,r):
    numer = tuple(int(i==j)-r*wj for j,wj in enumerate(w))
    assert all(x%aj==0 for x,aj in zip(numer,a))
    v = tuple(x//aj for x,aj in zip(numer,a))
    return (-r-sum(v),)+v+(r,)


def anchor(a,w,rs):
    rows=[(0,)*(len(a)+2)]+[shift(a,w,i,r) for i,r in enumerate(rs)]
    return tuple(max(-v[j] for v in rows) for j in range(len(a)+2))


def anchors(a,w):
    n,t,s=data(a,w)
    ordered=sorted((r,i) for i,r in enumerate(t))
    result=[]
    for cut in range(len(a)+1):
        low={i for _,i in ordered[:cut]}
        rs=tuple(r if i in low else r-n for i,r in enumerate(t))
        b=anchor(a,w,rs)
        extrema=rs+(0,)
        p=max(range(len(extrema)),key=extrema.__getitem__)
        q=min(range(len(extrema)),key=extrema.__getitem__)
        eps=[Fraction(1,ai) for ai in a]+[Fraction(0)]
        span=extrema[p]-extrema[q]
        expected=span if s<1 else s*span+eps[q]-eps[p]
        assert expected==sum(b)
        result.append(b)
    return result


def count_by_gaps(a,w,k):
    n,t,s=data(a,w)
    aa=anchors(a,w)
    kernel=tuple([-n+sum(n*wj//aj for aj,wj in zip(a,w))]+[-n*wj//aj for aj,wj in zip(a,w)]+[n])
    kp=tuple(max(x,0) for x in kernel)
    def orth(b):
        left=k-sum(b)
        return comb(left+len(b)-1,len(b)-1) if left>=0 else 0
    total=0
    for j in range(1,len(aa)+1):
        for subset in combinations(aa,j):
            v=tuple(map(max,zip(*subset)))
            total+=(-1)**(j+1)*(orth(v)-orth(tuple(max(x,y) for x,y in zip(v,kp))))
    return total


def layer_counts(a,w,limit,check_global=False):
    m=len(a); d=max(max(a),sum(w))
    gens=[(0,)*m]+[tuple(ai if j==i else 0 for j in range(m)) for i,ai in enumerate(a)]+[w]
    layer={(0,)*m}
    global_onsets=[]
    for k in range(1,limit+1):
        layer={tuple(x+y for x,y in zip(p,g)) for p in layer for g in gens}
        socles=0; prime_hits=0
        for p in layer:
            if sum(p)>=d*k: continue  # x_n exponent of augmentation must be positive
            hits=tuple(i for i in range(m) if tuple(v+int(i==j) for j,v in enumerate(p)) in layer)
            if len(hits)==m:
                socles+=1; prime_hits+=1
            elif check_global:
                # Outside-only multiplier exists iff a product has smaller x_n
                # exponent while staying below p on each hit coordinate.
                if not any(sum(q)>sum(p) and all(q[i]<=p[i] for i in hits) for q in layer):
                    prime_hits+=1
        assert socles==count_by_gaps(a,w,k),(a,w,k,socles,count_by_gaps(a,w,k))
        if check_global: global_onsets.append(prime_hits)
    return global_onsets


def original(m,q):
    L=2*m+1; M=2*L*factorial(m)*q
    a=tuple(i*M+1 for i in range(1,m+1)); N=prod(a)
    t=tuple((N//ai)*(i*(ai-1)//L) for i,ai in enumerate(a,1))
    w=tuple(pow(ti,-1,ai) for ti,ai in zip(t,a))
    assert data(a,w)[1]==t
    return a,w


def main():
    gap_cases=lift_tests=power_tests=global_cases=original_cases=0
    for m in (1,2,3):
        for a in combinations(range(2,10 if m==1 else 7),m):
            if any(gcd(i,j)!=1 for i,j in combinations(a,2)): continue
            for w in product(*(tuple(x for x in range(1,ai) if gcd(x,ai)==1) for ai in a)):
                n,t,s=data(a,w); aa=anchors(a,w); K=min(map(sum,aa))
                gap_cases+=1
                # Enumerate signed lifts independently and verify orthant domination.
                for h in product(range(-2,3),repeat=m):
                    b=anchor(a,w,tuple(r+n*z for r,z in zip(t,h)))
                    assert sum(b)>=K
                    assert any(all(x<=y for x,y in zip(v,b)) for v in aa)
                    lift_tests+=1
                # Independent layer DP; include powers around K when affordable.
                limit=min(K+2, 20 if m<=2 else 9)
                check_global=(m<=2 and all(t[i]<t[i+1] for i in range(m-1)) and 2*t[-1]<n)
                hits=layer_counts(a,w,limit,check_global)
                power_tests+=limit
                if check_global:
                    assert all((h>0)==(k>=K) for k,h in enumerate(hits,1)),(a,w,K,hits)
                    if K<=limit: assert hits[K-1]==1
                    global_cases+=1
    for m in range(1,9):
        for q in range(1,11):
            a,w=original(m,q); n,t,s=data(a,w); aa=anchors(a,w)
            K=t[-1] if s<1 else s*t[-1]-Fraction(1,a[-1])
            assert min(map(sum,aa))==K and sum(aa[-1])==K
            assert sum(sum(x)==K for x in aa)==1
            assert count_by_gaps(a,w,int(K))==1
            assert count_by_gaps(a,w,int(K)-1)==0
            # Compare the exact two-root lower bound with all other tested lifts.
            for h in range(-3,4):
                r=t[-1]+n*h; v=shift(a,w,m-1,r)
                assert sum(max(-x,0) for x in v)>=K
            original_cases+=1
    print(f'PASS {gap_cases} gap parameter sets; {lift_tests} signed lifts; {power_tests} literal degree layers; {global_cases} literal global cases; {original_cases} A99 families.')

if __name__=='__main__': main()
