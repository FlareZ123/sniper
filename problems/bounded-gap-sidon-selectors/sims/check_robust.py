"""Finite diagnostics for the robust block-selector theorem, standard library only."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product


def pairs(I):
    return list(combinations_with_replacement(I, 2))


def sidon(A, D=1, g=1):
    counts = Counter(a + b for a, b in combinations_with_replacement(A, 2))
    if max(counts.values(), default=0) > g:
        return False
    sums = sorted(counts)
    return all(y - x >= D for x, y in zip(sums, sums[1:]))


def literal(I, r, D, g=1):
    return all(sidon(tuple(r * i + e for i, e in zip(I, E)), D, g)
               for E in product(range(r), repeat=len(I)))


def threshold(I, r, D):
    a = (D + 2 * r - 2) // r
    d = (D + 3 * r - 3) // r
    for p, q in combinations(pairs(I), 2):
        if set(p) & set(q):
            bound = a
        elif p[0] == p[1] and q[0] == q[1]:
            if abs(p[0] - q[0]) < a:
                return False
            continue
        else:
            bound = d
        if abs(sum(p) - sum(q)) < bound:
            return False
    return True


def witness_matching(I, r, g):
    """Universal B_2[g] test for Delta=1 using independent disjoint supports."""
    for t in range(2*r*max(I, default=0)+2*r-1):
        feasible = []
        for i,j in pairs(I):
            if r*(i+j) <= t <= r*(i+j)+2*(r-1) and (i != j or t % 2 == 0):
                feasible.append(frozenset((i,j)))
        for edges in combinations(feasible,g+1):
            if len(set.union(set(),*edges)) == sum(map(len,edges)):
                return False
    return True


def run(n=7):
    sets = [I for k in range(n+1) for I in combinations(range(n),k)]
    tests = multiplicity = matching = 0
    for r in range(1,5):
        for D in range(1,8):
            a = (D+2*r-2)//r
            d = (D+3*r-3)//r
            assert d-a in (0,1)
            F = U = 0
            for I in sets:
                expected = threshold(I,r,D)
                actual = literal(I,r,D)
                assert actual == expected, (I,r,D,actual,expected)
                tests += 1
                if actual:
                    U = max(U,len(I))
                    short = [(i,j) for i,j in combinations(I,2) if j-i < d]
                    assert len(short) <= d-a
                    J = tuple(i for i in I if not short or i != short[0][0])
                    assert sidon(J,d)
                if sidon(I,d):
                    F = max(F,len(I))
                if r>=2 and D>=2:
                    for g in (2,3):
                        assert literal(I,r,D,g) == expected, (I,r,D,g)
                        multiplicity += 1
                if D == 1:
                    for g in (1,2,3):
                        assert literal(I,r,D,g) == witness_matching(I,r,g), (I,r,g)
                        matching += 1
            assert F <= U <= F+d-a, (r,D,F,U)
    print(f"PASS: {tests} robust equivalences; {multiplicity} separated multiplicity equivalences; {matching} matching equivalences; n <= {n} (all subsets of n)")


if __name__ == '__main__':
    run()
