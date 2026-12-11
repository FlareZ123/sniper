#!/usr/bin/env python3
"""Independent exact regression for the two-parameter Leamer strip.
Run: python3 strip_delta29.py [--max-b 20]
All cutoffs used below are proved in vertical-ray-delta-agent71.md.
The universal strip theorem has a direct mathematical proof; tests are not
substituted for its unbounded parameter or target quantifiers.
"""
import argparse
import heapq


def shortest_residues(weights, modulus):
    """Minimize (total positive weight, number of edges) lexicographically."""
    dist = [None] * modulus
    dist[0] = (0, 0)
    heap = [(0, 0, 0)]
    while heap:
        d, t, r = heapq.heappop(heap)
        if dist[r] != (d, t):
            continue
        for w in weights:
            nr, nd = (r + w) % modulus, (d + w, t + 1)
            if dist[nr] is None or nd < dist[nr]:
                dist[nr] = nd
                heapq.heappush(heap, (*nd, nr))
    assert all(v is not None for v in dist)
    return dist


def exact_profile(m, b):
    gen = [m, 2*m-1] + list(range(m+2, m+b+1))
    ap = [d for d, _ in shortest_residues(gen, m)]
    c = max(ap)-m+1
    assert ap[m-1] > m-1
    assert [a//m for a in ap] == [0, 3] + [min((r+b-1)//b, 2*(m-r)-1) for r in range(2, m)]
    s = m-1
    B = c+m  # >=B splits as m plus an infinite column, so no high atom there
    H = [0]*(B+s+1)
    inf = B+s+1
    for p in range(len(H)-1, 0, -1):
        if p >= c:
            H[p] = inf
        elif p >= ap[p%m] and p+s >= ap[(p+s)%m]:
            H[p] = min(inf, 1+H[p+s])
    finite = [(p,H[p]) for p in range(1,c) if 0 < H[p] < inf]
    E, V = [], {}
    for p in range(1,B):
        if not H[p]:
            continue
        D = [H[a]+H[p-a] for a in range(1,p) if H[a] and H[p-a]]
        if not D:
            E.append(p)
        if H[p] > max(D, default=1):
            assert H[p] == inf, (m,b,p,H[p])
            V[p] = max(D, default=1)+1
    expected_E = sorted([m, 2*m+2, 3*m-1, 3*m+1, 5*m-2] + list(range(m+3,m+b+1)) + ([6*m-3] if m>5*b+3 else []))
    expected_V = {p:2 for p in expected_E if p not in [m,3*m-1]}
    expected_V.update({3*m:4,4*m-1:3})
    assert finite == [(m,1),(2*m,2),(3*m-1,1)]
    assert E == expected_E, (m,b,E,expected_E)
    assert V == expected_V, (m,b,V,expected_V)
    return E,V


def exact_delta(m,E,V):
    ex = shortest_residues([p-m for p in E if p!=m],m)
    N=max(d+m*t for d,t in ex)
    X=max(N+max(V), max(d for d,t in ex)+m*(min(V.values())+1))
    B=X+m-1
    L=[None]*(B+1); L[0]=0
    for x in range(1,B+1):
        v=[L[x-p]+1 for p in E if p<=x and L[x-p] is not None]
        if v: L[x]=max(v)
    ds={1}; nonunit=[]
    for x in range(1,B+1):
        if L[x] is None: continue
        rays=[(p,h) for p,h in V.items() if p<x and L[x-p] is not None]
        if not rays: continue
        low=min(h for p,h in rays)-1
        if L[x] < low+2: continue
        high=min(max(L[x]-1-L[x-p],h-1) for p,h in rays)
        ds.update(range(low,high+1))
        if high>1:
            nonunit.append((x,low,high))
    return ds,nonunit


def main():
    p=argparse.ArgumentParser(); p.add_argument('--max-b',type=int,default=20); args=p.parse_args()
    count=0
    for b in range(5,args.max_b+1):
        for m in range(4*b+4,6*b+5):
            E,V=exact_profile(m,b)
            D,nonunit=exact_delta(m,E,V)
            assert D == ({1,3} if m<=5*b else {1,2,3}), (m,b,D)
            if m<=5*b:
                assert nonunit == [(5*m,3,3)], (m,b,nonunit)
            count+=1
    print(f'PASS {count} parameter pairs: literal Apéry and column profiles, exact start generators/rays, full Delta and unique nonunit start in hole regime')

if __name__=='__main__': main()
