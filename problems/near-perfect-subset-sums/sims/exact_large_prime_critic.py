#!/usr/bin/env python3
"""Independent exact-four residual check after large-prime uniformization.
Standard library only. Proof: ../im-results/exact-large-prime-critic.md.
No moment recursion; enumerate centered multiplicities and indexed subsets.
"""
from itertools import combinations, product
from math import comb

def compositions(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n+1):
            for tail in compositions(n-i, k-1):
                yield (i,) + tail

def direct_prime_counts(m, p, r):
    subsets = list(combinations(range(m), r))
    N = len(subsets)
    if N % p:
        return []
    out = []
    for c in compositions(m, p):
        if m % p and sum(i*v for i,v in enumerate(c)) % p:
            continue
        xs = [i for i,v in enumerate(c) for _ in range(v)]
        target = N//p
        cnt = [0]*p
        for ids in subsets:
            x = sum(xs[j] for j in ids) % p
            cnt[x] += 1
            if cnt[x] > target:
                break
        else:
            out.append(c)
    return out

def joint_uniform(xs, fs, p, q, r=4):
    N = comb(len(xs), r)
    assert N % (p*q) == 0
    target = N//(p*q)
    cnt = [0]*(p*q)
    for ids in combinations(range(len(xs)), r):
        y = sum(xs[i] for i in ids) % p
        z = sum(fs[i] for i in ids) % q
        idx = y*q+z
        cnt[idx] += 1
        if cnt[idx] > target:
            return False
    return True

def smooth_part(m, r):
    for p in range(2, r+1):
        while m % p == 0:
            m //= p
    return m

def main():
    even = {m: [u for u in range(m%2,m+1,2)
                if u**4-(6*m-8)*u*u+3*m*(m-2)==0]
            for m in range(8,628) if comb(m,4)%2==0}
    assert {m:u for m,u in even.items() if u} == {8:[2,6],17:[3],66:[6]}
    odd = [m for m in range(8,30) if comb(m,4)%2]
    assert odd == [12,13,14,15,20,21,22,23,28,29]
    residual = sorted(set([8,17]+odd))
    # smooth_part actually returns the rough quotient, h.
    remaining = []
    for m in residual:
        h = smooth_part(m,4)
        if h>1 and (m//h<=2 or any(smooth_part(m-j,4)>1 for j in range(1,4))):
            continue
        remaining.append(m)
    assert remaining == [8,12], remaining
    print("Analytic residuals after large-prime filter:", remaining)
    cs8 = direct_prime_counts(8,7,4)
    assert cs8 == [(2,1,1,1,1,1,1),(5,0,0,1,0,1,1),(5,1,1,0,1,0,0)]
    cs12 = direct_prime_counts(12,11,4)
    assert cs12 == [(2,1,1,1,1,1,1,1,1,1,1)]
    for c in cs8:
        xs = [i for i,n in enumerate(c) for _ in range(n)]
        q = 5 if c[0]==2 else 2
        n = sum(joint_uniform(xs,(0,)+f,7,q) for f in product(range(q),repeat=7))
        assert n==0,(c,q,n)
        print("m=8, q=",q,"centered p-counts",c,"lifts:",q**7,"survivors:",n)
    p,q=11,5
    xs=[i for i,n in enumerate(cs12[0]) for _ in range(n)]
    orbits=[]
    unused=set(range(1,11))
    while unused:
        o=set(); x=min(unused)
        while x not in o:
            o.add(x); x=x*5%11
        unused-=o; orbits.append(o)
    assert orbits==[{1,3,4,5,9},{2,6,7,8,10}]
    n=0
    for a,b,c in product(range(q),repeat=3):
        fs=[0,a]+[b if x in orbits[0] else c for x in xs[2:]]
        n+=joint_uniform(xs,fs,p,q)
    assert n==0
    print("m=12, orbit-constrained lifts:",q**3,"survivors:",n)
    print("PASS: exact-four residual exclusion")

if __name__=="__main__":
    main()
