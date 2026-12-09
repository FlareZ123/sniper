#!/usr/bin/env python3
"""Exact normalized clique decision for arbitrary separable trace transports.
Run: python3 transport_separable_exact50.py 2 3 4 5 6
Uses no external solver. h denotes log2(q). A positive answer is checked
by reconstructing every affine slice, independently of the pair criterion.
"""
import sys

MODULUS = {2: 7, 3: 11, 4: 19, 5: 37, 6: 67}

class Field:
    def __init__(self, h):
        self.h = h
        self.q = 1 << h
        self.poly = MODULUS[h]
        self.mul = [[self.product(a, b) for b in range(self.q)] for a in range(self.q)]
        # Also certifies that the polynomial quotient has no zero divisors.
        for a in range(1, self.q):
            assert sorted(self.mul[a]) == list(range(self.q))
        self.sq = [self.mul[a][a] for a in range(self.q)]
        self.trace = [self.tr(a) for a in range(self.q)]
        assert set(self.trace) == {0, 1}
        self.W = [a for a in range(self.q) if self.trace[a] == 0]
        assert len(self.W) == self.q // 2

    def product(self, a, b):
        out = 0
        while b:
            if b & 1:
                out ^= a
            b >>= 1
            a <<= 1
            if a & self.q:
                a ^= self.poly
        return out

    def tr(self, a):
        out = 0
        for _ in range(self.h):
            out ^= a
            a = self.sq[a]
        return out


def basis_order(W):
    span = [0]
    for x in W:
        if x not in span:
            span += [y ^ x for y in span]
    assert sorted(span) == W
    # The indices are binary coordinates: adding vectors = XOR indices.
    return span


def max_clique_decision(adj, target):
    """Return a clique of target size or exhaustive failure.
    Color candidate induced subgraph greedily into independent classes.
    In the color order, each prefix has clique number <= its color index.
    The reverse branch loop selects the last member, or excludes it.
    """
    nodes = 0
    max_depth = 0

    def color(P):
        order, bounds = [], []
        c = 0
        while P:
            c += 1
            available = P
            while available:
                bit = available & -available
                i = bit.bit_length() - 1
                order.append(i)
                bounds.append(c)
                P ^= bit
                available ^= bit
                available &= ~adj[i]
        return order, bounds

    def dfs(P, C):
        nonlocal nodes, max_depth
        nodes += 1
        max_depth = max(max_depth, len(C))
        if len(C) >= target:
            return C
        order, bounds = color(P)
        for v, c in reversed(list(zip(order, bounds))):
            if len(C) + c < target:
                return None
            answer = dfs(P & adj[v], C + [v])
            if answer is not None:
                return answer
            P ^= 1 << v
        return None

    return dfs((1 << len(adj)) - 1, []), nodes, max_depth


def check_transport(F, triples):
    q, W, M = F.q, F.W, F.mul
    k = len(W)
    D = {c: d for c, d, e in triples}
    E = {c: e for c, d, e in triples}
    assert sorted(D) == W and sorted(D.values()) == W and sorted(E.values()) == W
    f = {d: c for c, d in D.items()}
    g = {b: E[f[b]] for b in W}
    assert sorted(g.values()) == W
    for t in range(q):
        image = {(M[1 ^ t][a] ^ M[t][g[b]], M[1 ^ t][b] ^ M[t][a ^ f[b]])
                 for a in W for b in W}
        assert len(image) == k*k
        if t in (0, 1):
            assert image == {(a, b) for a in W for b in W}
        else:
            # Linear functional defining the exact full-row direction.
            counts = {}
            for x, y in image:
                z = M[t][x] ^ M[1 ^ t][y]
                counts[z] = counts.get(z, 0) + 1
            assert len(counts) == q//4 and set(counts.values()) == {q}
    return [f[b] for b in W], [g[b] for b in W]


def main(h):
    F = Field(h)
    q, k = F.q, F.q//2
    S = basis_order(F.W)
    allowed_product = {p: {F.sq[v] ^ F.mul[p][v] for v in range(q) if F.trace[v]}
                       for p in F.W if p}
    N = []
    allowed = bytearray(k**3)
    for i, p in enumerate(S[1:], 1):
        for j, d in enumerate(S[1:], 1):
            for l, e in enumerate(S[1:], 1):
                if F.mul[d][e] in allowed_product[p]:
                    x = i*k*k + j*k + l
                    allowed[x] = 1
                    N.append(x)
    # Vertex set = neighbors of the normalized origin. All admissible
    # differences have p,d,e != 0, so a clique of size k gives three
    # permutations of W. No assumption of linearity.
    adj = [sum(1 << j for j, y in enumerate(N) if allowed[x ^ y]) for x in N]
    result, nodes, depth = max_clique_decision(adj, k-1)
    print(f'q={q} vertices={len(N)} target={k-1} nodes={nodes} result={result is not None} explored_depth={depth}', flush=True)
    if result is not None:
        triples = [(0, 0, 0)] + [(S[N[i]//(k*k)], S[(N[i]//k)%k], S[N[i]%k]) for i in result]
        print('  triples:', sorted(triples), flush=True)
        print('  direct slice check PASS, f,g:', check_transport(F, triples), flush=True)
    # The two known controls and the new nonlinear witness must be found;
    # the larger negative results are exact exhaustive decisions.
    assert (result is not None) == (h <= 4)


if __name__ == '__main__':
    for h in map(int, sys.argv[1:] or [2,3,4,5,6]):
        main(h)
