"""Integer sparse Hall oracle for uniform product occupancy types.

All cap arrays include t=0.  No floating point arithmetic is used.
"""
from collections import Counter, deque
from functools import lru_cache
from itertools import combinations, product
from math import comb, lcm
import random


@lru_cache(None)
def members(lengths, counts):
    assert len(lengths) == len(counts)
    out = (0,)
    off = 0
    for n, k in zip(lengths, counts):
        assert 0 <= k <= n
        local = [sum(1 << (off+j) for j in c) for c in combinations(range(n), k)]
        out = tuple(a | b for a in out for b in local)
        off += n
    return out


def prefixes(mask, n):
    return tuple((mask & ((1 << t)-1)).bit_count() for t in range(n+1))


def earliest(cap, lengths, counts):
    """Earliest allowed member in product order, or None."""
    assert len(cap) == sum(lengths)+1
    p = off = out = 0
    for n, k in zip(lengths, counts):
        q = [cap[off+t]-p for t in range(n+1)]
        for t in range(n-1, -1, -1):
            q[t] = min(q[t], q[t+1])
        if q[0] < 0 or q[n] < k:
            return None
        j = 0
        for t in range(1, n+1):
            if j < k and j < q[t]:
                out |= 1 << (off+t-1)
                j += 1
        if j != k:
            return None
        p += k
        off += n
    return out


class Flow:
    def __init__(self, n):
        self.g = [[] for _ in range(n)]

    def edge(self, u, v, k):
        self.g[u].append([v, k, len(self.g[v])])
        self.g[v].append([u, 0, len(self.g[u])-1])

    def solve(self, s, t, K):
        total = 0
        while total < K:
            d = [-1]*len(self.g)
            d[s] = 0
            q = deque([s])
            while q:
                u = q.popleft()
                for v, k, _ in self.g[u]:
                    if k and d[v] < 0:
                        d[v] = d[u]+1
                        q.append(v)
            if d[t] < 0:
                return total, {j for j, x in enumerate(d) if x >= 0}
            it = [0]*len(self.g)
            def dfs(u, z):
                if u == t:
                    return z
                while it[u] < len(self.g[u]):
                    e = self.g[u][it[u]]
                    v, k, rev = e
                    if k and d[v] == d[u]+1:
                        p = dfs(v, min(z, k))
                        if p:
                            e[1] -= p
                            self.g[v][rev][1] += p
                            return p
                    it[u] += 1
                return 0
            while total < K:
                p = dfs(s, K-total)
                if not p:
                    break
                total += p
        return total, set()


def coupling(Btype, Ctype, cap, u=1, v=1, dense=False):
    """Return (maximal partial mass numerator, denominator, cut masks).

    Partial coupling is dominated by the two uniform marginal laws.
    Sparse version aggregates each B at its earliest C, then right-shifts.
    Dense version is an independent literal bipartite oracle.
    """
    L, b = Btype
    M, c = Ctype
    n = sum(L)
    assert n == sum(M) == len(cap)-1 and u > 0 and v > 0
    B, C = members(L, b), members(M, c)
    K = lcm(len(B), len(C))
    idx = {x:i for i,x in enumerate(C)}
    if dense:
        m = len(B)
        S, T = m+len(C), m+len(C)+1
        f = Flow(T+1)
        cp = [prefixes(x, n) for x in C]
        for i, x in enumerate(B):
            f.edge(S, i, K//m)
            xp = prefixes(x, n)
            for j, yp in enumerate(cp):
                if all(u*a+v*b <= z for a,b,z in zip(xp, yp, cap)):
                    f.edge(i, m+j, K)
        for j in range(len(C)):
            f.edge(m+j, T, K//len(C))
        return f.solve(S,T,K)[0], K, ()
    mass = Counter()
    for x in B:
        q = tuple((z-u*p)//v for z,p in zip(cap,prefixes(x,n)))
        y = earliest(q, M, c)
        if y is not None:
            mass[y] += K//len(B)
    S, T = len(C), len(C)+1
    f = Flow(T+1)
    for y,i in idx.items():
        f.edge(S,i,mass[y])
        f.edge(i,T,K//len(C))
        off = 0
        for ell in M:
            for t in range(off,off+ell-1):
                if (y >> t)&3 == 1:
                    f.edge(i,idx[y^(3<<t)],K)
            off += ell
    val, reach = f.solve(S,T,K)
    H = tuple(y for y,i in idx.items() if i in reach)
    if val < K:
        # Includes B's having no feasible partner, and successor-closed H.
        assert K-val == K-sum(mass.values())+sum(mass[y] for y in H)-len(H)*(K//len(C))
    return val,K,H


def cap_from_literal(n, A, s=0):
    return tuple(s+t-a for t,a in enumerate(prefixes(A,n)))


def pointwise(n,b,c,cap):
    B,C = members((n,),(b,)),members((n,),(c,))
    for t,z in enumerate(cap):
        p,q = [prefixes(x,n)[t] for x in B],[prefixes(x,n)[t] for x in C]
        for j in range(min(t,b)+2):
            if sum(x>=j for x in p)*len(C)+sum(y>=z-j+1 for y in q)*len(B)>len(B)*len(C):
                return False
    return True


def test():
    simple = lambda n,b: ((n,),(b,))
    cap = cap_from_literal(4,2)
    assert coupling(simple(4,1),simple(4,1),cap)[:2] == (4,4)
    assert 1+min(4,2,2)>2 # robust bound fails at t=2
    cap = cap_from_literal(10,92)
    assert cap == (0,1,2,2,2,2,3,3,4,5,6)
    assert pointwise(10,2,2,cap)
    f,k,H = coupling(simple(10,2),simple(10,2),cap)
    assert (f,k)==(44,45) and coupling(simple(10,2),simple(10,2),cap,dense=True)[:2]==(f,k)
    badB = members((5,5),(2,0)); badC = members((5,5),(0,2))
    assert len(badB)==len(badC)==10
    C = [y for y in badC if y != (1<<5)|(1<<6)]
    assert len(C)==9
    for x in badB:
        assert all(y in C for y in members((10,),(2,)) if all(a+b<=z for a,b,z in zip(prefixes(x,10),prefixes(y,10),cap)))
    cap = cap_from_literal(4,4)
    B=((2,2),(0,1))
    assert coupling(B,simple(4,2),cap)[:2]==(6,6)
    assert coupling(B,((2,2),(2,0)),cap)[:2]==(1,2)
    rng=random.Random(27)
    for n in range(1,9):
        for _ in range(120):
            def typ():
                cuts=[0]+[j for j in range(1,n) if rng.randrange(3)==0]+[n]
                L=tuple(b-a for a,b in zip(cuts,cuts[1:]))
                return L,tuple(rng.randrange(l+1) for l in L)
            B,C=typ(),typ()
            u,v=rng.randrange(1,4),rng.randrange(1,4)
            cap=tuple(rng.randrange(-1,3*n+1) for _ in range(n+1)) if rng.randrange(3)==0 else cap_from_literal(n,rng.randrange(1<<n),rng.randrange(2*n+1))
            assert coupling(B,C,cap,u,v)[:2] == coupling(B,C,cap,u,v,dense=True)[:2], (B,C,cap,u,v)
    print('Sparse/dense agreement: 960 deterministic weighted/mixed cases; Hall obstruction 44/45; mixed refinement 1/2 vs 1.')


if __name__ == '__main__':
    test()
