"""Exact finite profile certificate for packing-twelve saturated path forests.
Run with Python 3; no dependencies, random sampling, or graph-size cutoff.
The three remaining profiles are discharged by the orientation lemma in the proof.
"""
from itertools import product, combinations
from collections import Counter


def cd(n, d):
    return -(-n // d)


def cases(parts, g):
    n = sum(parts)
    comps, edges = [], []
    j = 0
    for p in parts:
        C = tuple(range(j, j+p))
        comps.append(C)
        edges.extend(zip(C, C[1:]))
        j += p
    E = [v for C in comps for v in (C[0], C[-1])]
    I = [v for C in comps for v in C[1:-1]]
    assert len(edges) == 4
    for joined_tuple in combinations(I, 4-g):
        joined = set(joined_tuple)
        split = set(I)-joined
        for tbits in product((0, 1), repeat=len(split)):
            T = {v for v, bit in zip(sorted(split), tbits) if bit}
            for abit in product((0, 1), repeat=4):
                A = {e for e, bit in zip(edges, abit) if bit}
                if any(v in T for e in A for v in e):
                    continue
                O = set(E) | joined
                oo = sum(v in O and w in O for v, w in A)
                j2 = sum(sum(v in e for e in A) == 2 for v in joined)
                if oo > j2:
                    continue
                for bbits in product((0, 1), repeat=len(E)+len(T)):
                    b = dict(zip(E+sorted(T), bbits))
                    u = [sum(v in e for e in A)+b.get(v, 0) for v in range(n)]
                    if sum(u[v] for v in O) % 2:
                        continue
                    if any(len(C) == 2 and sum(b[v] for v in C) > 1 for C in comps):
                        continue
                    yield edges, comps, E, joined, T, A, b, u


def bound(parts, g, case):
    edges, comps, E, J, T, A, b, u = case
    n = sum(parts)
    O = set(E) | J
    oo = sum(v in O and w in O for v, w in A)
    j2 = sum(sum(v in e for e in A) == 2 for v in J)
    safe = max(0, sum(b[v] for v in E)-sum(u[v] for v in T)-2*(j2-oo))
    best = 0
    for bits in product((0, 1), repeat=n):
        P = {v for v, bit in enumerate(bits) if bit}
        if any(set(e) <= P for e in edges):
            continue
        h = 8-n+len(P)
        N = cd(2*(20-g)+sum(u)-2*sum(u[v] for v in P-T)+safe, 2)
        cand = []
        for a, w in edges:
            if (a, w) not in A:
                for v, x in [(a, w), (w, a)]:
                    if v not in P and v not in T and x not in P & T:
                        cand.append((v, x))
        for C in comps:
            if len(C) == 2 and sum(b[v] for v in C) == 0:
                v = next(v for v in C if v not in P)
                cand.append((v, -1))  # extra bad port at an omitted high
        forced = [v for v in T-P if not any(w in P & T for e in edges
                  if v in e for w in e if w != v)]
        port = len(forced)+max(cd(len(cand), 2),
                                max(Counter(v for v, _ in cand).values(), default=0))
        surv = [next(v for v in e if v not in P) for e in A if len(set(e) & P) == 1]
        lo = cd(sum(v in O for v in surv), 2)
        ln = cd(sum(v not in O for v in surv), 2)
        l = lo+ln
        best = max(best, h+cd(3*(N+port), 8),
                   h+l+cd(3*max(0, N-2*l), 8),
                   h+lo+cd(3*max(0, N+port-2*lo), 8))
    return best


def signature(case):
    _, _, _, J, T, A, b, _ = case
    return tuple(sorted(J)), tuple(sorted(T)), tuple(sorted(A)), tuple(sorted(b.items()))


def main():
    expected = {
        ((5,), 3): (176, 0), ((5,), 4): (136, 0),
        ((4, 2), 3): (96, 0), ((4, 2), 4): (120, 1),
        ((3, 3), 3): (96, 0), ((3, 3), 4): (288, 0),
        ((3, 2, 2), 4): (108, 2),
    }
    exceptional = {
        ((4, 2), 4): [((), (), ((0, 1), (2, 3)), ((0, 0), (3, 0), (4, 0), (5, 0)))],
        ((3, 2, 2), 4): [((), (), ((0, 1), (1, 2)),
                           ((0, b), (2, b), (3, 0), (4, 0), (5, 0), (6, 0)))
                          for b in (0, 1)],
    }
    total = 0
    for key, counts in expected.items():
        profiles = list(cases(*key))
        failures = [signature(c) for c in profiles if bound(*key, c) < 13]
        assert (len(profiles), len(failures)) == counts, (key, len(profiles), failures)
        assert sorted(failures) == sorted(exceptional.get(key, [])), (key, failures)
        total += len(profiles)
        print(key, len(profiles), len(failures))
    print('PASS:', total, 'profiles; three exceptional signatures handled analytically')


if __name__ == '__main__':
    main()
