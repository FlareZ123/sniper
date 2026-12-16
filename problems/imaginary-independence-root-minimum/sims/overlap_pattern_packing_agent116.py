"""Exact overlap-pattern packing envelope for containment histograms.
Standard-library only. Run with python3 -S.

A term is (position_mask, category_mask, shifted_demand, integer_weight).
For each category, representative counts are distributed over parent positions.
"""
from functools import lru_cache
from itertools import combinations_with_replacement, permutations, product


def weak_compositions(n, r):
    if r == 1:
        yield (n,)
        return
    for x in range(n + 1):
        for tail in weak_compositions(n - x, r - 1):
            yield (x,) + tail


@lru_cache(None)
def allocations(counts, r):
    return tuple(tuple(weak_compositions(n, r)) for n in counts)


def support(r, counts, terms):
    """Maximum simultaneous reward over all category/position allocations."""
    assert r >= 1 and all(n >= 0 for n in counts)
    assert all(0 < pm < (1 << r) and 0 < cm < (1 << len(counts))
               and demand >= 0 and weight >= 0
               for pm, cm, demand, weight in terms)
    best = 0
    choices = allocations(tuple(counts), r)
    for by_category in product(*choices):
        score = 0
        for pm, cm, demand, weight in terms:
            total = sum(by_category[j][p]
                        for j in range(len(counts)) if (cm >> j) & 1
                        for p in range(r) if (pm >> p) & 1)
            if total >= demand:
                score += weight
        best = max(best, score)
    return best


def support_dp(r, counts, terms):
    """Exact support by category DP with capped threshold states."""
    demands = tuple(term[2] for term in terms)
    weights = tuple(term[3] for term in terms)
    states = {(0,) * len(terms)}
    for j, total in enumerate(counts):
        next_states = set()
        for alloc in weak_compositions(total, r):
            contribution = tuple(
                sum(alloc[p] for p in range(r) if (pm >> p) & 1)
                if (cm >> j) & 1 else 0
                for pm, cm, _, _ in terms)
            for state in states:
                next_states.add(tuple(min(demands[i], state[i] + contribution[i])
                                      for i in range(len(terms))))
        states = next_states
    return max(sum(weights[i] for i, value in enumerate(state)
                   if value >= demands[i]) for state in states)


def hall_support(counts, blocks):
    """Exact maximum reward for pairwise-disjoint position blocks, via Hall.
    block = (category_mask, shifted_demand, integer_weight).
    """
    m = len(blocks)
    best = 0
    for I in range(1 << m):
        ids = [i for i in range(m) if (I >> i) & 1]
        feasible = True
        for Kmask in range(1, 1 << len(ids)):
            K = [ids[k] for k in range(len(ids)) if (Kmask >> k) & 1]
            demand = sum(blocks[i][1] for i in K)
            category_union = 0
            for i in K:
                category_union |= blocks[i][0]
            capacity = sum(counts[j] for j in range(len(counts))
                           if (category_union >> j) & 1)
            if demand > capacity:
                feasible = False
                break
        if feasible:
            best = max(best, sum(blocks[i][2] for i in ids))
    return best


def literal_check(r, neighborhoods, terms, empty_counts=None):
    """Check every permutation of a parent against the exact envelope.
    neighborhoods[j] lists nonempty neighborhood tuples in category j;
    empty_counts[j] is k_j. Term demands are already shifted by k_J.
    """
    empty_counts = tuple(empty_counts or (0,) * len(neighborhoods))
    counts = tuple(len(cat) for cat in neighborhoods)
    bound = support(r, counts, terms)
    for perm in permutations(range(r)):
        score = 0
        for pm, cm, demand, weight in terms:
            image = sum(1 << perm[p] for p in range(r) if (pm >> p) & 1)
            z = 0
            for j, cat in enumerate(neighborhoods):
                if (cm >> j) & 1:
                    z += empty_counts[j]
                    z += sum(all((image >> p) & 1 for p in N) for N in cat)
            if z >= demand + sum(empty_counts[j] for j in range(len(empty_counts))
                                 if (cm >> j) & 1):
                score += weight
        assert score <= bound, (r, neighborhoods, terms, perm, score, bound)


def main():
    # Three overlapping blocks with nonuniform category masks. No single
    # category union covers all terms, and no pair of blocks is disjoint.
    # Every term separately has support 1, but the joint support is only 2.
    mixed = ((0b101, 0b10, 1, 1),
             (0b110, 0b11, 4, 1),
             (0b011, 0b10, 2, 1))
    joint = support(3, (2, 2), mixed)
    singles = sum(support(3, (2, 2), (term,)) for term in mixed)
    assert joint == 2 and singles == 3
    assert support_dp(3, (2, 2), mixed) == joint
    print("PASS mixed overlapping-pattern separation: joint=2, separate=3")

    # For disjoint blocks, the general support is exactly the Hall oracle.
    checked = 0
    for counts in product(range(3), repeat=2):
        for masks in product((1, 2, 3), repeat=3):
            for demands in product(range(3), repeat=3):
                blocks = tuple((m, d, 1) for m, d in zip(masks, demands))
                pos = (0b000011, 0b001100, 0b110000)
                terms = tuple((p, m, d, w)
                              for p, (m, d, w) in zip(pos, blocks))
                assert support(6, counts, terms) == hall_support(counts, blocks)
                checked += 1
    print("PASS disjoint-block Hall equivalence:", checked)

    # Exhaustive local validity over all labeled nonempty neighborhoods for
    # r=3, two categories, at most two vertices per category, and overlapping
    # two-block patterns. k=0 and thresholds 1 or 2.
    checked = 0
    masks = (1, 2, 3, 4, 5, 6, 7)
    for n0 in range(3):
        for n1 in range(3):
            for N0 in combinations_with_replacement(masks, n0):
                for N1 in combinations_with_replacement(masks, n1):
                    neighborhoods = (tuple(tuple(i for i in range(3) if (x >> i) & 1) for x in N0),
                                     tuple(tuple(i for i in range(3) if (x >> i) & 1) for x in N1))
                    for p0, p1 in ((0b011, 0b110), (0b011, 0b101), (0b110, 0b101)):
                        for c0, c1 in ((1, 2), (1, 3), (2, 3)):
                            for h0 in (1, 2):
                                for h1 in (1, 2):
                                    terms = ((p0, c0, h0, 2), (p1, c1, h1, 3))
                                    literal_check(3, neighborhoods, terms)
                                    checked += 1
    print("PASS exhaustive overlap validity:", checked)

    # Nonzero empty-neighborhood baseline: h is shifted by k_J before the
    # representative allocation is evaluated.
    literal_check(3, (((0,), (0, 1)), ((1,),)),
                  ((0b011, 0b01, 1, 1), (0b110, 0b11, 2, 2)),
                  empty_counts=(1, 0))
    print("PASS nonzero-terminal shift")

    # The capped DP agrees with direct allocation enumeration on a grid of
    # small multitype instances and mixed overlapping patterns.
    checked = 0
    for counts in product(range(4), repeat=2):
        for terms in (mixed,
                      ((0b011, 0b01, 1, 2), (0b110, 0b10, 2, 1)),
                      ((0b011, 0b11, 3, 1), (0b110, 0b01, 2, 3),
                       (0b101, 0b10, 1, 2))):
            assert support_dp(3, counts, terms) == support(3, counts, terms)
            checked += 1
    print("PASS capped-DP/direct-enumeration agreement:", checked)


if __name__ == "__main__":
    main()
