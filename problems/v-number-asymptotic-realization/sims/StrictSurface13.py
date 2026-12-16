"""Exhaustive degree-seven local obstruction for flag closed surfaces.
No external libraries. Every mask is the intersection of an outside vertex's
neighborhood with the chosen 7-cycle link. See proof for the necessity of cuts.
"""
from collections import Counter

D = 7
FULL = (1 << D) - 1
EDGES = tuple((1 << i) | (1 << ((i+1) % D)) for i in range(D))
RUNS = tuple(EDGES[i] | EDGES[(i+1) % D] for i in range(D))

def edges(m):
    return sum(1 << i for i,e in enumerate(EDGES) if m & e == e)

REPS = tuple((m, edges(m)) for m in range(1, FULL+1)
             if edges(m) and not any(m & t == t for t in RUNS))
TRIPLES = tuple(m for m in range(1, FULL+1)
                if m.bit_count() == 3 and not edges(m))

def consecutive(e, f):
    return any(e >> i & 1 and (f >> ((i-1)%D) & 1 or
                              f >> ((i+1)%D) & 1) for i in range(D))

def enumerate_covers():
    """All representative configurations obeying consecutive-endpoint nonadjacency."""
    def visit(covered, chosen):
        if covered == FULL:
            yield chosen
            return
        i = next(i for i in range(D) if not (covered >> i & 1))
        for m,e in REPS:
            if not (e >> i & 1) or covered & e:
                continue
            if any(consecutive(e,f) and (m & n).bit_count() < 2
                   for n,f in chosen):
                continue
            yield from visit(covered | e, chosen + ((m,e),))
    yield from visit(0, ())

def obstruction(chosen):
    """One witness for each missing independent triple, then forced edges."""
    extra = tuple((t,0) for t in TRIPLES
                  if not any(t & m == t for m,e in chosen))
    vv = chosen + extra
    for i in range(D):
        ids = [j for j,(m,e) in enumerate(vv) if m >> i & 1]
        for j in ids:
            m,e = vv[j]
            # In the outside link path of i, an edge representative
            # touching i is an endpoint, so it has at most one neighbor.
            limit = 1 if e & ((1<<i) | (1<<((i-1)%D))) else 2
            forced = sum((m & vv[k][0]).bit_count() < 2
                         for k in ids if k != j)
            if forced > limit:
                return (i, j, forced, limit)
    return None

def main():
    assert len(REPS) == 42 and len(TRIPLES) == 7
    counts = Counter()
    canonical = (19, 53, 86, 89, 108)
    orbit = {tuple(sorted(sum(1 << ((r*i+k)%D) for i in range(D)
                              if m >> i & 1) for m in canonical))
             for k in range(D) for r in (-1,1)}
    seen = set()
    for chosen in enumerate_covers():
        seen.add(tuple(sorted(m for m,e in chosen)))
        w = obstruction(chosen)
        assert w is not None, chosen
        counts[(len(chosen),w[2],w[3])] += 1
    assert sum(counts.values()) == 14
    assert seen == orbit and len(orbit) == 14
    assert counts == Counter({(5,2,1):14})
    print('degree 7 exact covers:', sum(counts.values()))
    print('obstructions (representatives, forced degree, allowed degree):',
          sorted(counts.items()))
    print('PASS: no degree-seven link in a minimum-degree-seven-or-more surface')

if __name__ == '__main__':
    main()
