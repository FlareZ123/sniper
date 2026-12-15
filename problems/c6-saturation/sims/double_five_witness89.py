"""Exact endpoint-set replay of the double-five-ear sharp witnesses."""
from itertools import combinations

def check(leaf):
    n = 13 + leaf
    E = {(a,b) for a in (0,1) for b in (2,3)}
    E.update((a,4) for a in range(4))
    for p in ([0,5,6,7,8,1], [2,9,10,11,12,3]):
        E.update(tuple(sorted((a,b))) for a,b in zip(p,p[1:]))
    if leaf:
        E.add((4,13))
    adj = [set() for _ in range(n)]
    for a,b in E:
        adj[a].add(b)
        adj[b].add(a)
    def ends(v,seen,k):
        if k == 0:
            return {v}
        out = set()
        for w in adj[v]-seen:
            out |= ends(w,seen|{w},k-1)
        return out
    for v in range(n):
        actual = ends(v,{v},5)
        expected = set(range(n))-{v}-adj[v]
        assert actual == expected, (v,actual^expected)
    c = len(E)-n+1
    D = 3*c-n
    assert (c,D) == (6,5-leaf)
    print(f"n={n} e={len(E)} c={c} D={D}: exact R5 equality")

if __name__ == "__main__":
    check(False)
    check(True)
