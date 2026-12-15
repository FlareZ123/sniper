"""Independent finite audit of the rooted two-arm injection and short-order witness."""
from itertools import combinations, permutations, product
from random import Random


def bits(mask, n):
    return [i for i in range(n) if (mask >> i) & 1]


def arm_connected(mask, length, ranks, root_mask, k):
    xs = bits(mask, length)
    if not xs:
        return True
    root_rank = max((ranks[v] for v in range(len(ranks)) if (root_mask >> v) & 1), default=0)
    xs = [x + 1 for x in xs]
    return xs[0] <= root_rank and all(b - a <= k for a, b in zip(xs, xs[1:]))


def target_connected(root_mask, first, second, m, n, ranks, k):
    xs = [x + 1 for x in bits(first, m)] + [m + x + 1 for x in bits(second, n)]
    if not xs:
        return True
    root_rank = max((ranks[v] for v in range(len(ranks)) if (root_mask >> v) & 1), default=0)
    return xs[0] <= root_rank and all(b - a <= k for a, b in zip(xs, xs[1:]))


def source_connected(root_mask, first, second, m, n, p, q, k):
    return arm_connected(first, m, p, root_mask, k) and arm_connected(second, n, q, root_mask, k)


def orientation(k, m, A, p, q):
    r = list(p)
    if m < k:
        high = sorted((v for v in A if p[v] >= m), key=lambda v: q[v])
        for rank, v in enumerate(high, m):
            r[v] = rank
    r = tuple(r)
    for v in A:
        assert min(r[v], m) == min(p[v], m)
        assert r[v] <= m + q[v]
    return r


def make_ranks(k, C, A, B, p_order, q_order):
    p = [0] * len(C)
    q = [0] * len(C)
    for v, rank in zip(sorted(A), p_order):
        p[v] = rank
    for v, rank in zip(sorted(B), q_order):
        q[v] = rank
    return tuple(p), tuple(q)


def merge_case(k, distinct, m, n, p_order, q_order):
    C = list(range(k + 1 if distinct else k))
    A = [v for v in C if not distinct or v != 0]
    B = [v for v in C if not distinct or v != 1]
    p, q = make_ranks(k, C, A, B, p_order, q_order)
    r = orientation(k, m, A, p, q)
    images = {}
    target_count = 0
    for S in range(1, 1 << len(C)):
        for I in range(1 << m):
            for J in range(1 << n):
                if not target_connected(S, I, J, m, n, r, k):
                    continue
                target_count += 1
                if J == 0:
                    S2, I2, J2 = S, I, 0
                else:
                    j = bits(J, n)[0] + 1
                    H = {v for v in B if q[v] >= j}
                    h = k - j + 1
                    R = {v for v in A if r[v] >= m + j}
                    assert R <= H
                    W = list(range(m - min(m, h) + 1, m + 1))
                    HminusR = sorted(H - R)
                    assert len(W) == len(HminusR)
                    if any((S >> v) & 1 for v in H):
                        S2, I2, J2 = S, I, J
                    else:
                        moved = [x for x in W if (I >> (x - 1)) & 1]
                        assert moved, (k, distinct, m, n, p, q, S, I, J, j, W)
                        f = dict(zip(W, HminusR))
                        added = sum(1 << f[x] for x in moved)
                        S2 = S | added
                        remove = sum(1 << (x - 1) for x in W)
                        I2 = I & ~remove
                        J2 = J
                assert source_connected(S2, I2, J2, m, n, p, q, k), (k, distinct, m, n, p, q, S, I, J, S2, I2, J2)
                assert S & ~S2 == 0
                assert S.bit_count() + I.bit_count() + J.bit_count() == S2.bit_count() + I2.bit_count() + J2.bit_count()
                key = (S2, I2, J2)
                assert key not in images, (k, distinct, m, n, p, q, key)
                images[key] = (S, I, J)
    assert len(images) == target_count

    H1 = {v for v in B if q[v] >= 1}
    R1 = {v for v in A if r[v] >= m + 1}
    witness = min(H1 - R1)
    witness_key = (1 << witness, 0, 1)
    assert source_connected(*witness_key[:1], witness_key[1], witness_key[2], m, n, p, q, k)
    assert witness_key not in images
    return target_count


def test_two_arm_injection():
    total_cases = 0
    total_choices = 0
    for k in (1, 2, 3):
        ps = list(permutations(range(1, k + 1)))
        for distinct in (False, True):
            for m, n in product(range(1, 4), repeat=2):
                for p, q in product(ps, repeat=2):
                    total_choices += merge_case(k, distinct, m, n, p, q)
                    total_cases += 1
    rng = Random(8801)
    for k in (4, 5, 6):
        for distinct in (False, True):
            for _ in range(80):
                p = tuple(rng.sample(range(1, k + 1), k))
                q = tuple(rng.sample(range(1, k + 1), k))
                m = rng.randint(1, 3)
                n = rng.randint(1, 3)
                total_choices += merge_case(k, distinct, m, n, p, q)
                total_cases += 1
    print("two-arm injection", total_cases, "orientations", total_choices, "target choices", flush=True)


def pair_is_path(k, C, omitted_i, omitted_j, mi, mj, pi, pj):
    if omitted_i == omitted_j:
        return False
    di = [0 if v == omitted_i else min(mi, pi[v]) for v in C]
    dj = [0 if v == omitted_j else min(mj, pj[v]) for v in C]
    return not any(di[v] > di[w] and dj[v] > dj[w] for v in C for w in C)


def test_three_arm_order_bound():
    total = 0
    all_path = 0
    for k in (1, 2):
        C = list(range(k + 1))
        ps = list(permutations(range(1, k + 1)))
        for omissions in product(C, repeat=3):
            for ranks in product(ps, repeat=3):
                for lengths in product(range(1, 5), repeat=3):
                    pvec = []
                    for omitted, order in zip(omissions, ranks):
                        v = [0] * (k + 1)
                        face = [x for x in C if x != omitted]
                        for x, rank in zip(face, order):
                            v[x] = rank
                        pvec.append(v)
                    all_pairs = all(pair_is_path(k, C, omissions[i], omissions[j], lengths[i], lengths[j], pvec[i], pvec[j])
                                    for i, j in combinations(range(3), 2))
                    total += 1
                    if all_pairs:
                        all_path += 1
                        assert sum(lengths) <= k + 1, (k, omissions, ranks, lengths)
    rng = Random(8802)
    for k in range(3, 9):
        C = list(range(k + 1))
        for _ in range(3000):
            omissions = rng.choices(C, k=3)
            lengths = [rng.randint(1, 2 * k + 4) for _ in range(3)]
            pvec = []
            for omitted in omissions:
                order = rng.sample(range(1, k + 1), k)
                v = [0] * (k + 1)
                face = [x for x in C if x != omitted]
                for x, rank in zip(face, order):
                    v[x] = rank
                pvec.append(v)
            all_pairs = all(pair_is_path(k, C, omissions[i], omissions[j], lengths[i], lengths[j], pvec[i], pvec[j])
                            for i, j in combinations(range(3), 2))
            total += 1
            if all_pairs:
                all_path += 1
                assert sum(lengths) <= k + 1, (k, omissions, lengths, pvec)
    print("three-arm order implication", total, "configurations", all_path, "all-pairs-path cases", flush=True)


def path_graph(n, k):
    return [sum(1 << j for j in range(n) if i != j and abs(i - j) <= k) for i in range(n)]


def add_vertex(adj, face):
    v = len(adj)
    bit = 1 << v
    for u in face:
        adj[u] |= bit
    adj.append(sum(1 << u for u in face))


def connected(adj, mask):
    first = mask & -mask
    seen = first
    frontier = first
    while frontier:
        bit = frontier & -frontier
        frontier ^= bit
        v = bit.bit_length() - 1
        new = adj[v] & mask & ~seen
        seen |= new
        frontier |= new
    return seen == mask


def polynomial(adj):
    out = [0] * (len(adj) + 1)
    for mask in range(1, 1 << len(adj)):
        if connected(adj, mask):
            out[mask.bit_count()] += 1
    return out


def test_short_order_witness():
    cases = 0
    for k in range(2, 7):
        for n in range(k + 3, 2 * k + 2):
            m = n - 1 - k
            base = path_graph(n - 1, k)
            R = set(range(m - 1)) | {k + 1}
            Q = [v for v in range(n - 1) if v not in R]
            assert len(Q) == k
            assert all((base[u] >> v) & 1 for u, v in combinations(Q, 2))
            terminal = list(range(n - 1 - k, n - 1))
            assert set(Q) != set(terminal)
            candidate = [x for x in base]
            comparator = [x for x in base]
            add_vertex(candidate, Q)
            add_vertex(comparator, terminal)
            expected = polynomial(path_graph(n, k))
            got = polynomial(candidate)
            diff = [x - y for x, y in zip(got, expected)]
            assert diff == [0, 0, 0, 1] + [0] * (n - 3), (k, n, diff)
            assert polynomial(comparator) == expected
            cases += 1
    print("short-order X^3 witnesses", cases, "cases", flush=True)


if __name__ == "__main__":
    test_two_arm_injection()
    test_three_arm_order_bound()
    test_short_order_witness()
