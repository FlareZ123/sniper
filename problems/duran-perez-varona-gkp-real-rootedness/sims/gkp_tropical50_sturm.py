"""Exact integer Sturm replay for the two-adjacent-missing-sample example.

Standard library only.  The scaled W_eta(T)1 is evolved with the exact
GKP recurrence, and primitive positive-scaled pseudo-remainders give a
Sturm chain.  The computation is finite evidence for the asymptotic
theorem, not its proof.
"""
import argparse
from math import gcd


def primitive(p):
    while p and p[-1] == 0:
        p.pop()
    if not p:
        return p
    g = gcd(*p)
    return [v // g for v in p]


def coefficients(k, m):
    # beta=gamma=2, eta=2**(-k).  Scale by a positive common denominator.
    d = 2 ** (3*k + 1)
    e = d // 2**k
    e3 = d // 2**(3*k)
    a = primitive([8*d-2*e-e3, -16*d+2*e+2*e3, 24*d])
    for _ in range(m):
        a = primitive([
            (2+2*i)*((a[i] if i < len(a) else 0) +
                      (a[i-1] if i else 0))
            for i in range(len(a)+1)
        ])
    return a


def remainder(a, b):
    # Every multiplication is by abs(lc(b)) > 0, and every primitive
    # reduction divides by a positive gcd; hence this final vector is
    # a positive scalar multiple of the ordinary rational remainder.
    r = list(a)
    s = 1 if b[-1] > 0 else -1
    scale = abs(b[-1])
    while r and len(r) >= len(b):
        shift = len(r)-len(b)
        c = s*r[-1]
        r = [scale*v for v in r]
        for j, v in enumerate(b):
            r[shift+j] -= c*v
        r = primitive(r)
    return r


def variations(signs):
    return sum(a != b for a, b in zip(signs, signs[1:]))


def count_nonreal(a):
    assert a and len(a) >= 2
    b = primitive([i*a[i] for i in range(1, len(a))])
    chain = [a, b]
    while b:
        r = remainder(a, b)
        if not r:
            break
        a, b = b, [-v for v in r]
        chain.append(b)
    assert len(chain[-1]) == 1, "Polynomial not squarefree"
    signs_plus = [p[-1] > 0 for p in chain]
    signs_minus = [(p[-1] > 0) != ((len(p)-1) % 2 == 1) for p in chain]
    real = variations(signs_minus)-variations(signs_plus)
    return len(chain[0])-1-real


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-k", type=int, default=16)
    args = parser.parse_args()
    for k in range(1, args.max_k+1):
        m0 = 3*k+10
        a = count_nonreal(coefficients(k, m0))
        b = count_nonreal(coefficients(k, m0+1))
        assert (a, b) == (2, 0), (k, m0, a, b)
        print(f"k={k:2d} m={m0:3d},{m0+1:3d} nonreal={a},{b}", flush=True)
    print("PASS exact squarefree Sturm counts")


if __name__ == "__main__":
    main()
