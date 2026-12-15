#!/usr/bin/env python3
"""Exact independent checks for connected avoidance truncations and triple laws.

No numerical probabilities or random sampling of site occupations. Small
hypergraph families are either exhaustively enumerated or deterministically
pseudorandom; the probability calculations are exact Fractions.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations
from random import Random


def union(grounds, labels):
    z = 0
    for i in labels:
        z |= grounds[i]
    return z


def connected(grounds, labels):
    todo = set(labels)
    front = [todo.pop()]
    while front:
        i = front.pop()
        found = [j for j in todo if grounds[i] & grounds[j]]
        todo.difference_update(found)
        front.extend(found)
    return not todo


def clusters(grounds, p, k):
    result = [F(0)] * (k + 1)
    for j in range(1, min(len(grounds), k) + 1):
        result[j] = sum((p ** union(grounds, C).bit_count()
                         for C in combinations(range(len(grounds)), j)
                         if connected(grounds, C)), F(0))
    return result


def hazards(grounds, p):
    n = union(grounds, range(len(grounds))).bit_length()
    a, b = p.numerator, p.denominator
    masses = Counter()
    for s in range(1 << n):
        hit = sum(1 << i for i, g in enumerate(grounds) if s & g == g)
        c = s.bit_count()
        masses[hit] += a**c * (b-a)**(n-c)
    out = []
    for i in range(len(grounds)):
        candidates = [(m, w) for m, w in masses.items() if not m & ((1 << i)-1)]
        out.append(F(sum(w for m, w in candidates if m & (1 << i)),
                     sum(w for m, w in candidates)))
    return out


def expansion(grounds, t):
    # The traversal in the proof removes every currently neighboring label,
    # including those not chosen. Its unique path to each connected cluster
    # is the BFS layering in that final cluster, rooted at its latest label.
    seen, terminal = Counter(), Counter()

    def visit(C, D):
        seen[tuple(sorted(C))] += 1
        u = union(grounds, C)
        near = tuple(i for i in D if grounds[i] & u)
        far = tuple(i for i in D if not grounds[i] & u)
        for k in range(1, min(t-len(C), len(near))+1):
            for J in combinations(near, k):
                visit(C+J, far)
        for J in combinations(near, t-len(C)+1):
            terminal[tuple(sorted(C+J))] += 1

    for i in range(len(grounds)):
        visit((i,), tuple(range(i)))
    expected = Counter({C: 1 for j in range(1, t+1)
                        for C in combinations(range(len(grounds)), j)
                        if connected(grounds, C)})
    boundary = Counter({C: 1 for C in combinations(range(len(grounds)), t+1)
                        if connected(grounds, C)})
    assert seen == expected and terminal == boundary, (grounds, t, seen, terminal)


def check_family(grounds, p):
    k = len(grounds)
    if not k:
        return 0
    cs = clusters(grounds, p, k+1)
    exact = sum(hazards(grounds, p), F(0))
    for t in range(1, k+1):
        expansion(grounds, t)
        approx = sum((-1)**(j-1)*cs[j] for j in range(1, t+1))
        error = cs[t+1] + p*(t+1)*sum(cs[2:t+2])
        assert abs(exact-approx) <= error, (grounds, p, t, exact, approx, error)
    return k


def check_triples(grounds, h, p):
    q = p**h
    pairs = [ij for ij in combinations(range(len(grounds)), 2)
             if (grounds[ij[0]] & grounds[ij[1]]).bit_count() == 1]
    neighbors = defaultdict(set)
    for i, j in pairs:
        neighbors[i].add(j)
        neighbors[j].add(i)
    Tstar = Tpath = F(0)
    root_products = F(0)
    d = defaultdict(F)
    b = defaultdict(F)
    c = defaultdict(F)
    for T in combinations(range(len(grounds)), 3):
        if not connected(grounds, T) or union(grounds, T).bit_count() != 3*h-2:
            continue
        i, j, k = T
        if grounds[i] & grounds[j] & grounds[k]:
            Tstar += p**(3*h-2)
            assert all(y in neighbors[x] for x, y in combinations(T, 2))
        else:
            Tpath += p**(3*h-2)
            middle = [x for x in T if sum(y in neighbors[x] for y in T) == 2]
            assert len(middle) == 1
            ends = tuple(x for x in T if x != middle[0])
            assert not grounds[ends[0]] & grounds[ends[1]]
            c[ends] += p**(h-2)
            for f in ends:
                b[f] += p**(2*h-2)
        for f in T:
            count = sum(y in neighbors[f] for y in T)
            root_products += count*(count-1)*q*p**(2*h-2)
        for B in combinations(T, 2):
            if B[1] in neighbors[B[0]]:
                d[B] += p**(h-1)
    assert root_products == 6*Tstar+2*Tpath
    assert p**(2*h-1)*sum(d.values(), F(0)) == 3*Tstar+2*Tpath
    assert q*sum(b.values(), F(0)) == 2*Tpath
    assert q*q*sum(c.values(), F(0)) == Tpath
    # Singleton correction: a_i = deg_i * p^(h-1).
    assert q*sum(len(v)*p**(h-1) for v in neighbors.values()) == 2*len(pairs)*p**(2*h-1)
    return (len(pairs), int(bool(Tstar)), int(bool(Tpath)))


def main():
    rng = Random(73127)
    exact_cases = truncations = residual_cases = 0
    # All families of nonempty subsets of a three-site universe, up to 5 labels.
    for nlabels in range(1, 6):
        for G in combinations(range(1, 8), nlabels):
            for p in (F(1, 5), F(1, 2)):
                truncations += check_family(G, p)
                exact_cases += 1
    # Heterogeneous and repeated grounds, and residual families conditioned
    # on occupied sites. Empty residual labels are deliberately excluded.
    for _ in range(170):
        G = tuple(rng.randrange(1, 256) for _ in range(rng.randrange(1, 9)))
        p = rng.choice([F(1, 7), F(1, 3), F(2, 5), F(1, 2)])
        truncations += check_family(G, p)
        exact_cases += 1
        U = rng.randrange(256)
        R = tuple(g & ~U for g in G if g & ~U)
        truncations += check_family(R, p)
        residual_cases += 1
    star = (0b0000111, 0b0011001, 0b1100001)
    path = (0b0000111, 0b0011100, 0b1110000)
    ntrip = 0
    seen_star = seen_path = 0
    for G in (star, path):
        _, s, t = check_triples(G, 3, F(1, 3))
        seen_star += s
        seen_path += t
    for _ in range(300):
        h = rng.choice([3, 4, 5])
        G = tuple(sum(1 << i for i in rng.sample(range(3*h+1), h))
                  for _ in range(rng.randrange(3, 12)))
        _, s, t = check_triples(G, h, F(1, 7))
        seen_star += s
        seen_path += t
        ntrip += 1
    assert seen_star and seen_path
    print(f'PASS: {exact_cases} exact families, {residual_cases} residual families, '
          f'{truncations} hazard/BFS truncations, {ntrip+2} triple coefficient tests '
          f'({seen_star} star-containing, {seen_path} path-containing).')

if __name__ == '__main__':
    main()
