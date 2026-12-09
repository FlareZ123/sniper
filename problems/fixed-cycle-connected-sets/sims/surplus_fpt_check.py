"""Finite diagnostics for the weighted-cover, cycle-linearization and exact-comparison lemmas.

No finite census is a premise of the analytic proofs. Requires networkx.
"""
from fractions import Fraction
from itertools import combinations, product
from random import Random
import networkx as nx


def cover_mass(v, pairs, ms):
    M = sum(ms)
    numerator = 0
    for mask in range(1 << v):
        missing = sum(m for (a, b), m in zip(pairs, ms)
                      if not (mask >> a & 1 or mask >> b & 1))
        numerator += 1 << (M - missing)
    return Fraction(numerator, 1 << (M + v))


def path_count(G, u, v):
    return sum(1 for _ in nx.all_simple_paths(G, u, v))


def cycles(G):
    # Each cycle starts at its least vertex; of its two orientations retain one.
    count = 0
    for a in G:
        def visit(p, used):
            nonlocal count
            for b in G[p[-1]]:
                if b == a:
                    if len(p) >= 3 and p[1] < p[-1]:
                        count += 1
                elif b > a and b not in used:
                    visit(p + [b], used | {b})
        visit([a], {a})
    return count


def expand(K, pairs, ms):
    G = K.copy()
    v = len(K)
    for (a, b), m in zip(pairs, ms):
        for _ in range(m):
            G.add_edges_from([(a, v), (b, v)])
            v += 1
    return G


def connected_count(G):
    return sum(nx.is_connected(G.subgraph([i for i in G if mask >> i & 1]))
               for mask in range(1, 1 << len(G)))


def sign(x):
    return (x > 0) - (x < 0)


def clustered_sign(terms, A):
    # Terms are (coefficient, nonnegative exponent). A bounds coefficient magnitudes.
    assert all(abs(c) <= A and e >= 0 for c, e in terms)
    B = (len(terms) * A).bit_length()
    terms = sorted(terms, key=lambda ce: ce[1])
    groups = []
    for c, e in terms:
        if not groups or e - groups[-1][-1][1] > B:
            groups.append([])
        groups[-1].append((c, e))
    for group in reversed(groups):
        m = group[0][1]
        z = sum(c << (e - m) for c, e in group)
        if z:
            return sign(z)
    return 0


def carry_accept(coeffs, xs, b, equality):
    # LSB-first padded synchronous finite-state computation.
    B = max(1, *(x.bit_length() for x in xs))
    c = -b
    for j in range(B):
        c += sum(a * ((x >> j) & 1) for a, x in zip(coeffs, xs))
        if equality and c % 2:
            return False
        c //= 2
        assert abs(c) <= max(abs(b), sum(map(abs, coeffs)) + 1)
    return c == 0 if equality else c >= 0


def main():
    rng = Random(75)
    # All simple supports on 5 vertices, 3 deterministic multiplicity patterns each.
    all_pairs = list(combinations(range(5), 2))
    cover_cases = 0
    for mask in range(1 << len(all_pairs)):
        pairs = [p for i, p in enumerate(all_pairs) if mask >> i & 1]
        for ms in ([1] * len(pairs), [2] * len(pairs),
                   [rng.randint(1, 5) for _ in pairs]):
            got = cover_mass(5, pairs, ms)
            q = Fraction(1)
            for m in ms:
                q *= Fraction((1 << m) + 1, 1 << (m + 1))
            assert got <= (1 + q) / 2
            # Star support attains the universal bound.
            assert cover_mass(len(pairs) + 1,
                              [(0, i + 1) for i in range(len(pairs))], ms) == (1 + q) / 2
            cover_cases += 1

    bridge_cases = 0
    for K in nx.graph_atlas_g():
        if len(K) < 3 or not nx.is_connected(K):
            continue
        for a in K:
            H = K.copy(); H.remove_node(a)
            if not nx.is_connected(H):
                continue
            F = nx.Graph(); F.add_nodes_from(H); F.add_edges_from(nx.bridges(H))
            ps = {b: path_count(K, a, b) for b in H}
            for b, c in combinations(H, 2):
                unique = path_count(H, b, c) == 1
                assert unique == nx.has_path(F, b, c)
                if unique:
                    assert ps[b] == ps[c]
                bridge_cases += 1

    # Literal expanded cycles and connected counts vs compressed degree-two templates.
    cycle_cases = linear_cases = 0
    for _ in range(150):
        w = rng.randint(4, 6)
        K = nx.gnp_random_graph(w, rng.uniform(.25, .6), seed=rng.randrange(1 << 32))
        a, b, c, d = rng.sample(range(w), 4)
        pairs = [(a, b), (a, c)] if rng.randrange(2) else [(a, b), (c, d)]
        ms = [rng.randint(1, 3), rng.randint(1, 3)]
        dk = cycles(K)
        p, q = (path_count(K, *pair) for pair in pairs)
        cross = cycles(expand(K, pairs, [1, 1])) - dk - p - q
        x, y = ms
        literal = cycles(expand(K, pairs, ms))
        assert literal == dk + p*x + q*y + x*(x-1)//2 + y*(y-1)//2 + cross*x*y
        cycle_cases += 1
        if cross == 1:
            M = x + y
            assert literal == dk + p*x + q*y + M*(M-1)//2
            # Bilinear exponential count via interpolation on x,y=1,2.
            vals = {(i,j): connected_count(expand(K, pairs,[i,j]))-i-j
                    for i,j in product((1,2),repeat=2)}
            A = (vals[2,2]-vals[2,1]-vals[1,2]+vals[1,1])//4
            B = (vals[2,1]-vals[1,1])//2-2*A
            D = (vals[1,2]-vals[1,1])//2-2*A
            E = vals[1,1]-4*A-2*B-2*D
            assert connected_count(expand(K,pairs,ms)) == M + A*(1<<(x+y)) + B*(1<<x) + D*(1<<y) + E
            linear_cases += 1

    # Exact scalar inequalities used by the one-surplus refined packing.
    eps = Fraction(1, 1 << 100)
    assert Fraction(31,32)**15 < Fraction(5,8)-eps
    assert Fraction(15,16)**22 < Fraction(1,4)-eps
    assert Fraction(15,16)**11 < Fraction(1,2)-eps
    assert Fraction(3,4)*Fraction(31,32)**6+eps < Fraction(5,8)-eps
    assert Fraction(3,4)*Fraction(15,16)**7+eps < Fraction(1,2)-eps
    assert (1+Fraction(3,4)**5)/2 < Fraction(5,8)-eps
    assert (1+Fraction(5,8)**3)/2 < Fraction(5,8)-eps
    assert (Fraction(3,4)+Fraction(1,32))**2 < Fraction(5,8)-eps
    k = 70+56*4*21
    assert 3*k+2*14-8 == 14342
    assert (16388-14342)//4 >= 511
    k2 = 2+2*40+25+20*4*6
    assert k2 == 587 and 3*k2+2*7-8+8 == 1775
    w = 2*1775+3
    assert (w-4)*(w-3)//2+w-3 == 6303025

    sign_cases = carry_cases = 0
    for _ in range(10000):
        A = rng.randint(1, 200)
        ts = [(rng.randint(-A,A),rng.randrange(500)) for _ in range(rng.randint(1,20))]
        # Include exact cancellation and near-cancellation families.
        if rng.randrange(4) == 0:
            c,e = rng.choice(ts); ts.append((-c,e))
        assert clustered_sign(ts,A) == sign(sum(c<<e for c,e in ts))
        sign_cases += 1
        coeffs = [rng.randint(-20,20) for _ in range(rng.randint(1,8))]
        xs = [rng.randrange(1<<rng.randint(1,100)) for _ in coeffs]
        s = sum(a*x for a,x in zip(coeffs,xs)); b = s+rng.randint(-2,2)
        assert carry_accept(coeffs,xs,b,True) == (s==b)
        assert carry_accept(coeffs,xs,b,False) == (s>=b)
        carry_cases += 2
    print(f'{cover_cases} weighted support cases (and sharp stars); {bridge_cases} bridge pairs; '
          f'{cycle_cases} literal cycle counts ({linear_cases} linear/polynomial cases); '
          f'{sign_cases} exponent signs; {carry_cases} carry predicates; constants PASS')


if __name__ == '__main__':
    main()
