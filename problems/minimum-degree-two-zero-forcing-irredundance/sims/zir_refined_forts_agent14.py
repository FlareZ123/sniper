#!/usr/bin/env python3
"""Independent private-fort proof of two refined rooted ZIR profiles.

No zero-forcing closure or saved forcing traces are used.  A fort containing
the root and disjoint from S certifies that S cannot force the disabled root.
"""
import json


def cycle(start, size):
    return [(start+i, start+(i+1) % size) for i in range(size)]


def subsets(mask):
    part = mask
    while True:
        yield part
        if part == 0:
            break
        part = (part-1) & mask


def profile(n, edges, root):
    adj = [0]*n
    for u,v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    assert min(map(int.bit_count, adj)) >= 2
    full, h = (1 << n)-1, 1 << root
    forts = []
    for f in range(1, full+1):
        outside = full ^ f
        if all((adj[v] & f).bit_count() != 1
               for v in range(n) if outside >> v & 1 and v != root):
            forts.append(f)

    def private_bits(family, allowed):
        result = [0]*(full+1)
        for f in family:
            free = (full ^ f) & allowed
            targets = f & allowed
            while targets:
                target = targets & -targets
                targets ^= target
                for other in subsets(free):
                    result[other | target] |= target
        return result

    aa = private_bits(forts, full)
    bb = private_bits([f for f in forts if not f & h], full ^ h)
    root_white = [False]*(full+1)
    for f in forts:
        if f & h:
            for s in subsets(full ^ f):
                root_white[s] = True

    av = max(s.bit_count() for s in range(full+1) if aa[s] == s)
    bv = max(s.bit_count() for s in range(full+1)
             if not s & h and bb[s] == s)
    cv = max(s.bit_count() for s in range(full+1)
             if not s & h and bb[s] == s and root_white[s])
    aw = next(s for s in range(full+1) if s.bit_count() == av and aa[s] == s)
    cw = next(s for s in range(full+1) if s.bit_count() == cv and not s & h
              and bb[s] == s and root_white[s])
    return dict(n=n, root=root, disabled_forts=len(forts), a=av, b=bv, c=cv,
                a_witness=[v for v in range(n) if aw >> v & 1],
                c_witness=[v for v in range(n) if cw >> v & 1],
                method="exhaustive private-fort incidence, no forcing closure")


def main():
    m10 = profile(10, cycle(0,5)+cycle(5,5)+[(0,5)], 0)
    m13 = profile(13, cycle(0,3)+cycle(3,5)+cycle(8,5)+[(0,3),(3,8)], 8)
    assert (m10['a'],m10['b'],m10['c']) == (4,4,3)
    assert (m13['a'],m13['b'],m13['c']) == (5,5,4)
    print(json.dumps(dict(status="PASS", profiles=[m10,m13]), indent=2))


if __name__ == '__main__':
    main()
