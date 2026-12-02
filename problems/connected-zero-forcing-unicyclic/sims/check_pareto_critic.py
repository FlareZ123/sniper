#!/usr/bin/env python3
"""Independent exact regressions for the Critic lollipop order/defect theorems."""
import argparse
from collections import Counter

def phi(r):
    return r*(r-1)//2-1 if r >= 3 else 0

def coefficients(c, L):
    n = c+L
    f = [0]*(n-1)
    for t in range(L+1):
        f[t] += 1
        for m in range(1,c-1):
            f[t+m] += c-m
    for m in range(1,c-1):
        f[L+m] += m
    return f

def check_pairs(limit=100):
    total = 0
    for n in range(4,limit+1):
        v = {c:coefficients(c,n-c) for c in range(3,n)}
        dominated = set()
        for c in v:
            for d in range(c+1,n):
                actual = all(a<=b for a,b in zip(v[c],v[d]))
                assert actual == (d-c+phi(2*c-n-1)-phi(c+d-n-1)>=0), (n,c,d)
                if actual:
                    dominated.add(c)
                total += 1
        assert set(v)-dominated == set(range(min(n-1,n//2+2),n))
    print("PASS pair comparisons",total)

def check_lc(limit=150):
    total = 0
    for c in range(3,limit+1):
        for L in range(1,limit+1):
            n=c+L
            f=coefficients(c,L)
            actual=[j for j in range(1,n-2) if f[j]**2 < f[j-1]*f[j+1]]
            expected=[j for j in range(max(L+2,c-1),n-2)
                      if (n-j)*(n-j-1)//2<c-1]
            assert actual == expected, (c,L,actual,expected)
            total += 1
    print("PASS lollipop failure sets",total)

def direct_polynomial(g):
    n=len(g); V=(1<<n)-1
    masks=[sum(1<<u for u in g.neighbors(v)) for v in range(n)]
    def connected(B):
        seen=B&-B
        while True:
            old=seen
            for i in range(n):
                if seen>>i&1:
                    seen |= masks[i]&B
            if old==seen:
                return seen==B
    def forces(B):
        while True:
            W=V^B; add=0
            for i in range(n):
                if B>>i&1:
                    p=masks[i]&W
                    if p and p&(p-1)==0:
                        add |= p
            if not add:
                return B==V
            B |= add
    f=[0]*(n+1)
    for B in range(1,V+1):
        if connected(B) and forces(B):
            f[n-B.bit_count()]+=1
    return f

def check_atlas():
    import networkx as nx
    counts=Counter(); bad=Counter()
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<3 or len(g.edges)!=n or not nx.is_connected(g):
            continue
        counts[n]+=1
        f=direct_polynomial(g)
        if any(f[j]**2<f[j-1]*f[j+1] for j in range(1,n)):
            bad[n]+=1
    assert dict(counts)=={3:1,4:2,5:5,6:13,7:33}
    assert dict(bad)=={7:1}
    print("PASS atlas counts",dict(counts),"LC failures",dict(bad))

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--atlas",action="store_true",help="also use the NetworkX graph atlas")
    args=p.parse_args()
    check_pairs()
    check_lc()
    if args.atlas:
        check_atlas()
