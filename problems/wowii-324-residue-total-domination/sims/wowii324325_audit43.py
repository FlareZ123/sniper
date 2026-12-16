"""Independent direct diagnostics of the two WOWII union theorems.

The analytic reviews prove the unbounded statements. No author code, graph
catalogue, or certificates are imported here.
"""

from itertools import combinations
import json


def graph(n, edges):
    a = [0] * n
    for u, v in edges:
        a[u] |= 1 << v
        a[v] |= 1 << u
    return a


def components(a, allowed=None):
    remaining = (1 << len(a)) - 1 if allowed is None else allowed
    out = []
    while remaining:
        reached = frontier = remaining & -remaining
        while frontier:
            adjacent = 0
            while frontier:
                bit = frontier & -frontier
                frontier -= bit
                adjacent |= a[bit.bit_length() - 1]
            frontier = adjacent & remaining & ~reached
            reached |= frontier
        remaining &= ~reached
        out.append(reached)
    return out


def complement(a):
    full = (1 << len(a)) - 1
    return [full ^ row ^ (1 << v) for v, row in enumerate(a)]


def residue(a):
    degrees = sorted((row.bit_count() for row in a), reverse=True)
    while degrees and degrees[0] > 0:
        d = degrees.pop(0)
        assert d <= len(degrees)
        for i in range(d):
            degrees[i] -= 1
            assert degrees[i] >= 0
        degrees.sort(reverse=True)
    return len(degrees)


def complement_residue(h):
    degrees = [row.bit_count() for row in h]
    while not all(d == len(degrees) - 1 for d in degrees):
        degrees.sort()
        d = degrees.pop(0)
        degrees.sort(reverse=True)
        for i in range(d):
            degrees[i] -= 1
            assert degrees[i] >= 0
    return len(degrees)


def cover_table(a):
    out = [0] * (1 << len(a))
    for chosen in range(1, len(out)):
        bit = chosen & -chosen
        out[chosen] = out[chosen ^ bit] | a[bit.bit_length() - 1]
    return out


def spectrum(a, cover):
    full = (1 << len(a)) - 1
    sizes = set()
    for chosen, reached in enumerate(cover):
        if reached != full:
            continue
        bits, minimal = chosen, True
        while bits:
            bit = bits & -bits
            bits -= bit
            if cover[chosen ^ bit] == full:
                minimal = False
                break
        if minimal:
            sizes.add(chosen.bit_count())
    return sorted(sizes)


def union_parameters(h):
    sizes = []
    for u in range(len(h)):
        for v in range(u + 1, len(h)):
            if h[u] >> v & 1:
                union = h[u] | h[v]
                assert union == (union | (1 << u) | (1 << v))
                sizes.append(union.bit_count())
    return max(sizes, default=0), min(sizes) if sizes else None


def degree_two_components(a, cover):
    selected = sum(1 << v for v, row in enumerate(a) if row.bit_count() == 2)
    return len(components(a, selected | cover[selected]))


def clique(h, vertices):
    return all((h[v] & vertices) == (vertices ^ (1 << v))
               for v in range(len(h)) if vertices >> v & 1)


def four_family_structure(h):
    parts = [c for c in components(h) if c.bit_count() >= 2]
    if all(c.bit_count() <= 3 for c in parts):
        return True
    if len(parts) == 1:
        c = parts[0]
        if clique(h, c):
            return True
        s = c.bit_count() - 1
        if s >= 3:
            for w in range(len(h)):
                if c >> w & 1 and 1 <= h[w].bit_count() < s:
                    if clique(h, c ^ (1 << w)):
                        return True
    if len(parts) == 2:
        left, right = sorted(parts, key=int.bit_count)
        if left.bit_count() == 2 and right.bit_count() >= 4:
            return clique(h, left) and clique(h, right)
    return False


def twin_pair_structure(a):
    n = len(a)
    full = (1 << n) - 1
    for u, v in combinations(range(n), 2):
        outside = full ^ (1 << u) ^ (1 << v)
        if a[u] == outside and a[v] == outside:
            if any(row == ((1 << u) | (1 << v)) for row in a):
                return True
    return False


def measurements(a):
    cover = cover_table(a)
    q, p = union_parameters(complement(a))
    common = [(a[u] & a[v]).bit_count()
              for u, v in combinations(range(len(a)), 2) if not (a[u] >> v & 1)]
    return {
        "n": len(a), "residue": residue(a), "q_union": q, "p_union": p,
        "q_complement_of_union": max(common, default=0),
        "p_complement_of_union": min(common) if common else None,
        "degree_two_closed_neighborhood_components": degree_two_components(a, cover),
        "minimal_total_domination_sizes": spectrum(a, cover),
    }


def main():
    census, qualifies324, qualifies325 = {}, {}, {}
    for n in range(2, 7):
        pairs = list(combinations(range(n), 2))
        count = pass324 = pass325 = 0
        for bits in range(1 << len(pairs)):
            a = graph(n, [e for i, e in enumerate(pairs) if bits >> i & 1])
            if len(components(a)) != 1:
                continue
            h = complement(a)
            r = residue(a)
            assert complement_residue(h) == r
            assert (r == 1) == all(row.bit_count() == n - 1 for row in a)
            q, p = union_parameters(h)
            cover = cover_table(a)
            sizes = spectrum(a, cover)
            condition324 = q <= r + 1
            assert condition324 == four_family_structure(h)
            if condition324:
                assert sizes == [2]
                pass324 += 1
            k = degree_two_components(a, cover)
            assert k <= n // 3
            if p is None:
                assert sizes == [2]
                pass325 += 1
            else:
                condition325 = p <= k + 1
                if n >= 5:
                    assert condition325 == twin_pair_structure(a)
                if condition325:
                    assert sizes == [2]
                    pass325 += 1
            if n <= 4:
                assert sizes == [2]
            count += 1
        census[n] = count
        qualifies324[n] = pass324
        qualifies325[n] = pass325

    p5 = graph(5, [(0, 1), (1, 2), (2, 3), (3, 4)])
    alternate = measurements(p5)
    assert alternate["residue"] == 2
    assert alternate["q_complement_of_union"] == 1
    assert alternate["p_complement_of_union"] == 0
    assert alternate["degree_two_closed_neighborhood_components"] == 1
    assert alternate["minimal_total_domination_sizes"] == [3, 4]
    hsharp = graph(5, [(0, 1), (1, 2), (2, 3), (3, 0)])
    sharp324 = measurements(complement(hsharp))
    assert sharp324["q_union"] == sharp324["residue"] + 2 == 4
    assert sharp324["minimal_total_domination_sizes"] == [2, 4]
    sharp325 = measurements(graph(6, [(0, 1), (0, 3), (0, 4), (0, 5),
                                     (1, 2), (1, 5), (2, 3), (2, 5), (3, 4)]))
    assert sharp325["p_union"] == 3
    assert sharp325["degree_two_closed_neighborhood_components"] == 1
    assert 2 in sharp325["minimal_total_domination_sizes"]
    assert 4 in sharp325["minimal_total_domination_sizes"]
    print(json.dumps({
        "connected_labelled_graphs_by_order": census,
        "connected_total": sum(census.values()),
        "union_324_qualifiers": qualifies324,
        "union_325_qualifiers_including_complete": qualifies325,
        "alternate_reading_P5": alternate,
        "sharp_union_324": sharp324,
        "sharp_union_325": sharp325,
        "status": "PASS",
    }, indent=2))


if __name__ == "__main__":
    main()
