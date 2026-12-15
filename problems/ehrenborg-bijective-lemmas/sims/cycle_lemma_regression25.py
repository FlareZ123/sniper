"""Exhaustive exact checks of the generalized cycle lemma used for EKS Lemma 3.4."""
from math import comb


def weak_compositions(total, parts):
    if parts == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for rest in weak_compositions(total - first, parts - 1):
            yield (first,) + rest


def valid_rotation_count(x, k):
    y = tuple(a - 1 for a in x)
    d = len(y)
    valid = 0
    for start in range(d):
        partial = 0
        ok = True
        for j in range(1, d):
            partial += y[(start + j - 1) % d]
            if partial <= -k:
                ok = False
                break
        valid += int(ok)
    return valid


def main():
    for d in range(1, 9):
        for k in range(1, d + 1):
            seqs = list(weak_compositions(d - k, d))
            expected = comb(2*d-k-1, d-1)
            assert len(seqs) == expected
            for x in seqs:
                assert valid_rotation_count(x, k) == k, (d, k, x)
            def is_forest(x):
                slots = k
                for a in x[:-1]:
                    slots += a - 1
                    if slots <= 0:
                        return False
                return True

            forest_count = sum(1 for x in seqs if is_forest(x))
            assert forest_count * d == k * expected, (d, k, forest_count)
        print(f"d={d}: all k and all weak compositions verified")


if __name__ == "__main__":
    main()
