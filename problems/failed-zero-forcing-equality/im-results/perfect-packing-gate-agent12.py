"""Exact necessary gate for perfect symmetric Sidon packings in prime order.

No primality library or probabilistic tests. For p=2*k*k+1 prime,
ord_p(4) divides k*k. Composite candidates may safely survive intermediate
necessary tests; exact trial division is used only on the final survivors.
"""
from math import gcd, isqrt

def spf_table(n):
    spf = list(range(n + 1))
    for p in range(2, isqrt(n) + 1):
        if spf[p] == p:
            for x in range(p*p, n + 1, p):
                if spf[x] == x:
                    spf[x] = p
    return spf

def prime_factors(k, spf):
    while k > 1:
        p = spf[k]
        yield p
        while k % p == 0:
            k //= p

def trial_prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))

def gate(k, spf):
    p = 2*k*k + 1
    L = k*k
    if pow(4, L, p) != 1:
        return None
    for a in prime_factors(k, spf):
        while L % a == 0 and pow(4, L//a, p) == 1:
            L //= a
    if L <= 1 or L % 2 == 0 or pow(2, L, p) != p-1:
        return None
    i = (3*pow(4, -1, L)) % L or L
    if i > k or pow(4, i, p) != (-4*k) % p:
        return None
    g = gcd(i, L)
    if k % g:
        return (L, i, None)
    m = L//g
    r = ((k//g)*pow(i//g, -1, m)) % m if m > 1 else 0
    r = r or m
    return (L, i, r if r*i <= k else None)

def census(limit=100000):
    spf = spf_table(limit)
    first, semigroup = [], []
    for k in range(2, limit+1):
        z = gate(k, spf)
        if z is None:
            continue
        L, i, r = z
        first.append((k, L, i))
        if r is not None:
            semigroup.append((k, L, i, r, trial_prime(2*k*k+1)))
    return first, semigroup

def witness19():
    for a in range(1, 19):
        for b in range(1, 19):
            D = sorted({a, -a%19, b, -b%19, (a+b)%19, (-a-b)%19})
            if len(D) != 6 or 0 in D:
                continue
            sums = [(u+v)%19 for i,u in enumerate(D) for v in D[i:] if (u+v)%19]
            if sorted(sums) == list(range(1,19)):
                return D
    raise AssertionError('missing witness')

if __name__ == '__main__':
    import argparse
    p = argparse.ArgumentParser()
    p.add_argument('--limit',type=int,default=100000)
    args = p.parse_args()
    first, survivors = census(args.limit)
    print('first-moment survivors (primality not assumed):',first)
    print('semigroup survivors (last field exact primality):',survivors)
    if args.limit == 100000:
        assert [x[0] for x in survivors if x[-1]] == [3]
    print('explicit 19-vertex symmetric generator set:', witness19())
