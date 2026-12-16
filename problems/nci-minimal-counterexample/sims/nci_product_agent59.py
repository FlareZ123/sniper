"""Independent executable regression for NCI product words and closure factors.
Run Python 3 (stdlib only). No enumeration is needed for the analytic theorem.
"""
from collections import deque
from itertools import product


def subsets(n):
    return range(1 << n)


def closure(F, S):
    U = max(F)
    for C in F:
        if S & C == S:
            U &= C
    return U


def factors(F):
    """Connected components of single-attribute closure changes."""
    U = max(F)
    atoms = [1 << j for j in range(U.bit_length()) if U >> j & 1]
    adj = {a: {a} for a in atoms}
    for C in F:
        for a in atoms:
            if C & a:
                continue
            D = closure(F, C | a) & ~C
            for b in atoms:
                if D & b:
                    adj[a].add(b)
                    adj[b].add(a)
    unseen, parts = set(atoms), []
    while unseen:
        stack = [min(unseen)]
        unseen.remove(stack[0])
        part = 0
        while stack:
            a = stack.pop()
            part |= a
            nbr = adj[a] & unseen
            unseen -= nbr
            stack.extend(nbr)
        parts.append(part)
    return parts


def factor_family(F, P):
    return {S & P for S in F}


def independent(F, P):
    Q = max(F) ^ P
    return {a | b for a in factor_family(F, P)
            for b in factor_family(F, Q)} == F


def mobius(F):
    # Upper Mobius in the original reverse-inclusion lattice, negated.
    c = {0: -1}
    for S in sorted(F - {0}):
        c[S] = -sum(v for T, v in c.items() if T & S == T)
    return c


def columns(F):
    proper = sorted(F - {0})
    c = mobius(F)
    return ({S: sum(1 << i for i, T in enumerate(proper) if T & S == S)
             for S in proper if c[S]}, (1 << len(proper)) - 1)


def word(F):
    C, target = columns(F)
    previous = {0: None}
    q = deque([0])
    while q:
        s = q.popleft()
        if s == target:
            w = []
            while previous[s] is not None:
                s, sign, a = previous[s]
                w.append((sign, a))
            return list(reversed(w))
        for a, D in C.items():
            if s & D == 0:
                sign = 1
            elif s & D == D:
                sign = -1
            else:
                continue
            t = s ^ D
            if t not in previous:
                previous[t] = s, sign, a
                q.append(t)
    return None


def replay(F, w):
    C, target = columns(F)
    state = 0
    for sign, a in w:
        D = C[a]
        assert (state & D) == (0 if sign == 1 else D)
        state ^= D
    assert state == target
    counts = {a: 0 for a in F - {0}}
    for sign, a in w:
        counts[a] += sign
    c = mobius(F)
    assert all(v == c[a] for a, v in counts.items())
    return all(sign == (1 if c[a] > 0 else -1) for sign, a in w)


def product_word(w, v):
    out = list(w)
    for sign, b in v:
        if sign == 1:
            out.extend((-sa, a | b) for sa, a in reversed(w))
            out.append((1, b))
        else:
            out.append((-1, b))
            out.extend((sa, a | b) for sa, a in w)
    return out


def test_family(F):
    U = max(F)
    parts = factors(F)
    fs = [factor_family(F, P) for P in parts]
    reconstructed = {0}
    for f in fs:
        reconstructed = {a | b for a in reconstructed for b in f}
    assert reconstructed == F
    # Every bipartition that factors the closure operator is a union of components.
    P = U
    while True:
        assert independent(F, P) == all((P & C) in (0, C) for C in parts)
        if P == 0:
            break
        P = (P - 1) & U
    if len(parts) < 2:
        return False
    G, w = {0}, []
    all_coherent = True
    for f in fs:
        v = word(f)
        assert v is not None
        all_coherent &= replay(f, v)
        G = {a | b for a in G for b in f}
        p = product_word(w, v)
        assert len(p) == (len(w) + 1) * (len(v) + 1) - 1
        coherent = replay(G, p)
        if all_coherent:
            assert coherent
            assert len(p) == sum(abs(x) for x in mobius(G).values()) - 1
        w = p
    for f, P in zip(fs, parts):
        replay(f, [(s, a) for s, a in w if a & ~P == 0])
    return True


def main():
    total = decomposed = 0
    for n in range(1, 5):
        U = (1 << n) - 1
        inner = list(range(1, U))
        t = d = 0
        for m in range(1 << len(inner)):
            F = {0, U} | {a for j, a in enumerate(inner) if m >> j & 1}
            if any(a & b not in F for a, b in product(F, repeat=2)):
                continue
            t += 1
            d += test_family(F)
        print(f"ground={n}: {t} closure systems, {d} nontrivial factorizations")
        total += t
        decomposed += d
    print(f"PASS: {total} closure systems, {decomposed} factorizations; "
          "all exact word guards, coefficients, lengths and split tests")


if __name__ == '__main__':
    main()
