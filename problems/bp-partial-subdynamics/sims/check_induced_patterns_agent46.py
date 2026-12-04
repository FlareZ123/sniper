"""Exact small-pattern diagnostic for the induced-subdynamics companion.

Every fixed partial functional pattern with one through four vertices is
covered, including edgeless patterns. Full injective induced-containment
decisions are independently performed for patterns of order at most three.
The unbounded mathematical proof is separate.
"""
from collections import Counter
from itertools import permutations, product


def pow2_at_least(n):
    return 1 << (n - 1).bit_length()


def prime_after(n):
    p = n + 1
    while any(p % d == 0 for d in range(2, int(p ** 0.5) + 1)):
        p += 1
    return p


def has_cycle(f):
    for v in range(len(f)):
        seen = set()
        while v >= 0:
            if v in seen:
                return True
            seen.add(v)
            v = f[v]
    return False


def induced_at(f, H, vertices):
    S = set(vertices)
    for i, out in enumerate(f):
        image = H[vertices[i]]
        if out < 0:
            if image in S:
                return False
        elif image != vertices[out]:
            return False
    return True


def contains_induced(f, H):
    return any(induced_at(f, H, S)
               for S in permutations(range(len(H)), len(f)))


def gadget(f):
    k = len(f)
    if all(v < 0 for v in f):
        D = pow2_at_least(2 * k)
        H0 = list(range(D))
        H1 = list(range(D))
        for i in range(2 * k):
            H1[i] = (i + 1) % (2 * k)
        return H0, H1, H1[:], list(range(0, 2 * k, 2)), "edgeless", None

    # Prescribe every selected source. A source without a pattern arc must
    # leave the selected set, and its own private new target ensures that this
    # prescription does not use another source's capacity inadvertently.
    prescribed = list(f)
    next_fresh = k
    for i in range(k):
        if prescribed[i] < 0:
            prescribed[i] = next_fresh
            next_fresh += 1
    incoming = Counter(prescribed)
    if has_cycle(f):
        q = prime_after(2 * k)
        R = q
        caps = [max(1, incoming[z]) for z in range(R)]
        D = pow2_at_least(sum(caps))
        caps[0] += D - sum(caps)
        root_map = [(z + 1) % R for z in range(R)]
        kind = "cyclic"
    else:
        q = None
        r = max(Counter(v for v in f if v >= 0).values())
        D = pow2_at_least(r * (2 * k + 1))
        R = (D + r - 1) // r
        assert R >= 2 * k + 1
        caps = [r] * R
        caps[-1] = D - r * (R - 1)
        assert R - 1 not in incoming
        root_map = list(range(R))
        kind = "acyclic"
    assert sum(caps) == D
    assert max(prescribed) < R
    assert all(incoming[z] <= caps[z] for z in range(R))

    H0 = root_map[:]
    for z, count in enumerate(caps):
        H0.extend([z] * (count - 1))
    assert len(H0) == D
    H1 = prescribed[:]
    for z, count in enumerate(caps):
        H1.extend([z] * (count - incoming[z]))
    assert len(H1) == D

    F0 = {z: [i for i in range(D) if H0[i] == z] for z in range(R)}
    F1 = {z: [i for i in range(D) if H1[i] == z] for z in range(R)}
    V = [None] * D
    for z in range(R):
        assert len(F0[z]) == len(F1[z])
        for src, dst in zip(F1[z], F0[z]):
            V[src] = dst
    return H0, H1, V, list(range(k)), kind, q


def iterate(H, L):
    out = list(range(len(H)))
    for _ in range(L):
        out = [H[v] for v in out]
    return out


def main():
    types = Counter()
    direct = tags = 0
    for k in range(1, 5):
        for f in product(range(-1, k), repeat=k):
            H0, H1, V, embedding, kind, q = gadget(f)
            D = len(H0)
            assert D & (D - 1) == 0
            assert sorted(V) == list(range(D))
            assert Counter(H0) == Counter(H1)
            assert all(H0[V[t]] == H1[t] for t in range(D))
            assert induced_at(f, H1, embedding)
            if kind == "edgeless":
                assert H0 == list(range(D))
            elif kind == "acyclic":
                r = max(Counter(v for v in f if v >= 0).values())
                assert all(sum(H0[x] == y for x in range(D) if x != y) < r
                           for y in range(D))
                assert iterate(H0, 2) == H0
            else:
                assert q > 2 * k
                for start in range(D):
                    pos, seq = {}, []
                    v = start
                    while v not in pos:
                        pos[v] = len(seq)
                        seq.append(v)
                        v = H0[v]
                    assert len(seq) - pos[v] == q
            if k <= 3:
                assert not contains_induced(f, H0)
                assert contains_induced(f, H1)
                # Choose a short squarefree mock clock period coprime to q.
                primes = [p for p in (2, 3, 5, 7) if p != q][:2]
                invalid_map = iterate(H0, primes[0] * primes[1])
                assert not contains_induced(f, invalid_map)
                direct += 3
            types[kind] += 1
            tags += D
    print({"patterns_by_type": dict(types),
           "total_patterns": sum(types.values()),
           "tag_states": tags,
           "direct_induced_containment_decisions": direct,
           "result": "PASS"})


if __name__ == "__main__":
    main()
