"""Independent exact regressions for the Alon-Defant extremizer structure.
No third-party packages. The unbounded arguments are in the review manuscript.
"""
from itertools import product, combinations

def adj(x, y):
    return all(a != b for a, b in zip(x, y))

def status(V, S):
    B = tuple(x for x in S if any(adj(x, y) for y in S))
    P = set(V) - set(S)
    valid = all(any(adj(x, p) and all(y == x or not adj(y, p)
                                    for y in S) for p in P) for x in B)
    return valid, len(B)

def kind3(S):
    # Three corners of a rectangle, or a permutation triangle.
    rs = len({r for r,c in S})
    cs = len({c for r,c in S})
    return (rs == cs == 2) or (rs == cs == 3)

def kind4(S):
    # Two distinct rows, two cells in each, and four distinct columns, or transpose.
    def test(T):
        rows = {r for r,c in T}
        return len(rows) == 2 and len({c for r,c in T}) == 4 and all(
            sum(r == z for r,c in T) == 2 for z in rows)
    return test(S) or test(tuple((c,r) for r,c in S))

for m,n,expected in [(3,3,42),(3,4,18),(4,4,72)]:
    V = tuple(product(range(m),range(n)))
    alpha = max(m,n)  # all independent cells share one coordinate
    count = 0
    for S in combinations(V,alpha):
        ok,b = status(V,S)
        target = kind3(S) if alpha == 3 else kind4(S)
        assert (ok and b>0) == target, (m,n,S,ok,b,target)
        count += int(ok and b>0)
    assert count == expected,(m,n,count)
    print(f"K{m} x K{n}: all {alpha}-subsets checked; {count} nonindependent maxima")
    if (m,n)==(3,3):
        assert not any(status(V,S)[0] for S in combinations(V,4))
        print("K3 x K3: all 126 four-subsets excluded")

V = tuple(product(range(3),repeat=3))
S = [(0,0,0),(0,0,1),(0,1,0),(0,1,2),(1,0,1),(1,1,2),(1,2,1),(1,2,2)]
P = [(1,1,1),(1,1,0),(1,0,2),(1,0,0),(0,2,2),(0,2,1),(0,0,2),(0,1,1)]
assert len(set(S+P)) == 16
assert status(V,S) == (True,8)
for i,p in enumerate(P):
    assert [j for j,s in enumerate(S) if adj(p,s)] == [i]
cliques = [{(a,(b+a)%3,(c+a)%3) for a in range(3)} for b,c in product(range(3),repeat=2)]
assert set.union(*cliques)==set(V) and sum(map(len,cliques))==len(V)
assert all(all(adj(x,y) for x,y in combinations(C,2)) for C in cliques)
assert len([x for x in V if x[0]==0])==9
print("K3^3: explicit all-social 8-set, eight private neighbors, alpha=9 by clique partition; sharp gap 1")
print("PASS")
