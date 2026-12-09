"""Finite regression for the analytic equality theorem; not proof by enumeration."""
from itertools import product, combinations
from collections import Counter

def main():
    cases = checks = 0
    for n in range(5, 12):
        pairs = list(combinations(range(n), 2))
        ranks = sorted(Counter(i+j for i,j in pairs).values(), reverse=True)
        for gaps in product(range(1,4), repeat=n-1):
            a = [0]
            for d in gaps:
                a.append(a[-1]+d)
            counts = sorted(Counter(a[i]+a[j] for i,j in pairs).values(), reverse=True)
            ap = len(set(gaps)) == 1
            p = q = 0
            for k in range(1, 2*n-2):
                p += ranks[k-1]
                q += counts[k-1] if k <= len(counts) else 0
                assert q <= p, (n,gaps,k,p,q)
                if k >= 4:
                    assert (q == p) == ap, (n,gaps,k,p,q)
                    checks += 1
            cases += 1
        print(n, 'PASS', 3**(n-1))
    print('cases', cases, 'N>=4 checks', checks)

if __name__ == '__main__':
    main()
