"""Independent exact regression for the five-class path-cover formula.

Classes A,C,U,V,T; edges AC, AV, CU, AT, CT.  The path-cover DP
uses arbitrary vertex orders and cuts consecutive nonedges.  Forest
and OCT profiles use independent support/multiplicity tests, not the
closed formulas. No theorem relies on the finite range.
"""
from functools import lru_cache
from itertools import product

N = ((1, 3, 4), (0, 2, 4), (1,), (0,), (0, 1))

@lru_cache(None)
def best(cs, prev):
    if not any(cs):
        return 0
    ans = 0
    for i, count in enumerate(cs):
        if count:
            ds = list(cs)
            ds[i] -= 1
            ans = max(ans, int(prev < 5 and i in N[prev]) + best(tuple(ds), i))
    return ans

@lru_cache(None)
def bipartite(mask):
    color = {}
    for i in range(5):
        if (mask >> i) & 1 and i not in color:
            color[i] = 0
            todo = [i]
            while todo:
                x = todo.pop()
                for y in N[x]:
                    if (mask >> y) & 1:
                        if y in color:
                            if color[x] == color[y]:
                                return False
                        else:
                            color[y] = 1 - color[x]
                            todo.append(y)
    return True

@lru_cache(None)
def forest_profile(p):
    # p records absence, one vertex, or at least two twins.
    for i in range(5):
        if p[i] == 2 and sum(p[j] for j in N[i]) >= 2:
            return False
    verts = [i for i in range(5) if p[i]]
    seen = set()
    components = 0
    for i in verts:
        if i not in seen:
            components += 1
            todo = [i]
            seen.add(i)
            while todo:
                x = todo.pop()
                for y in N[x]:
                    if p[y] and y not in seen:
                        seen.add(y)
                        todo.append(y)
    edges = sum(p[i] > 0 and p[j] > 0 for i in range(5) for j in N[i] if i < j)
    return edges == len(verts) - components

@lru_cache(None)
def tau(cs):
    f = 0
    for p in product(*(range(min(2, n) + 1) for n in cs)):
        if forest_profile(p):
            f = max(f, sum(n if q == 2 else q for n, q in zip(cs, p)))
    return sum(cs) - f

@lru_cache(None)
def min_octs(cs):
    support = sum(1 << i for i in range(5) if cs[i])
    opt = sum(cs) + 1
    opts = []
    for delete in range(32):
        if delete & ~support or not bipartite(support ^ delete):
            continue
        cost = sum(cs[i] for i in range(5) if (delete >> i) & 1)
        if cost < opt:
            opt = cost
            opts = []
        if cost == opt:
            opts.append(delete)
    return opt, opts


def run():
    count = allfail = somefail = 0
    least_all = least_some = 999
    for a,c,u,v,k in product(range(1,8),range(1,8),range(8),range(8),range(1,8)):
        if a > c:
            continue
        cs = a,c,u,v,k
        n = sum(cs)
        x,y = a-v,c-u
        M = max(0,x-1,y-1)
        p = max(1,1-x,1-y,k-x-y,x-y-k,y-x-k)
        ell = best(cs, 5)
        assert ell == n-p, (cs,ell,p)
        B = a,c,u,v,0
        assert tau(B) == a+c-2-M, cs
        assert tau(cs) == min(a+c-2-M+k,a+c-1), cs
        o, octs = min_octs(cs)
        assert o == min(a,c,k), cs
        vals = [ell < 2*tau(tuple(0 if (D>>i)&1 else cs[i] for i in range(5)))+o+1 for D in octs]
        failall = any(vals) # falsification of universally quantified LIFT-A-ALL
        failsome = all(vals) # falsification of existential LIFT-A
        assert failall == (k <= min(a,c) and k >= 4+2*M), (cs,vals)
        assert failsome == (k < min(a,c) and k >= 4+2*M), (cs,vals)
        assert ell + o >= 2*tau(cs)+1, cs
        if failall:
            allfail += 1
            least_all = min(least_all,n)
        if failsome:
            somefail += 1
            least_some = min(least_some,n)
        count += 1
    print('PASS',count,'class profiles;',allfail,'LIFT-A-ALL failures,',somefail,'LIFT-A failures; minima',least_all,least_some)
    print('Exact path-order DP states:',best.cache_info().currsize)

if __name__ == '__main__':
    run()
