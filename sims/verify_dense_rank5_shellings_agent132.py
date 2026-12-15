#!/usr/bin/env python3
"""Generate and verify finite shellings for the first dense ladder cases.

A facet is encoded by the bitmask of vertices deleted from the circular or
Mobius ladder.  The complement is disconnected exactly when the mask is a
facet of the corresponding k-cut complex, with d = 2*n-k.

The greedy order is deterministic: start with the least cutset; repeatedly
choose an admissible facet with the most old codimension-one faces, breaking
ties by its bitmask.  A separate verification pass checks the shelling
criterion for every facet and checks that enumeration was exhaustive.
"""
from itertools import combinations
import heapq


def ladder_adjacency(n, twist):
    adj = [set() for _ in range(2 * n)]
    for i in range(n):
        a, b = 2 * i, 2 * i + 1
        adj[a].add(b)
        adj[b].add(a)
        j = (i + 1) % n
        flip = twist if i == n - 1 else 0
        for row in range(2):
            x, y = 2 * i + row, 2 * j + (row ^ flip)
            adj[x].add(y)
            adj[y].add(x)
    return adj


def is_vertex_cut(mask, n, adj):
    alive = ((1 << (2 * n)) - 1) ^ mask
    seen = 0
    components = 0
    for start in range(2 * n):
        bit = 1 << start
        if not (alive & bit) or (seen & bit):
            continue
        components += 1
        seen |= bit
        stack = [start]
        while stack:
            x = stack.pop()
            for y in adj[x]:
                ybit = 1 << y
                if alive & ybit and not (seen & ybit):
                    seen |= ybit
                    stack.append(y)
    return components >= 2


def enumerate_facets(n, d, twist):
    adj = ladder_adjacency(n, twist)
    facets = []
    for vertices in combinations(range(2 * n), d):
        mask = sum(1 << v for v in vertices)
        if is_vertex_cut(mask, n, adj):
            facets.append(mask)
    return facets


def submasks(mask):
    out = [0]
    bits = []
    x = mask
    while x:
        bit = x & -x
        bits.append(bit)
        x -= bit
    for bit in bits:
        out += [s | bit for s in out]
    return out


def codimension_one_faces(mask):
    x = mask
    while x:
        bit = x & -x
        x -= bit
        yield mask ^ bit


def greedy_shelling(facets):
    """Construct a shelling order, or fail explicitly if greedy gets stuck."""
    count = len(facets)
    face_to_facets = {}
    for i, facet in enumerate(facets):
        for face in codimension_one_faces(facet):
            face_to_facets.setdefault(face, []).append(i)

    added = bytearray(count)
    versions = [0] * count
    old_faces = set()
    old_containment = {}
    old_codim_mask = [0] * count
    heap = []
    order = []

    def enqueue(i):
        if added[i]:
            return
        facet = facets[i]
        xmask = 0
        x = facet
        while x:
            bit = x & -x
            x -= bit
            if (facet ^ bit) in old_faces:
                xmask |= bit
        if xmask:
            old_codim_mask[i] = xmask
            versions[i] += 1
            heapq.heappush(heap, (-xmask.bit_count(), facet, i, versions[i]))

    def add(i):
        facet = facets[i]
        added[i] = 1
        order.append(facet)
        for s in submasks(facet):
            old_containment[s] = old_containment.get(s, 0) + 1
        for face in codimension_one_faces(facet):
            old_faces.add(face)
            for j in face_to_facets[face]:
                if not added[j]:
                    enqueue(j)

    if not facets:
        return []
    add(0)
    while len(order) < count:
        chosen = None
        while heap:
            _, _, i, version = heapq.heappop(heap)
            if added[i] or versions[i] != version:
                continue
            xmask = old_codim_mask[i]
            if old_containment.get(xmask, 0) == 0:
                chosen = i
                break
        if chosen is None:
            raise RuntimeError(f"greedy construction stuck at {len(order)}/{count}")
        add(chosen)
    return order


def verify_shelling(order, d):
    """Check the shelling criterion independently from the greedy search."""
    if not order:
        raise AssertionError("empty facet list")
    if len(set(order)) != len(order):
        raise AssertionError("duplicate facet in shelling order")
    if any(mask.bit_count() != d for mask in order):
        raise AssertionError("facet cardinalities are inconsistent")

    previous_faces = set()
    previous_containment = {}
    for step, facet in enumerate(order):
        if step:
            xmask = 0
            for face in codimension_one_faces(facet):
                if face in previous_faces:
                    xmask |= facet ^ face
            if xmask == 0:
                raise AssertionError((step, facet, "no old codimension-one face"))
            if previous_containment.get(xmask, 0) != 0:
                raise AssertionError((step, facet, xmask, "shelling obstruction"))
        for face in codimension_one_faces(facet):
            previous_faces.add(face)
        for s in submasks(facet):
            previous_containment[s] = previous_containment.get(s, 0) + 1
    return len(order) - 1


def run_case(n, d, twist):
    facets = enumerate_facets(n, d, twist)
    if facets != sorted(set(facets)):
        raise AssertionError("facet enumeration is not unique and ordered")
    order = greedy_shelling(facets)
    steps = verify_shelling(order, d)
    k = 2 * n - d
    kind = "Mobius" if twist else "circular"
    print(f"{kind} ladder n={n}, k={k}, d={d}: {len(facets)} facets; "
          f"{steps} shelling steps verified: PASS")


def main():
    # k >= max(n+1,16): the first cases beyond the previously proved k <= 15 range.
    for n, d in ((11, 5), (11, 6), (12, 5)):
        for twist in (0, 1):
            run_case(n, d, twist)
    print("PASS: six exact finite shelling certificates")


if __name__ == "__main__":
    main()
