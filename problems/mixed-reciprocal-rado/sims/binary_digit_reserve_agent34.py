"""Exact replay of the binary-digit reserve lemma; no finite test is a proof premise."""
from collections import Counter
from math import gcd, prod
from random import Random


def prime_powers(B):
    out = []
    for p in range(2, B + 1):
        if any(p % d == 0 for d in range(2, 1 + int(p**0.5))):
            continue
        q, e = p, 1
        while q * p <= B:
            q *= p
            e += 1
        out.append((p, e, q))
    return out


def net(y, J, s):
    # Greedy net strictly below y*(1-2/2**J), multiplied by 2**s.
    scale = 1 << J
    num, den = y * (scale - 2), scale
    a = 1
    while 2 * a * den < num:
        a *= 2
    x = a << s
    for i in range(1, J + 3):
        nxt = (x >> i) * ((1 << i) + 1)
        assert x % (1 << i) == 0
        if nxt * den < (num << s):
            x = nxt
    assert x * den < (num << s)
    assert 4 * x * scale > y * (4 * scale - 9) * (1 << s)
    return x


def setup(B, J):
    H = (B - 1).bit_length()
    assert J >= 3 * H + 3
    s = (J + 2) * (J + 3) // 2 + J + H + 1
    v0 = 1 << s
    raw = (1 << (s + H)) * prod((1 << i) + 1 for i in range(1, J + 3))
    raw *= prod((1 << h) + 1 for h in range(J + 2, J + H + 2))
    raw *= prod((1 << h) - 1 for h in range(J, s + 1))
    P0 = raw
    missing = []
    for p, e, q in prime_powers(B):
        if raw % p:
            missing.append((p, e))
        else:
            while P0 % q:
                P0 *= p
    M, c, L = 1, 0, 0
    events = []
    for p, e in missing:
        p_old = 1
        for _ in range(e):
            y = p_old * p
            w = p * M * v0
            x = net(y, J, s)
            X = (M // p_old) * x
            m = (p - 1).bit_length()
            hs = list(range(J + 2, J + m + 2))
            assert p % 2 and gcd(X, p) == 1
            g0 = w - X
            gs = [w - X - (X >> h) for h in hs]
            for h, g in zip(hs, gs):
                assert X % (1 << h) == 0
                assert 0 < g * (1 << J) < 3 * w
            assert 0 < g0 * (1 << J) < 3 * w
            assert P0 % x == 0
            for h in hs:
                assert P0 % (x + (x >> h)) == 0
            c = p * c + m * g0
            L += m
            events.append((p, w, X, m, hs, g0, gs))
            M *= p
            p_old *= p
    v, P = M * v0, M * P0
    assert c * (1 << J) <= 3 * L * v
    assert all(P % q == 0 for _, _, q in prime_powers(B))
    return v0, v, P, c, L, events, s


def replay(setup_data, J, q, t):
    v0, v, P, c, L, events, s = setup_data
    scale = 1 << J
    assert 0 < q * scale <= v and t >= 4 * L + s + 1
    d = c + (t * v - c) % q
    d0 = d
    gaps = Counter()
    for p, w, X, m, hs, g0, gs in reversed(events):
        unit = X >> hs[-1]
        code = ((m * g0 - d0) * pow(unit, -1, p)) % p
        chosen = [g if code & (1 << (m - 1 - i)) else g0 for i, g in enumerate(gs)]
        G = sum(chosen)
        assert G <= m * g0 and G <= d0 and (d0 - G) % p == 0
        assert v % w == 0
        for g in chosen:
            gaps[g * (v // w)] += 1
        d0 = (d0 - G) // p
    seed = 1 << (s - J)
    count, rem = divmod(d0, seed)
    gaps[seed * (v // v0)] += count
    for i in range(s - J):
        if rem & (1 << i):
            gaps[(1 << i) * (v // v0)] += 1
    assert sum(g * c0 for g, c0 in gaps.items()) == d
    used = sum(gaps.values())
    assert used <= 4 * L + s + 1 <= t
    assert d * scale <= (3 * L + 1) * v
    assert (t * v - d) % q == 0
    divisors = Counter({v: t - used})
    for g, count in gaps.items():
        if count:
            divisors[v - g] += count
    assert sum(divisors.values()) == t
    assert sum(u * count for u, count in divisors.items()) == t * v - d
    for u, count in divisors.items():
        if not count:
            continue
        assert u > 0 and P % u == 0
        z = (P // u) * ((t * v - d) // q)
        assert z > 0
        assert z * q * scale >= (t * scale - 3 * L - 1) * P
        assert z * q * (scale - 3) <= t * scale * P
    return used


def main():
    rng = Random(340621)
    tests = total_lifts = max_used = 0
    for B in (5, 50, 300, 1200):
        H = (B - 1).bit_length()
        for J in (3 * H + 3, 3 * H + 4):
            data = setup(B, J)
            v0, v, P, c, L, events, s = data
            total_lifts += len(events)
            cap = v >> J
            for q in (1, 2, cap, max(1, cap - 1), rng.randrange(1, cap + 1)):
                for t in (4 * L + s + 1, 4 * L + s + 17):
                    max_used = max(max_used, replay(data, J, q, t))
                    tests += 1
            print(f'B={B} J={J}: {len(events)} lifts, {L} binary choices', flush=True)
    assert total_lifts > 0
    print(f'PASS {tests} exact constructions, {total_lifts} distinct setup lifts, max used {max_used}')


if __name__ == '__main__':
    main()
