"""Exact small-n regression for log-concavity of Z_n zero-divisor graph independence polynomials.

For each n <= 5000 with at most 20 proper divisor classes, partition nonzero zero-divisors by gcd(x,n)=d.
Two classes d,e are completely joined iff n | d*e. A class is a clique
iff n | d*d; otherwise it is independent. Enumerating independent sets
of classes and multiplying the nonempty class polynomials therefore
computes the full independence polynomial exactly.
"""
from math import comb, gcd


def divisors(n):
    return [d for d in range(2, n) if n % d == 0]


def phi(m):
    return sum(1 for x in range(1, m + 1) if gcd(x, m) == 1)


def conv(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    c[i + j] += x * y
    return c


def independence_polynomial(n):
    ds = divisors(n)
    m = len(ds)
    if m > 20:
        return None

    sizes = [phi(n // d) for d in ds]
    clique = [(d * d) % n == 0 for d in ds]
    factors = []
    for b, is_clique in zip(sizes, clique):
        # Nonempty independent subsets within one gcd class.
        factors.append([0, b] if is_clique else
                       [0] + [comb(b, k) for k in range(1, b + 1)])

    conflicts = [[(ds[i] * ds[j]) % n == 0 for j in range(m)]
                 for i in range(m)]
    total = [1]

    def dfs(i, chosen, poly):
        nonlocal total
        if i == m:
            if len(total) < len(poly):
                total.extend([0] * (len(poly) - len(total)))
            for j, value in enumerate(poly):
                total[j] += value
            return

        # Leave this gcd class empty.
        dfs(i + 1, chosen, poly)

        # Occupy it, provided it has no edge to an occupied class.
        if all(not conflicts[i][j] for j in chosen):
            dfs(i + 1, chosen + [i], conv(poly, factors[i]))

    dfs(0, [], [1])
    while len(total) > 1 and total[-1] == 0:
        total.pop()
    return total


def main():
    checked = 0
    skipped = 0
    counterexamples = []
    for n in range(2, 5001):
        coeffs = independence_polynomial(n)
        if coeffs is None:
            skipped += 1
            continue
        checked += 1
        for k in range(1, len(coeffs) - 1):
            if coeffs[k] * coeffs[k] < coeffs[k - 1] * coeffs[k + 1]:
                counterexamples.append((n, k, coeffs))
                break

    print(f"checked={checked} skipped={skipped} counterexamples={len(counterexamples)}")
    if counterexamples:
        n, k, coeffs = counterexamples[0]
        raise AssertionError(f"non-log-concave at n={n}, k={k}: {coeffs}")


if __name__ == "__main__":
    main()
