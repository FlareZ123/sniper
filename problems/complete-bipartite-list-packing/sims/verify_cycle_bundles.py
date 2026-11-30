#!/usr/bin/env python3
"""Check exact terminal arithmetic and minority-row selection."""
from fractions import Fraction


def comps(n, k):
    if k == 1:
        if n >= 1:
            yield (n,)
        return
    for a in range(1, n-k+2):
        for b in comps(n-a, k-1):
            yield (a,) + b


def check(a, d):
    k = len(a)
    plus = {i for i in range(k) if a[i] <= a[i-1]}
    minus = set(range(k)) - plus
    if len(plus) < 2 or len(minus) < 2:
        for i in sorted(plus):
            if a[i] == a[i-1] and len(plus) > 2 and len(minus) < 2:
                plus.remove(i)
                minus.add(i)
    if len(plus) >= 2 and len(minus) >= 2:
        p = sorted(plus)[:2]
        q = sorted(minus)[:2]
        m1 = min(min(a[i], a[i-1]) for i in p)
        m2 = min(min(a[i], a[i-1]) for i in q)
        assert Fraction(1,d-2*m1+1) + Fraction(1,d-2*m2+1) <= 1
    else:
        chosen = plus if len(plus) >= 2 else minus
        i = next(i for i in chosen if (i+1)%k in chosen)
        j = (i+1)%k
        m = min(a[i-1], a[i], a[j])
        x = Fraction(min(a[i],a[i-1]), max(a[i],a[i-1])) * Fraction(min(a[j],a[i]),max(a[j],a[i]))
        assert x == Fraction(m,max(a[i-1],a[i],a[j]))
        q = Fraction(1,d-2*m+1)
        assert q + 1 - x*(1-q) <= 1


def main():
    count=0
    for n in range(3,20):
        for k in range(3,min(n,8)+1):
            for a in comps(n,k):
                check(a,n+1)
                count+=1
    print(f'PASS: {count} ordered cycle multiplicity vectors')


if __name__ == '__main__':
    main()
