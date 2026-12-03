"""Exact local certificate for mixed-level antichains, max K=6.
Python 3.10+ standard library only. Two analytic exceptions are skipped
after exact degree-pattern recognition, not an isomorphism oracle.
"""
from fractions import Fraction as R
from itertools import combinations, permutations

DATA = [
    ("03 12 13 23", "32/89 29/57 29/57 38/61"),
    ("01 02 03 12 23", "49/89 40/89 49/89 40/89"),
    ("04 14 24 34", "52/97 52/97 52/97 52/97 60/97"),
    ("04 13 23 34", "41/99 40/89 40/89 49/89 41/70"),
    ("04 14 23 24 34", "29/70 29/70 1/2 1/2 58/99"),
    ("01 02 04 12 23", "49/89 40/89 49/89 40/89 40/89"),
    ("01 12 13 14 23 24", "38/83 45/83 45/83 38/83 38/83"),
    ("03 04 13 14 23 24 34", "45/97 45/97 45/97 15/28 15/28"),
    ("01 12 14 15 23", "13/28 52/97 58/99 29/70 13/28 13/28"),
    ("01 02 03 34 35", "49/89 40/89 40/89 49/89 40/89 40/89"),
    ("05 15 25 34 35 45", "31/71 31/71 31/71 1/2 1/2 31/55"),
    ("03 04 14 24 34 35", "38/83 38/83 38/83 45/83 45/83 38/83"),
    ("04 13 14 23 24 34 45", "45/97 13/28 13/28 52/97 52/97 45/97"),
    ("01 12 14 15 23 24 25", "13/28 52/97 52/97 13/28 45/97 45/97"),
    ("01 02 12 13 14 23 24 25", "15/32 17/32 17/32 15/32 15/32 15/32"),
    ("01 04 05 14 15 24 25 34 35 45", "23/66 23/66 31/77 31/77 9/20 9/20"),
]

def main():
    lookup = {}
    for edges, tangent in DATA:
        t = tuple(map(R, tangent.split()))
        n = len(t)
        edges = [tuple(map(int, e)) for e in edges.split()]
        idx = {e:i for i,e in enumerate(combinations(range(n),2))}
        for p in permutations(range(n)):
            g = sum(1 << idx[tuple(sorted((p[u],p[v])))] for u,v in edges)
            lookup[n,g] = tuple(t[p.index(j)] for j in range(n))

    totals = [0,0,0]
    for n in range(3,7):
        counts = [0,0,0]
        pairs = list(combinations(range(n),2))
        bits = [(1<<u)|(1<<v) for u,v in pairs]
        internal = [sum(1<<i for i,b in enumerate(bits) if s&b==b)
                    for s in range(1<<n)]
        for g in range(1<<len(pairs)):
            m = g.bit_count()
            if m < 2:
                continue
            d = [0]*n
            for i,(u,v) in enumerate(pairs):
                if g>>i&1:
                    d[u]+=1; d[v]+=1
            if min(d)==0:
                continue
            counts[0]+=1
            if n==6 and sorted(d) in ([1,1,1,1,1,5],[2,2,2,2,5,5]):
                counts[1]+=1
                continue
            w = [sum(d[v] for v in range(n) if s>>v&1) for s in range(1<<n)]
            h = [(g&internal[s]).bit_count() if s.bit_count()>=3 else 0
                 for s in range(1<<n)]
            M = max(a for a,b in zip(w,h) if b==0)
            if 8*m*m >= 9*M*(m-1):
                for a,b in zip(w,h):
                    assert 2*(8*m*m*M-4*m*m*a)+36*b*M*M >= 9*(m-1)*M*M
            else:
                counts[2]+=1
                t = lookup[n,g]
                base = R(4,9)*sum(d[v]/t[v] for v in range(n))
                coef = [R(2,9)*d[v]/t[v]**2 for v in range(n)]
                for s,b in enumerate(h):
                    assert base-sum(coef[v] for v in range(n) if s>>v&1)+4*b >= m-1
        print(n,*counts)
        totals = [a+b for a,b in zip(totals,counts)]
    print("total",*totals)
    assert totals[0]==28262 and totals[1]==21
    print("PASS")

if __name__=="__main__":
    main()
