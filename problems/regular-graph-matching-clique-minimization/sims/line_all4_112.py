"""All-activity certificate for line graphs of simple cubic graphs.
Python 3 standard library only: exact Fraction arithmetic, no floats.
"""
from fractions import Fraction as F
from functools import lru_cache


class Tree:
    def __init__(self):
        self.nodes, self.idx, self.states = [], {}, {}

    def intern(self, key):
        if key not in self.idx:
            self.idx[key] = len(self.nodes)
            self.nodes.append(key)
        return self.idx[key]

    def get(self, K, P, remaining):
        # K = all known edges, P = ordered path (current edge last).
        key = (K, P, remaining)
        if key in self.states:
            return self.states[key]
        n = 1 + max(max(e) for e in K)
        adj, pd = [set() for _ in range(n)], [0] * n
        for u, v in K:
            adj[u].add(v)
            adj[v].add(u)
        for u, v in P:
            pd[u] += 1
            pd[v] += 1
        cur = P[-1]
        m = sum(3 - pd[u] for u in cur)
        assert m >= 0
        high = len(P) % 2 == 1
        if remaining == 0 or m == 0:
            i = self.intern(('leaf', 0 if high else m))
            self.states[key] = i
            return i
        forced, groups, used = [], [], set(P)
        for u in cur:
            for v in sorted(adj[u]):
                e = tuple(sorted((u, v)))
                if e not in used:
                    forced.append(self.get(K, P + (e,), remaining - 1))
            k = 3 - len(adj[u])
            assert k >= 0
            if not k:
                continue
            children = []
            for v in range(n + 1):
                if v < n and (v == u or v in adj[u] or len(adj[v]) == 3):
                    continue
                e = tuple(sorted((u, v)))
                c = self.get(tuple(sorted(K + (e,))), P + (e,), remaining - 1)
                children.extend([c] * (k if v == n else 1))
            assert len(children) >= k
            groups.append((k, tuple(sorted(children))))
        i = self.intern(('upper' if high else 'lower', tuple(sorted(forced)),
                         tuple(sorted(groups))))
        self.states[key] = i
        return i

    def evaluate(self, z):
        assert isinstance(z, F) and z >= 0
        V = []
        for node in self.nodes:
            if node[0] == 'leaf':
                V.append(1 / (1 + node[1] * z))
                continue
            high = node[0] == 'upper'
            forced, groups = node[1:]
            s = sum(V[i] for i in forced)
            for k, cs in groups:
                s += sum(sorted((V[i] for i in cs), reverse=not high)[:k])
            V.append(1 / (1 + z * s))
        return V


def init(c):
    E = [(0, 1), (0, 2), (0, 3)]
    E += [[(1, 4), (1, 5)], [(1, 2), (1, 4)], [(1, 2), (1, 3)]][c]
    return tuple(sorted(E))


def q(t):
    # t = z/(1+z); extends continuously to t=1.
    return (1 + 4*t - 2*t*t) / (1 + 8*t + 6*t*t)


def main():
    T = Tree()
    R = [T.get(init(c), ((0, 1),), 8) for c in range(3)]
    assert len(T.states) == 290649 and len(T.nodes) == 1292
    T.states.clear()  # only the exact arithmetic DAG is needed now

    @lru_cache(None)
    def W(t):
        V = T.evaluate(t / (1-t))
        u0, u1, u2 = [V[i] for i in R]
        return max(u0, u1, (u2 + 4*u1)/5)

    leaves, depths, margins = [], [], []

    def prove(a, b, d):
        margin = q(b) - W(a)
        if margin > 0:
            leaves.append((a, b))
            depths.append(d)
            margins.append(margin)
            return
        assert d < 20, ('uncertified interval', a, b)
        mid = (a+b)/2
        prove(a, mid, d+1)
        prove(mid, b, d+1)

    prove(F(1, 8), F(1), 0)
    assert leaves[0][0] == F(1, 8) and leaves[-1][1] == 1
    assert all(a < b for a,b in leaves)
    assert all(leaves[i][1] == leaves[i+1][0] for i in range(len(leaves)-1))
    assert len(leaves) == 724 and max(depths) == 11
    assert min(margins) > F(4, 10**7)
    print('PASS: 290649 path states, 1292 compressed nodes, 724 exact intervals')
    print('PASS: max bisection depth 11; all margins exceed 4/10000000')


if __name__ == '__main__':
    main()
