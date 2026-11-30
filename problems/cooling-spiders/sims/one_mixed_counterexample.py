"""Exact multiplicity DP for the one-mixed-arm counterexample (Python 3)."""
from collections import Counter, defaultdict

def pareto(points):
    # Coordinates are deliberately not symmetrized in this checker.
    ans = []
    best_y = -1
    for x, y in sorted(points, reverse=True):
        if y > best_y:
            ans.append((x, y))
            best_y = y
    return ans

def optimum(legs, c, max_mixed=None):
    """c=1 half-integer pivot, c=0 head event; returns ordinary event count."""
    counts = sorted(Counter(legs).items())
    lengths, multiplicities = zip(*counts)
    empty = (0,) * len(counts)
    layers = {empty: {0: {(0, 0)}}}
    for _ in legs:
        nxt = defaultdict(lambda: defaultdict(set))
        for used, by_budget in layers.items():
            for k, pts in by_budget.items():
                for x, y in pareto(pts):
                    for i, L in enumerate(lengths):
                        if used[i] == multiplicities[i]:
                            continue
                        v = list(used); v[i] += 1; v = tuple(v)
                        p = nxt[v][k]
                        A = max(x, (L+x+c)//2)
                        B = max(y, (L+y+c)//2)
                        p.add((A, y)); p.add((x, B))
                        if max_mixed is None or k < max_mixed:
                            q = nxt[v][k+1 if max_mixed is not None else 0]
                            # Enumerate every mixed endpoint, not just maximal ones.
                            for X in range(x+1, A+1):
                                for Y in range(y+1, B+1):
                                    if 2*X+2*Y+min(X,Y)-x-y-2*c <= L:
                                        q.add((X,Y))
        layers = nxt
    return 1-c+max(x+y for pts in layers[tuple(multiplicities)].values() for x,y in pts)

def check_witness():
    x=y=0
    steps=[(3,1,1),(8,1,5),(4,3,5),(35,9,9)]
    steps += [(40,v,9) for v in (25,33,37,39)]
    steps += [(40,39,v) for v in (25,33,37,39)]
    for L,X,Y in steps:
        assert X>=x and Y>=y
        cost=(2*X+2*Y+min(X,Y)-x-y-2 if X>x and Y>y else
              2*X-x-1 if X>x else 2*Y-y-1 if Y>y else 0)
        assert cost<=L, (L,x,y,X,Y,cost)
        x,y=X,Y
    assert (x,y)==(39,39)
    assert Counter(L for L,X,Y in steps)==Counter([3,4,8,35]+[40]*8)
    return steps

if __name__=='__main__':
    L=[3,4,8,35]+[40]*8
    print('witness',check_witness(),flush=True)
    for c, expected in ((1,(77,77,78)),(0,(76,77,77))):
        actual=tuple(optimum(L,c,k) for k in (0,1,None))
        print('mode',c,'pure,one-mixed,unrestricted',actual,flush=True)
        assert actual==expected
    print('PASS',flush=True)
