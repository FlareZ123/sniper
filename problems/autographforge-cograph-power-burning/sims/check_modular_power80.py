"""Independent exact regression for modular generalized power domination.
No external solver. networkx is used only for the public graph atlas.
"""
from itertools import product
import random


def closure(A, S, k):
    n = len(A)
    observed = S
    for u in range(n):
        if S >> u & 1:
            observed |= A[u]
    while True:
        nxt = observed
        for u in range(n):
            if observed >> u & 1 and (A[u] & ~observed).bit_count() <= k:
                nxt |= A[u]
        if nxt == observed:
            return observed
        observed = nxt


def induced(A, vertices):
    return [sum(1 << j for j, v in enumerate(vertices) if A[u] >> v & 1)
            for u in vertices]


def mask_to_local(mask, vertices):
    return sum(1 << j for j, v in enumerate(vertices) if mask >> v & 1)


def mask_to_global(mask, vertices):
    return sum(1 << v for j, v in enumerate(vertices) if mask >> j & 1)


def modular_graph(children, Q):
    sizes = [len(c) for c in children]
    start = [sum(sizes[:i]) for i in range(len(sizes))]
    blocks = [list(range(s, s + d)) for s, d in zip(start, sizes)]
    A = []
    for i, c in enumerate(children):
        ext = sum(1 << v for j, B in enumerate(blocks) if Q[i] >> j & 1 for v in B)
        A.extend((x << start[i]) | ext for x in c)
    return A, blocks


def quotient_finish(resid, Q, k):
    r = list(resid)
    while True:
        old = r[:]
        for i in range(len(r)):
            if r[i] == 0 and sum(r[j] for j in range(len(r)) if Q[i] >> j & 1) <= k:
                for j in range(len(r)):
                    if Q[i] >> j & 1:
                        r[j] = 0
        if old == r:
            return r


def quotient_closure(A, blocks, Q, S, k):
    selected = [mask_to_local(S, B) for B in blocks]
    base = []
    for i, B in enumerate(blocks):
        if any(selected[j] and (Q[j] >> i & 1) for j in range(len(blocks))):
            base.append((1 << len(B)) - 1)
        else:
            base.append(closure(induced(A, B), selected[i], k))
    resid = [len(B) - b.bit_count() for B, b in zip(blocks, base)]
    final = quotient_finish(resid, Q, k)
    return sum(mask_to_global((1 << len(B)) - 1 if r == 0 else b, B)
               for B, r, b in zip(blocks, final, base))


def direct_profile(A, k):
    p = [len(A) + 1] * (k + 1)
    for S in range(1 << len(A)):
        r = len(A) - closure(A, S, k).bit_count()
        for t in range(r, k + 1):
            p[t] = min(p[t], S.bit_count())
    return p


def compose_profile(profiles, sizes, Q, k):
    m = len(sizes)
    out = [sum(sizes) + 1] * (k + 1)
    for choices in product(range(-1, k + 1), repeat=m):
        sel = [c >= 0 for c in choices]
        r = []
        cost = 0
        for i, c in enumerate(choices):
            externally_seeded = any(sel[j] and (Q[j] >> i & 1) for j in range(m))
            if externally_seeded:
                r.append(0)
                cost += int(sel[i])
            elif c < 0:
                r.append(sizes[i])
            else:
                r.append(c)
                cost += max(1, profiles[i][c])
        remaining = sum(quotient_finish(r, Q, k))
        for t in range(remaining, k + 1):
            out[t] = min(out[t], cost)
    return out


def components(A):
    unseen = set(range(len(A)))
    ans = []
    while unseen:
        stack = [unseen.pop()]
        comp = []
        while stack:
            v = stack.pop()
            comp.append(v)
            more = {u for u in unseen if A[v] >> u & 1}
            unseen -= more
            stack.extend(more)
        ans.append(sorted(comp))
    return ans


def cograph_thresholds(A):
    """Returns per-vertex threshold for connected cograph; raises if not one."""
    n = len(A)
    if n == 1:
        return [0]
    if len(components(A)) != 1:
        raise ValueError('not connected')
    comp_A = [((1 << n) - 1) ^ ((1 << u) | a) for u, a in enumerate(A)]
    parts = components(comp_A)
    if len(parts) < 2:
        raise ValueError('not cograph')
    out = [None] * n
    for H in parts:
        child = induced(A, H)
        for local_C in components(child):
            C = [H[v] for v in local_C]
            c = cograph_thresholds(induced(A, C))
            for v, t in zip(C, c):
                out[v] = max(t, len(H) - len(C))
    assert all(t is not None for t in out)
    return out


def random_graph(n, rng):
    A = [0] * n
    for i in range(n):
        for j in range(i):
            if rng.randrange(2):
                A[i] |= 1 << j
                A[j] |= 1 << i
    return A


def main():
    import networkx as nx
    rng = random.Random(80122026)
    closure_tests = profile_tests = threshold_tests = 0
    for z in range(260):
        m = rng.randint(2, 4)
        sizes = [rng.randint(1, 3) for _ in range(m)]
        while sum(sizes) > 10:
            sizes[rng.randrange(m)] = 1
        Q = random_graph(m, rng)
        children = [random_graph(n, rng) for n in sizes]
        A, blocks = modular_graph(children, Q)
        for k in range(5):
            for S in range(1 << len(A)):
                got = quotient_closure(A, blocks, Q, S, k)
                assert got == closure(A, S, k), (A, blocks, Q, S, k, got)
                closure_tests += 1
            p = compose_profile([direct_profile(c, k) for c in children], sizes, Q, k)
            assert p == direct_profile(A, k), (A, Q, k, p)
            profile_tests += 1
    cographs = connected_cographs = 0
    for G in nx.graph_atlas_g():
        if not len(G):
            continue
        A = [sum(1 << w for w in G.neighbors(v)) for v in range(len(G))]
        cs = components(A)
        try:
            ts = [(C, cograph_thresholds(induced(A, C))) for C in cs]
        except ValueError:
            continue
        cographs += 1
        connected_cographs += len(cs) == 1
        n = len(A)
        for k in range(n + 1):
            predicted = sum(1 if min(t) <= k else 2 for C, t in ts)
            assert direct_profile(A, k)[0] == predicted, (A, k, predicted)
            for C, t in ts:
                B = induced(A, C)
                for v, threshold in enumerate(t):
                    assert (closure(B, 1 << v, k) == (1 << len(B)) - 1) == (k >= threshold)
                    threshold_tests += 1
    print(f'PASS: {closure_tests} exact modular closure comparisons, {profile_tests} exact profiles; '
          f'{cographs} atlas cographs ({connected_cographs} connected), {threshold_tests} vertex-threshold comparisons')


if __name__ == '__main__':
    main()
