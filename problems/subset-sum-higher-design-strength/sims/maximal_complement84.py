"""Finite diagnostics of the exact progression mass comparison (not the proof).
Run with Python 3, no dependencies. Counts are by interval lengths and
endpoint residues, without enumerating subset families.
"""
from itertools import combinations


def primes(stop):
    return [p for p in range(3, stop, 2)
            if all(p % q for q in range(2, int(p**0.5)+1))]


def count_residue(lo, hi, x, d):
    return (hi-x)//d - (lo-1-x)//d


def mass(d, D, c, k, X):
    ans = 0
    for i in range(c, k+1, D):
        length = k-i+1
        v0 = count_residue(0, k-i, X, d)
        v1 = count_residue(i, k, X, d)
        ans += (d*v0 if i % d == 0 else length) - v0 - v1
    return ans


def main():
    tests = 0
    for p in primes(18):
        for b in range(2, 5):
            D = p**b
            if D > 300:
                continue
            h = D//p
            lifts = [1+j*h for j in range(p)]
            for k in range(lifts[-1], min(3*D, 400)):
                for d in primes(70):
                    # At least one pair with equal multiple count exists.
                    sizes = {c: len(range(c, k+1, D)) for c in lifts}
                    zeros = {c: sum(i % d == 0 for i in range(c,k+1,D))
                             for c in lifts}
                    pairs = [(c, cp) for c,cp in combinations(lifts,2)
                             if zeros[c] == zeros[cp]]
                    assert pairs
                    if p >= 5 or p == d:
                        assert any(sizes[c] == sizes[cp] for c,cp in pairs)
                    # The diagnostic checks every pair with equal multiple count,
                    # not just the pair required by the proof.
                    for X in range(d):
                        vals = {c: mass(d,D,c,k,X) for c in lifts}
                        for c,cp in pairs:
                            assert vals[c] > vals[cp], (p,b,d,k,X,c,cp)
                            tests += 1
    print(f"PASS: {tests} exact same-multiple-count progression comparisons")


if __name__ == '__main__':
    main()
