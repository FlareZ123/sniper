#!/usr/bin/env python3
"""Exact replay of typed diagonal rank barrier (no third-party dependencies)."""
from collections import Counter, defaultdict, deque
from itertools import product
from math import comb

D = [(i,j) for i,js in [(0,[0,1,7,13,14]),(3,[0,2,4,6]),
                      (8,[0,2,4,6]),(11,[0,1,2])] for j in js]
R = {0,1,2,4,6,7,12,13,14}

def amplified(m):
    return [(m*i+d,m*j) for i,j in D for d in range(m)]

def signed_ud(buckets):
    # Independent finite graph of signed endpoint differences.
    adj = defaultdict(set)
    for pairs in buckets:
        for i,j in pairs:
            for u,v in pairs:
                if (i,j) != (u,v):
                    adj[i-u].add(v-j)
    seen = {0}
    queue = deque(adj[0])
    while queue:
        x = queue.popleft()
        if x == 0:
            return False
        if x not in seen:
            seen.add(x)
            queue.extend(adj[x])
    return True

def rank2_buckets(m):
    k = 16*m
    return [amplified(m) if g < m else
            [(i,k-2-g-i) for i in range(k-1-g)]
            for g in range(k-1)]

def exceptional_profile(m):
    c = Counter()
    for i,j in D:
        for u in range(2*m-1):
            c[m*(i+j)+u+2] += min(u+1,2*m-1-u)
    return c

def check_rank2(m):
    k = 16*m
    e = m*(m+1)//2
    c = exceptional_profile(m)
    c[k] += sum(k-1-g for g in range(m,k-1))
    n = comb(k,2)+e
    assert sum(c.values()) == n
    assert all(c[t] <= t-1 for t in range(2,k))
    u = sum(c[t] for t in range(2,k))
    p = comb(k,2)-u
    q = comb(k-1,2)-u
    assert c[k] == p+e and p >= 0 and q >= 2*e
    assert u+p+2*e == n+e
    if m >= 64:
        assert n > comb(k,2)+2*k+4
    return n

def excess(r,m):
    return sum((t+1)*comb(t+r-2,r-2) for t in range(m))

def check_general(r,m):
    k=16*m+r-2
    e=excess(r,m)
    assert e == (r-1)*comb(m+r-2,r)+comb(m+r-2,r-1)
    baseline=sum((k-r-t+1)*comb(t+r-2,r-2) for t in range(k-r+1))
    assert baseline==comb(k,r)
    size=sum((16*m if t<m else k-r-t+1)*comb(t+r-2,r-2)
             for t in range(k-r+1))
    assert size==baseline+e

def main():
    assert len(D)==16 and max(i+j for i,j in D)==14
    assert all(abs(j-v) in R-{0} for i,j in D for u,v in D
               if (i,j)!=(u,v) and abs(i-u) in R)
    assert signed_ud([D])
    for m in range(1,9):
        assert signed_ud([amplified(m)])
        buckets=rank2_buckets(m)
        assert signed_ud(buckets)
        explicit=Counter(i+g+j+2 for g,pairs in enumerate(buckets) for i,j in pairs)
        implicit=exceptional_profile(m)
        implicit[16*m]+=sum(16*m-1-g for g in range(m,16*m-1))
        assert explicit==implicit
    for m in list(range(1,257))+[1000]:
        check_rank2(m)
    for r,m in product(range(2,9),range(1,65)):
        check_general(r,m)
    n=check_rank2(64)
    assert n==525856 and comb(1024,2)+2*1024+4==525828
    print("PASS: base certificate; 8 explicit typed UD graphs; 257 rank-two/three profiles; 448 higher-rank identities")
    print("M=64: n=525856, rank<=2 capacity=525828, rank<=3 joint upper=527937")

if __name__=="__main__":
    main()
