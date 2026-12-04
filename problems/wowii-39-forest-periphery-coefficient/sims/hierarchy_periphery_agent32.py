#!/usr/bin/env python3
"""Exact diagnostics for the hierarchical diameter-four construction.

No numerical test substitutes for the analytic proof in the companion note.
Run with Python 3 (standard library only).
"""
from fractions import Fraction
from itertools import combinations
from math import comb, isqrt


def hierarchy(s):
    """Return (mask, multiplicity) for a Fibonacci-budget binary tree."""
    cap = [1, 1]
    while cap[-1] < s:
        cap.append(cap[-1]+cap[-2])
    budget = len(cap)-1
    nodes = []

    def make(lo, hi, extra, left):
        if hi-lo == 1:
            return
        assert left >= 2 and hi-lo <= cap[left]
        mid = lo + max(1, hi-lo-cap[left-1])
        mask = ((1 << (hi-lo))-1) << lo
        nodes.append((mask, 1+extra))
        make(lo, mid, 1, left-2)
        make(mid, hi, 0, left-1)

    make(0, s, 1, budget)
    assert sum(u.bit_count()*m for u,m in nodes) <= s*(budget+1)
    return nodes


def check_subsets(s):
    nodes = hierarchy(s)
    assert len(nodes) == s-1
    assert nodes[0] == ((1 << s)-1, 2)
    assert sum(m for _, m in nodes) <= 2*s-2
    checks = 0
    for T in range(1, 1 << s):
        k = T.bit_count()
        if k < 2:
            continue
        active = [(u, m) for u, m in nodes if (u&T).bit_count() >= 2]
        # Minimal active nodes are the leaves of the multihit tree.
        leaves = sum(not any(v != u and v&u == v for v, _ in active)
                     for u, _ in active)
        assert len(active) >= k-1
        assert sum(m for _, m in active) - leaves >= k-1
        checks += 1
    return checks


def make_graph(s, n):
    nodes = hierarchy(s)
    blocks = [u for u,m in nodes for _ in range(m)]
    P = n-s-len(blocks)
    assert P >= s
    leaves = [1 << i for i in range(s) for _ in range(P//s+(i < P%s))]
    masks = leaves+blocks
    adj = [0]*n
    for u, mask in enumerate(masks, s):
        for v in range(s):
            if mask >> v & 1:
                adj[u] |= 1 << v
                adj[v] |= 1 << u
    return adj, masks


def exact_graph(s,n):
    adj,masks=make_graph(s,n)
    D=[]
    # Independently compute BFS distances to avoid a dependence on the formula.
    for i in range(n):
        q=[i]; d=[-1]*n; d[i]=0
        for u in q:
            for v in range(n):
                if adj[u]>>v&1 and d[v]<0:
                    d[v]=d[u]+1; q.append(v)
        D.append(d)
    diam=max(map(max,D))
    per=[i for i in range(n) if max(D[i])==diam]
    assert diam==4
    assert set(per)=={s+i for i,u in enumerate(masks) if u!=(1<<s)-1}
    alpha=forest=0
    for S in range(1<<n):
        k=S.bit_count()
        if k>alpha and all(not (S>>u&1 and adj[u]&S) for u in range(n)):
            alpha=k
        if k<=forest:
            continue
        # A finite graph is a forest iff recursive degree <=1 stripping empties it.
        rem=S
        while rem:
            small=0
            for u in range(n):
                if rem>>u&1 and (adj[u]&rem).bit_count()<=1:
                    small |= 1<<u
            if not small:
                break
            rem ^= small
        if not rem:
            forest=k
    assert alpha==n-s and forest==alpha+1
    p=len(per)
    A=Fraction(sum(sum(D[b]) for b in per),p*(n-1))
    assert (n-1)*(4-A)==compressed_deficit(s,n)
    return 1


def compressed_deficit(s,n):
    nodes=hierarchy(s)
    root=(1<<s)-1
    blocks=[u for u,m in nodes if u!=root for _ in range(m)]
    P=n-s-(len(blocks)+2)
    assert P>=s
    p=n-s-2
    L=[P//s+(i<P%s) for i in range(s)]
    Q=sum(x*(x-1) for x in L)
    Q+=2*sum(sum(L[i] for i in range(s) if u>>i&1) for u in blocks)
    Q+=2*sum(bool(u&v) for u,v in combinations(blocks,2))
    E=P+sum(u.bit_count() for u in blocks)
    return Fraction(2*Q+2*E,p)+s+4


def integral_checks(limit=60):
    # Integral of P(Bin(d,x)>=2)/x^2, expanded as exact monomials.
    for d in range(2,limit+1):
        v=sum(Fraction((-1)**j*(j-1)*comb(d,j),j-1)
              for j in range(2,d+1))
        assert v==d-1
    for r in range(2,limit+1):
        # Integral r*(1-(1-x)^(r-1))/x.
        v=r*sum(Fraction((-1)**(j+1)*comb(r-1,j),j) for j in range(1,r))
        assert v==r*sum(Fraction(1,j) for j in range(1,r))
    return 2*(limit-1)


def main():
    cases=sum(check_subsets(s) for s in range(2,17))
    graphs=0
    for s in range(2,5):
        base=s+sum(m for _,m in hierarchy(s))+s
        for n in range(base,base+2):
            graphs+=exact_graph(s,n)
    print(f'{cases} nontrivial center subsets; {graphs} exhaustive induced-forest graphs; {integral_checks()} exact integral identities: PASS')
    for n in (100,1000,10000,100000,1000000):
        s=isqrt(2*n)
        d=compressed_deficit(s,n)
        print(f'n={n} s={s} normalized deficit={float(d):.9f}')


if __name__=='__main__':
    main()
