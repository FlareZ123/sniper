"""Exhaustive normalized four-leaf unicyclic fringe geometries.

No graph-isomorphism library or numerical graph-size cutoff is used.
Each cyclic anchor has a nonempty leaf block, either one light cycle
parent or a heavy ghost anchor with optional pendant parents. Bare-cycle
gaps are weak compositions. Rotation/reflection canonicalization only
removes exact cyclic duplicates; identical resulting facet lists are also
deduplicated. The companion note proves this exhausts the required kernel.
"""

from itertools import combinations
from pathlib import Path


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for x in range(n + 1):
        for rest in compositions(n - x, k - 1):
            yield (x,) + rest


def anchor_types(n):
    if n == 0:
        yield ()
        return
    for k in range(1, n + 1):
        options = [(1, 0, 1), (1, 1, 0)] if k == 1 else [
            (k, h, 0) for h in range(k + 1)
        ]
        for option in options:
            for rest in anchor_types(n - k):
                yield (option,) + rest


def canonical(types, gaps):
    size = len(types)
    values = []
    for start in range(size):
        values.append(tuple(
            (types[(start + i) % size], gaps[(start + i) % size])
            for i in range(size)
        ))
        values.append(tuple(
            (types[(start - i) % size], gaps[(start - i - 1) % size])
            for i in range(size)
        ))
    return min(values)


def geometry(signature, bare_count):
    types = [item[0] for item in signature]
    gaps = [item[1] for item in signature]
    cycle = []
    bare = 4
    leaf = 0
    parents = []
    size = 4 + bare_count
    for anchor, ((count, parent_count, light), gap) in enumerate(zip(types, gaps)):
        anchor_vertex = -1 - anchor
        if light:
            anchor_vertex = size
            parents.append((size, leaf, False))
            size += 1
        else:
            for offset in range(parent_count):
                parents.append((size, leaf + offset, True))
                size += 1
        cycle.append(anchor_vertex)
        for _ in range(gap):
            cycle.append(bare)
            bare += 1
        leaf += count

    facets = set()

    def add(*vertices):
        facets.add(sum(1 << vertex for vertex in vertices))

    for triple in combinations(range(4), 3):
        add(*triple)
    for parent, child, pendant in parents:
        for other in range(4):
            if other != child:
                add(parent, child, other)
        for vertex in range(4, 4 + bare_count):
            adjacent = any(
                cycle[index] == parent
                and cycle[(index + direction) % len(cycle)] == vertex
                for index in range(len(cycle)) for direction in (-1, 1)
            )
            if pendant or adjacent:
                add(parent, child, vertex)
    for vertex in range(4, 4 + bare_count):
        for pair in combinations(range(4), 2):
            add(vertex, *pair)
    for index in range(len(cycle)):
        triple = [cycle[(index + j) % len(cycle)] for j in range(3)]
        if all(4 <= vertex < 4 + bare_count for vertex in triple[:2]):
            for child in range(4):
                add(triple[0], triple[1], child)
        if all(4 <= vertex < 4 + bare_count for vertex in triple):
            add(*triple)
    return size, tuple(sorted(facets))


def main():
    root = Path(__file__).resolve().parent
    for bare_count in range(2, 6):
        signatures = set()
        geometries = {}
        for types in anchor_types(4):
            anchors = len(types)
            if anchors + bare_count < 3:
                continue
            for gaps in compositions(bare_count, anchors):
                signature = canonical(types, gaps)
                if signature in signatures:
                    continue
                signatures.add(signature)
                size, facets = geometry(signature, bare_count)
                geometries.setdefault((size, facets), signature)
        lines = [str(len(geometries))]
        for (size, facets), signature in sorted(geometries.items()):
            lines.append(
                f"{bare_count} {size} {len(facets)} "
                + " ".join(map(str, facets))
            )
        (root / f"fourleaf_b{bare_count}.dat").write_text("\n".join(lines) + "\n")
        print(
            f"bare={bare_count} necklaces={len(signatures)} "
            f"geometries={len(geometries)} "
            f"max_vertices={max(size for size, _ in geometries)} "
            f"max_facets={max(len(facets) for _, facets in geometries)}"
        )


if __name__ == "__main__":
    main()
