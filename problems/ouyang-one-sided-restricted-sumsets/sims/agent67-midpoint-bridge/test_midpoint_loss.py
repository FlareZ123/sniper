#!/usr/bin/env python3
"""Exhaustive small-prime check of the n=16 frontier midpoint-loss identity.

For an odd prime p, D is a set of unsigned nonzero residue classes and T is
an arbitrary set of residues. For every valid candidate y not in T, compare
|D union { [y-t] : t in T }| with |D| + |T| - loss(y), where loss is computed
by the same two loops used in frontier16.cpp: old-support hits and opposite
midpoint pairs outside D.
"""


def dist(a: int, b: int, p: int) -> int:
    d = (a - b) % p
    return min(d, p - d)


def check_prime(p: int) -> int:
    classes = (p - 1) // 2
    checked = 0
    for tmask in range(1 << p):
        t = [x for x in range(p) if (tmask >> x) & 1]
        for dmask in range(1 << classes):
            dset = {i + 1 for i in range(classes) if (dmask >> i) & 1}
            for y in range(p):
                if y in t:
                    continue  # invalid overlapping start; the native search rejects it
                loss = [0] * p
                for d in dset:
                    for x in t:
                        loss[(x + d) % p] += 1
                        loss[(x - d) % p] += 1
                for j, x in enumerate(t):
                    for z in t[:j]:
                        total = x + z
                        if total & 1:
                            total += p
                        midpoint = (total // 2) % p
                        if dist(midpoint, x, p) not in dset:
                            loss[midpoint] += 1
                actual = len(dset | {dist(y, x, p) for x in t})
                predicted = len(dset) + len(t) - loss[y]
                assert predicted == actual, (
                    p, t, sorted(dset), y, loss[y], actual, predicted
                )
                checked += 1
    return checked


def main() -> None:
    total = 0
    for p in (3, 5, 7, 11):
        count = check_prime(p)
        total += count
        print(f"p={p}: {count:,} valid (T,D,y) cases PASS")
    print(f"total: {total:,} exhaustive cases PASS")


if __name__ == "__main__":
    main()
