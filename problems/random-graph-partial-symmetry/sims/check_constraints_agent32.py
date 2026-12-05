"""Diagnostic, not the proof. Enumerate partial injections and equality ranks."""
from itertools import combinations, permutations
from collections import Counter

def check(n):
    edges = list(combinations(range(n), 2))
    ix = {e:i for i,e in enumerate(edges)}
    total, support = 0, Counter()
    for k in range(1, n+1):
        for D in combinations(range(n), k):
            for R in permutations(range(n), k):
                moved = [(a,b) for a,b in zip(D,R) if a != b]
                t = len(moved)
                if not t:
                    continue
                total += 1
                parent = list(range(len(edges)))
                def find(x):
                    while parent[x] != x:
                        x = parent[x]
                    return x
                def union(x,y):
                    x,y = find(x),find(y)
                    if x == y:
                        return 0
                    parent[y] = x
                    return 1
                m = c = 0
                for i,j in combinations(range(k),2):
                    a = ix[tuple(sorted((D[i],D[j])))]
                    b = ix[tuple(sorted((R[i],R[j])))]
                    if a != b:
                        m += 1
                        c += union(a,b)
                assert 2*c >= m and 2*m >= t*(2*k-t-2)
                parent = list(range(n))
                u = sum(union(a,b) for a,b in moved)
                assert 2*u >= t
                exceptional = t == 1 or (t == 2 and moved[0] == moved[1][::-1])
                assert (u == 1) == exceptional
                support[t] += 1
    return total, dict(support)

if __name__ == "__main__":
    for n in range(2,7):
        print(n, check(n))
