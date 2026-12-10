#!/usr/bin/env python3
"""Exact necessary residue-domain certificate; no graph-order cutoff.

Labels 1..5 are the nonprincipal eigenvalues in grade order.
Each coordinate rank records the relative order of zero, covering orbit,
last-grade occurrence, and unit. Only pair compatibility is propagated.
A genuine assignment can never be deleted by the propagation.
"""
from itertools import product, combinations_with_replacement


def partitions(n):
    """All canonical equality partitions, by restricted growth strings."""
    def extend(a):
        if len(a) == n:
            yield tuple(a)
        else:
            for i in range(max(a) + 2):
                yield from extend(a + [i])
    yield from extend([0])


def refines(a, b):
    return all(a[i] != a[j] or b[i] == b[j]
               for i in range(len(a)) for j in range(len(a)))


def residue(part, pair):
    return tuple(sorted(part[i-1] for i in pair))


def isolated(part, label):
    return all(i == label or part[i-1] != part[label-1]
               for i in range(1, len(part)+1))


PAIRS = list(combinations_with_replacement(range(1, 6), 2))
LOW = [(1, 1), (1, 2), (1, 3), (2, 2), (2, 3)]
SLAB = [(1, 2), (2, 2), (2, 3), (2, 4), (3, 3), (3, 4)]
# (covering-orbit rank, omega rank, unit rank), p and q.
CHOICES = [(0, 0, 1), (0, 1, 1), (0, 1, 2), (1, 0, 2),
           (1, 1, 2), (1, 2, 2), (1, 2, 3), (2, 1, 3)]
# (A rank, omega rank, unit rank), r. Omega is strictly above A and below unit.
RCHOICES = [(0, 1, 2), (1, 2, 3)]


def coset(v, b, g):
    """Order-ranks attainable in g + subgroup of order rank b."""
    return v == g if g > b else v <= b


def difference(v, b, g):
    """Order-ranks attainable by subtracting an exact-rank-b element."""
    return v == max(b, g) if b != g else v <= b


def setup(spec):
    (bp, gp, P), (bq, gq, Q), (ar, gr, R) = spec
    if gp == P and gq == Q:
        return None  # full W4 slab
    if gp <= bp and gq <= bq:
        return None  # H_B is full at W3
    coords = [range(P+1), range(Q+1), range(R+1)]
    cells = [x for x in product(*coords) if any(x)]  # omit principal block
    domains = {}
    for cell in cells:
        u, v, w = cell
        units = (u == P) + (v == Q) + (w == R)
        slab = w == R or (u == P and v == Q)
        inA = w <= ar
        inB = u <= bp and v <= bq
        if cell == (P, Q, R):
            d = [(2, 3)]
        elif cell == (P, Q, ar) or cell == (bp, bq, R):
            d = [(1, 2)]
        elif inA or inB:
            d = LOW[:]
            if units:
                d = [x for x in d if x != (1, 3)]
            if slab:
                d = [x for x in d if x != (1, 1)]
            if w == R and units >= 2:
                d = [x for x in d if x[0] != 1]
        elif slab:
            d = SLAB[:]
            if w == R and units >= 2:
                d = d[1:]
        else:
            high = [(4, 5)] if units else [(3, 5), (4, 5)]
            d = [x for x in PAIRS if x[1] != 5 or x in high]
        # Every H_A + H_B decomposition of the omega frequency uses
        # deficient mixed W2 lines in both subgroups.
        if ((inA and coset(u, bp, gp) and coset(v, bq, gq))
                or (inB and w == gr)):
            d = [x for x in d if x in [(1, 3), (2, 3)]]
        # No first support on either coset omega-H_A or omega-H_B.
        if w == gr or (coset(u, bp, gp) and coset(v, bq, gq)):
            d = [x for x in d if x[0] != 1]
        # No W2 support on omega-A or omega-B.
        if ((w == gr and (gp == P or u == P) and (gq == Q or v == Q))
                or (w == R and difference(u, bp, gp)
                    and difference(v, bq, gq))):
            d = [x for x in d if x[0] >= 3]
        if cell == (gp, gq, gr):
            d = [x for x in d if x[1] == 5]
        domains[cell] = set(d)
        if not d:
            return None
    # Each fiber shares the same unordered residue pair for its prime.
    fibers = []
    incidence = {c: [] for c in cells}
    for i in range(3):
        for a in product(*(coords[k] for k in range(3) if k != i)):
            group = [c for c in cells if tuple(c[k] for k in range(3)
                                               if k != i) == a]
            if len(group) <= 1:
                continue
            j = len(fibers)
            fibers.append((i, group))
            for c in group:
                incidence[c].append(j)
    return domains, fibers, incidence


def consistent(parts, data):
    """Arc consistency: surviving domains are necessary, not sufficient."""
    initial, fibers, incidence = data
    domains = initial.copy()
    residues = [{x: residue(part, x) for x in PAIRS} for part in parts]
    todo = set(range(len(fibers)))
    while todo:
        j = todo.pop()
        i, cells = fibers[j]
        rr = residues[i]
        common = set.intersection(*[{rr[x] for x in domains[c]} for c in cells])
        if not common:
            return False
        for c in cells:
            new = {x for x in domains[c] if rr[x] in common}
            if len(new) < len(domains[c]):
                domains[c] = new
                todo.update(incidence[c])
    return True


def main():
    ps = list(partitions(5))
    assert len(ps) == 52
    rps = [(0, 1, 0, a, b) for a, b in product(range(2), repeat=2)]
    triples = []
    for p, q, r in product(ps, ps, rps):
        if (refines(p, q) or refines(q, p) or refines(r, p) or refines(r, q)
                or (refines(p, r) and refines(q, r))):
            continue
        triples.append((p, q, r))
    assert len(triples) == 7608
    count = 0
    survivors = []
    for pc, qc, rc in product(CHOICES, CHOICES, RCHOICES):
        if pc > qc:
            continue  # p,q interchange symmetry
        spec = (pc, qc, rc)
        data = setup(spec)
        if data is None:
            continue
        count += 1
        for parts in triples:
            if consistent(parts, data):
                # Necessary conclusion needed in the proof: all omega
                # coordinates nonunit, yet some prime isolates omega.
                assert pc[1] < pc[2] and qc[1] < qc[2]
                assert isolated(parts[0], 5) or isolated(parts[1], 5)
                survivors.append((spec, parts))
    print('canonical label partitions:', len(ps))
    print('admissible partition triples:', len(triples))
    print('nonempty rank specifications:', count)
    print('arc-consistency survivors:', len(survivors))
    for spec, parts in survivors:
        print(spec, ' '.join(''.join(map(str, part)) for part in parts))
    assert count == 46 and len(survivors) == 24
    print('PASS: every surviving omega occurrence is nonunit in all coordinates,')
    print('but omega is isolated modulo p or q; transport contradicts this.')


if __name__ == '__main__':
    main()
