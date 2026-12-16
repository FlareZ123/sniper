"""Exact bounded certificate for order-20 balanced cut-four cap atoms.

Hypotheses: no nine-vertex shore has boundary <=6. The proof reduces a
balanced cut of size four to port degrees <=2 and root crossing degree
q <= (k-4)/2. Complement graphs are determined by their colored port core;
all other complement vertices have degree one. NumPy only proposes an
inverse. Exact integer residuals certify every final J0 bound.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, permutations, product
import json
import numpy as np

A = F(1674427, 8769900)
M = -F(4172173, 26309700)
Q = 1 << 30


def parts(total, cap=2):
    if not total:
        yield ()
    else:
        for x in range(min(total, cap), 0, -1):
            for tail in parts(total-x, x):
                yield (x,)+tail


@lru_cache(None)
def complements(cross, k=None, q=0):
    p = len(cross)
    degrees = [1+x for x in cross] + ([] if k is None else [9-k+q])
    size = len(degrees)
    pairs = list(combinations(range(size), 2))
    idx = {e: i for i, e in enumerate(pairs)}
    groups = [[i for i, x in enumerate(cross) if x == value]
              for value in sorted(set(cross))]
    if k is not None:
        groups.append([p])  # Root is fixed, even if a numerical degree agrees.
    maps = []
    for choice in product(*(list(permutations(g)) for g in groups)):
        perm = list(range(size))
        for group, image in zip(groups, choice):
            for i, j in zip(group, image):
                perm[i] = j
        maps.append([idx[tuple(sorted((perm[i], perm[j])))] for i, j in pairs])
    out = []
    for mask in range(1 << len(pairs)):
        ds = [0] * size
        chosen = [i for i in range(len(pairs)) if mask >> i & 1]
        for i in chosen:
            u, v = pairs[i]
            ds[u] += 1
            ds[v] += 1
        if any(x > y for x, y in zip(ds, degrees)):
            continue
        need = [x-y for x, y in zip(degrees, ds)]
        leaves = 10-size
        if sum(need) > leaves or (leaves-sum(need)) % 2:
            continue
        if any(sum(1 << image[i] for i in chosen) < mask for image in maps):
            continue
        labels = list(range(p)) + ([] if k is None else [9])
        missing = {tuple(sorted((labels[pairs[i][0]], labels[pairs[i][1]])))
                   for i in chosen}
        nxt = p
        for vertex, count in zip(labels, need):
            for _ in range(count):
                missing.add(tuple(sorted((vertex, nxt))))
                nxt += 1
        stop = 10 if k is None else 9
        assert nxt <= stop and (stop-nxt) % 2 == 0
        for vertex in range(nxt, stop, 2):
            missing.add((vertex, vertex+1))
        d = [0]*10
        for u, v in missing:
            d[u] += 1
            d[v] += 1
        expected = [1+x for x in cross] + [1]*(10-p)
        if k is not None:
            expected[9] = 9-k+q
        assert d == expected
        out.append(tuple(sorted(missing)))
    return tuple(out)


def cross_graphs(rows, cols):
    remaining = list(cols)

    def go(i, edges):
        if i == len(rows):
            if not any(remaining):
                yield tuple(edges)
            return
        for neighbors in combinations([j for j, v in enumerate(remaining) if v], rows[i]):
            for j in neighbors:
                remaining[j] -= 1
            yield from go(i+1, edges+[(i, j) for j in neighbors])
            for j in neighbors:
                remaining[j] += 1

    yield from go(0, [])


def j0_numerator(k, edges):
    # Exact graph and degree validation before accepting a proposed inverse.
    assert len(edges) == len(set(edges)) and all(0 <= u < v < 20 for u, v in edges)
    full = np.zeros((20, 20), dtype=np.int64)
    for u, v in edges:
        full[u, u] += 1
        full[v, v] += 1
        full[u, v] -= 1
        full[v, u] -= 1
    assert list(np.diag(full)) == [8]*19+[k]
    ground = full[:19, :19]
    proposal = np.rint(Q*np.linalg.inv(ground.astype(float))).astype(np.int64)
    assert int(np.max(np.abs(proposal))) <= 20*Q
    # Every absolute row sum is at most 16. Thus all products and sums are
    # below 320Q+Q < 2^63; this multiplication cannot silently overflow int64.
    residual = ground @ proposal - Q*np.eye(19, dtype=np.int64)
    error = 19**2*int(np.max(np.abs(residual)))
    p = np.zeros((20, 20), dtype=np.int64)
    p[:19, :19] = proposal
    numerator = 0
    for u, v in edges:
        numerator += (abs(int(p[u, u])-int(p[v, u]))+2*error)**2
        numerator += (abs(int(p[v, v])-int(p[u, v]))+2*error)**2
    return numerator


def main():
    shore_pairs = tuple(combinations(range(10), 2))
    profiles = tuple(parts(4))
    rootfree_counts = {str(a): len(complements(a)) for a in profiles}
    expected = {4: 5478, 6: 11150}
    result = []
    for k in (4, 6):
        target = 19*A+(k//2)*M
        count = 0
        worst = -1
        witness = None
        branch_counts = []
        for q in range((k-4)//2+1):
            for b in parts(4-q):
                right = complements(b, k, q)
                columns = b+((q,) if q else ())
                col_labels = list(range(10, 10+len(b)))+([19] if q else [])
                for a in profiles:
                    left = complements(a)
                    crosses = tuple(cross_graphs(a, columns))
                    subtotal = 0
                    for ma in left:
                        ea = [e for e in shore_pairs if e not in ma]
                        for mb in right:
                            eb = [(i+10, j+10) for i, j in shore_pairs if (i, j) not in mb]
                            for cross in crosses:
                                edges = ea+eb+[(i, col_labels[j]) for i, j in cross]
                                score = j0_numerator(k, edges)
                                assert target.numerator*Q*Q-score*target.denominator > 0, (
                                    k, q, a, b, ma, mb, cross, F(score, Q*Q), target)
                                if score > worst:
                                    worst = score
                                    witness = dict(a=a, b=b, q=q, missingA=ma, missingB=mb, cross=cross)
                                count += 1
                                subtotal += 1
                    branch_counts.append(dict(a=a, b=b, q=q, count=subtotal))
        assert count == expected[k], (k, count)
        margin = target-F(worst, Q*Q)
        result.append(dict(k=k, count=count, minimum_margin=str(margin), witness=witness,
                           branch_counts=branch_counts))
        print("balanced-cut4", k, "count", count, "minimum margin", margin, flush=True)
    output = dict(rootfree_complement_counts=rootfree_counts, results=result)
    print(json.dumps(output, indent=2))
    print("PASS: all 16628 derived balanced-cut-four profiles", flush=True)


if __name__ == "__main__":
    main()
