#!/usr/bin/env python3
"""Exact marked-quotient recognition for mz <= 4 and <= 5.
Input h: symmetric H-relation as row masks; S: singleton-class mask.
W=h|diag(S); complement of W is G-relation, including independent-class loops.
Use canonical classes of isolate-free G for equivalence to ordinary mz.
None means acceptance; otherwise return (P,R,rows,cols), an anchored
triangular residual witness (length 1 or 2).
"""
from itertools import combinations, product
from random import Random
import argparse
import time


def bits(mask):
    while mask:
        x = mask & -mask
        yield x.bit_length() - 1
        mask ^= x


def pairmask(p):
    return (1 << p[0]) | (1 << p[1])


def pairs(mask):
    while mask:
        x = mask & -mask
        mask ^= x
        i = x.bit_length() - 1
        for j in bits(mask):
            yield (i, j)


def first(mask):
    assert mask
    return (mask & -mask).bit_length() - 1


def firstpair(mask):
    assert mask.bit_count() >= 2
    a = first(mask)
    return (a, first(mask ^ (1 << a)))


def weak_rows(h, S):
    return [v | (S & (1 << i)) for i, v in enumerate(h)]


def codegree(h, p):
    return h[p[0]] & h[p[1]]


def common_w(w, mask):
    out = (1 << len(w)) - 1
    for a in bits(mask):
        out &= w[a]
    return out


def residual_one(h, w, P, R):
    d, b = codegree(h, P), codegree(h, R)
    assert pairmask(R) & d == pairmask(R)
    for a in bits(b):
        if d & ~w[a]:
            return (P, R, (a,), (first(d & ~w[a]),))
    raise AssertionError('missing promised rank-one witness')


def recognize4(h, S):
    """Block algorithm. O(q^3) Boolean time, O(q^2) bits.
    No allocation of the q^2 codegree masks.
    """
    q = len(h)
    w = weak_rows(h, S)
    done = [0] * q
    for R in combinations(range(q), 2):
        i, j = R
        if done[i] & (1 << j):
            continue
        B = codegree(h, R)
        size = B.bit_count()
        if size < 2:
            continue
        U = common_w(w, B)
        for P in pairs(B):
            if codegree(h, P) != (U & ~(S & pairmask(P))):
                return residual_one(h, w, P, R)
        if size < 5:
            continue
        # Galois closure: U=W(B), A=W(U), W(A)=U, A\B subset R & S.
        A = common_w(w, U)
        for Rp in pairs(U):
            actual = codegree(h, Rp)
            expected = A & ~(S & pairmask(Rp))
            if actual != expected:
                x = first(actual & ~A)
                u = first(U & ~w[x])
                P = firstpair(B & ~(S & (pairmask(Rp) | (1 << u))))
                return residual_one(h, w, P, Rp)
        for P in pairs(A):
            usable = U & ~(S & pairmask(P))
            if usable.bit_count() >= 2 and codegree(h, P) != usable:
                return residual_one(h, w, P, firstpair(usable))
        for i, j in pairs(U):
            done[i] |= 1 << j
    return None


def trace_bad(T, options, a, b):
    assert a != b
    common = T[a] & T[b]
    assert common.bit_count() >= 2 and not (options[a] & options[b])
    return (a, b, firstpair(common))


def trace5(h, w, S, D, symmetric=True):
    """Fixed D: O(q^2) time/space with deterministic binary trie grouping.
    This Python implementation uses exact integer-key dicts, not probabilistic
    fingerprints. Nonsymmetric matrices need large-core threshold 5, not 4.
    Return (a,b,R) for incompatible active rows sharing H-pair R, or None.
    """
    threshold = 4 if symmetric else 5
    T, options, owners = {}, {}, {}
    for a in range(len(h)):
        if not (D & ~w[a]):
            continue
        t = h[a] & D
        if t.bit_count() < 2:
            continue
        T[a] = t
        c = {t, t | (S & D & (1 << a))}
        options[a] = c
        for k in c:
            if k.bit_count() >= threshold:
                owners.setdefault(k, []).append(a)
    assigned = {}
    groups = []
    for k, members in owners.items():
        if len(members) < 2:
            continue
        for a in members:
            if a in assigned:
                old = groups[assigned[a]][1]
                b = old[0] if old[0] != a else old[1]
                c = members[0] if members[0] != a else members[1]
                return trace_bad(T, options, b, c)
        idx = len(groups)
        groups.append((k, members))
        for a in members:
            assigned[a] = idx
    for a, t in T.items():
        if a not in assigned and t.bit_count() >= threshold:
            assigned[a] = len(groups)
            groups.append((t, [a]))
    large = {}

    def cross(a, b):
        if not (options[a] & options[b]):
            return trace_bad(T, options, a, b)
        if a in assigned and len(groups[assigned[a]][1]) >= 2:
            m = groups[assigned[a]][1]
            c = m[0] if m[0] != a else m[1]
            return trace_bad(T, options, c, b)
        if b in assigned and len(groups[assigned[b]][1]) >= 2:
            m = groups[assigned[b]][1]
            c = m[0] if m[0] != b else m[1]
            return trace_bad(T, options, c, a)
        raise AssertionError('compatible cross-group pair without multirow core')

    for k, members in groups:
        for R in pairs(k):
            mask = pairmask(R)
            a = next((a for a in members[:3] if T[a] & mask == mask), None)
            if a is None:
                continue
            if R in large:
                return cross(a, large[R])
            large[R] = a
    small = {}
    for a, t in T.items():
        if a in assigned:
            continue
        assert t.bit_count() < threshold
        for R in pairs(t):
            if R in large:
                return cross(a, large[R])
            if R not in small:
                small[R] = (options[a].copy(), [a])
                continue
            allowed, witness = small[R]
            c = allowed & options[a]
            if not c:
                for b in witness:
                    if not (options[a] & options[b]):
                        return trace_bad(T, options, a, b)
                raise AssertionError('failure of marked-trace Helly property')
            if c != allowed:
                small[R] = (c, witness + [a])
    return None


def recognize5(h, S):
    """O(q^4) Boolean time and O(q^2) bits/indices."""
    w = weak_rows(h, S)
    for P in combinations(range(len(h)), 2):
        D = codegree(h, P)
        if D.bit_count() < 2:
            continue
        bad = trace5(h, w, S, D)
        if bad is None:
            continue
        a, b, R = bad
        if not (D & h[a] & ~w[b]):
            a, b = b, a
        t = first(D & ~w[a])
        s = first(D & h[a] & ~w[b])
        return (P, R, (a, b), (t, s))
    return None


def check_witness(h, S, out, length):
    if out is None:
        return
    P, R, rows, cols = out
    w = weak_rows(h, S)
    assert len(rows) == len(cols) == length
    assert len(set(rows)) == len(set(cols)) == length
    d, b = codegree(h, P), codegree(h, R)
    assert pairmask(R) & d == pairmask(R)
    for i, (a, t) in enumerate(zip(rows, cols)):
        assert (b >> a) & 1 and (d >> t) & 1 and not ((w[a] >> t) & 1)
        for s in cols[i+1:]:
            assert (h[a] >> s) & 1


def direct(h, S):
    """Independent literal anchored residual tests, not the block algorithm."""
    w = weak_rows(h, S)
    four = five = True
    for P in combinations(range(len(h)), 2):
        D = codegree(h, P)
        for R in pairs(D):
            B = codegree(h, R)
            A, C = 0, 0
            for a in bits(B):
                M = D & ~w[a]
                if M:
                    A |= 1 << a
                    C |= M
            if A:
                four = False
            for a in bits(A):
                if h[a] & C:
                    return four, False
    return four, five


def test_marked(h, S):
    a, b = recognize4(h, S), recognize5(h, S)
    check_witness(h, S, a, 1)
    check_witness(h, S, b, 2)
    literal = direct(h, S)
    assert (a is None, b is None) == literal, (h, S, a, b, literal)
    return literal


def canonical_quotient(g):
    """Open/closed-neighborhood twin signatures; remove original isolates."""
    old = [i for i, a in enumerate(g) if a]
    g = [sum(1 << j for j, b in enumerate(old) if (g[a] >> b) & 1) for a in old]
    n = len(g)
    op, cl = {}, {}
    for a in range(n):
        op.setdefault(g[a], []).append(a)
        cl.setdefault(g[a] | (1 << a), []).append(a)
    used, parts = set(), []
    for a in range(n):
        if a in used:
            continue
        p = op[g[a]] if len(op[g[a]]) >= 2 else cl[g[a] | (1 << a)]
        assert not (set(p) & used)
        parts.append(p)
        used.update(p)
    q, S = len(parts), 0
    h = [0] * q
    for i, p in enumerate(parts):
        if len(p) == 1:
            S |= 1 << i
        elif not ((g[p[0]] >> p[1]) & 1):
            h[i] |= 1 << i
        for j, r in enumerate(parts):
            if i != j and not ((g[p[0]] >> r[0]) & 1):
                h[i] |= 1 << j
    return h, S


def literal_mz(g):
    n = len(g)
    full = (1 << n) - 1
    for size in range(n, -1, -1):
        for C in combinations(range(n), size):
            W = sum(1 << i for i in C)
            while W:
                z = 0
                for a in bits(full ^ W):
                    t = g[a] & W
                    if t and t & (t - 1) == 0:
                        z = t
                        break
                if not z:
                    break
                W ^= z
            if not W:
                return size
    raise AssertionError


def graph_from_mask(n, x):
    a = [0] * n
    for k, (i, j) in enumerate(combinations(range(n), 2)):
        if (x >> k) & 1:
            a[i] |= 1 << j
            a[j] |= 1 << i
    return a


def marked_from_graph(g, marks):
    S = 0
    h = g.copy()
    for i, m in enumerate(marks):
        if m == 0:
            S |= 1 << i
        elif m == 1:
            h[i] |= 1 << i
    return h, S


def random_graph(n, p, rng):
    a = [0] * n
    for i, j in combinations(range(n), 2):
        if rng.random() < p:
            a[i] |= 1 << j
            a[j] |= 1 << i
    return a


def tests(max_marked=5, max_graph=6, random_count=1500, structured_max=32):
    start = time.monotonic()
    marked = literal = randoms = structured = nonsym = 0
    n_pass = [0, 0]
    for n in range(max_marked + 1):
        for x in range(1 << (n * (n-1) // 2)):
            g = graph_from_mask(n, x)
            for m in product(range(3), repeat=n):
                good = test_marked(*marked_from_graph(g, m))
                n_pass[0] += good[0]
                n_pass[1] += good[1]
                marked += 1
        print('marked n', n, 'cumulative', marked, 'pass', n_pass, flush=True)
    for n in range(max_graph + 1):
        for x in range(1 << (n * (n-1) // 2)):
            g = graph_from_mask(n, x)
            h, S = canonical_quotient(g)
            m = literal_mz(g)
            assert test_marked(h, S) == (m <= 4, m <= 5)
            literal += 1
        print('literal n', n, 'cumulative', literal, flush=True)
    rng = Random(1796405302998)
    for k in range(random_count):
        n = rng.randint(6, 32)
        p = rng.choice([.08, .15, .30, .50, .70, .85, .95])
        g = random_graph(n, p, rng)
        test_marked(*marked_from_graph(g, [rng.randrange(3) for _ in range(n)]))
        randoms += 1
        if k < min(random_count, 150):
            n = rng.randint(7, 11)
            g = random_graph(n, p, rng)
            h, S = canonical_quotient(g)
            m = literal_mz(g)
            assert test_marked(h, S) == (m <= 4, m <= 5)
            literal += 1
    # Large accepted blocks with neutral corners, plus single-edge mutations.
    for n in [8, 12, 16, 24, 32, 48, 64]:
        if n > structured_max:
            continue
        full = (1 << n) - 1
        complete = [full ^ (1 << i) for i in range(n)]
        for h, S in [(complete, full), (complete, 0), (complete, full >> 1)]:
            test_marked(h, S)
            structured += 1
        for k in range(1, n, max(1, n//5)):
            A = (1 << k) - 1
            B = full ^ A
            h = [B if i < k else A for i in range(n)]
            assert test_marked(h, full) == (True, True)
            structured += 1
            h[0] ^= 1 << k
            h[k] ^= 1
            test_marked(h, full)
            structured += 1
    # General nonsymmetric trace systems (not a graph quotient).
    for k in range(5000):
        n = rng.randint(5, 25)
        D = rng.getrandbits(n)
        S = rng.getrandbits(n)
        h = [rng.getrandbits(n) & ~(S & (1 << a)) for a in range(n)]
        if k % 2 == 0:
            K = rng.getrandbits(n) & D
            for a in range(n):
                if rng.randrange(3):
                    h[a] = (h[a] & ~D) | (K & ~(S & (1 << a)))
        w = weak_rows(h, S)
        out = trace5(h, w, S, D, symmetric=False)
        bad = False
        for a, b in combinations(range(n), 2):
            if not (D & ~w[a]) or not (D & ~w[b]):
                continue
            if (D & h[a] & h[b]).bit_count() >= 2 and ((D & h[a] & ~w[b]) or (D & h[b] & ~w[a])):
                bad = True
                break
        assert (out is not None) == bad, (h, S, D, out)
        nonsym += 1
    print('PASS marked', marked, 'literal', literal, 'random', randoms,
          'structured', structured, 'nonsymmetric_trace', nonsym,
          'seconds', round(time.monotonic()-start, 3), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-marked', type=int, default=5)
    parser.add_argument('--max-graph', type=int, default=6)
    parser.add_argument('--random', type=int, default=1500)
    parser.add_argument('--structured-max', type=int, default=32)
    args = parser.parse_args()
    tests(args.max_marked, args.max_graph, args.random, args.structured_max)
