#!/usr/bin/env python3
"""Independent exact replay for the weighted record real-rootedness theorem."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations


def posets(n):
    pairs = list(combinations(range(n), 2))
    for mask in range(1 << len(pairs)):
        down = [1 << i for i in range(n)]
        for k, (i, j) in enumerate(pairs):
            if mask >> k & 1:
                down[j] |= 1 << i
        if all(down[i] & ~down[j] == 0 for i, j in pairs if down[j] >> i & 1):
            yield down


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def distribution(down, rates):
    """Condition on first clock; delete its principal upper set."""
    n = len(down)
    up = [sum(1 << j for j in range(n) if down[j] >> i & 1) for i in range(n)]
    rates = tuple(map(Q, rates))
    @lru_cache(None)
    def f(mask):
        if not mask:
            return (Q(1),)
        total = sum(rates[i] for i in bits(mask))
        ans = [Q(0)] * (mask.bit_count() + 1)
        for i in bits(mask):
            h = f(mask & ~up[i])
            for k, c in enumerate(h):
                ans[k+1] += rates[i] / total * c
        return tuple(ans)
    return f((1 << n) - 1)


def product_bernoulli(probs):
    a = [Q(1)]
    for p in probs:
        b = [Q(0)] * (len(a)+1)
        for k, c in enumerate(a):
            b[k] += c*(1-p)
            b[k+1] += c*p
        a = b
    return tuple(a)


def evaluate(poly, x):
    ans = Q(0)
    for c in reversed(poly):
        ans = ans*x+c
    return ans


def main():
    counts = dict(posets=0, forest=0, crossing=0, separated=0, equalized=0, matching=0)
    for n in range(1, 6):
        for down in posets(n):
            counts['posets'] += 1
            mins = [i for i in range(n) if down[i] == 1 << i]
            non = [i for i in range(n) if i not in mins]
            m, d = len(mins), len(non)
            cross = [(i,j) for i,j in combinations(range(n),2)
                     if not (down[j] >> i & 1) and not (down[i] >> j & 1) and down[i] & down[j]]
            if not cross:
                rates = [i+1 for i in range(n)]
                p = [Q(rates[i],sum(rates[j] for j in bits(down[i]))) for i in range(n)]
                assert distribution(down,rates) == product_bernoulli(p)
                counts['forest'] += 1
            else:
                i,j = cross[0]
                z = next(k for k in mins if down[i] & down[j] & (1 << k))
                B = 100*n*n
                rates = [B if k in mins else 1 for k in range(n)]
                rates[z] = B*B
                rates[i] = rates[j] = 2*B*B
                a = distribution(down,rates)[m:]
                assert a[1]**2 < a[0]*a[2]
                counts['crossing'] += 1
                rates = []
                for k in range(n):
                    rates.append(sum(rates[l] for l in bits(down[k] & ~(1 << k))) or 1)
                a = distribution(down,rates)[m:]
                mean = sum(k*p for k,p in enumerate(a))
                var = sum((k-mean)**2*p for k,p in enumerate(a))
                assert mean == Q(d,2) and var > Q(d,4)
                counts['equalized'] += 1
            if d:
                B = 4*d*n**(2*d)
                rates = [B**(2*d)]*n
                for l,k in enumerate(non,1):
                    rates[k] = B**(2*(d-l))
                a = distribution(down,rates)[m:]
                assert len(a) == d+1
                assert all((-1)**k*evaluate(a,1-B**(2*k+1)) > 0 for k in range(d+1))
                counts['separated'] += 1
            deg = [0]*n
            for i,j in cross:
                deg[i] += 1
                deg[j] += 1
            if max(deg,default=0) <= 1:
                # Independently check the component factorization for unit rates.
                a = [Q(1)]
                blocks = [[i,j] for i,j in cross] + [[i] for i in range(n) if not deg[i]]
                for block in blocks:
                    i = block[0]
                    p = Q(1,down[i].bit_count())
                    if len(block)==1:
                        b = [1-p,p]
                    else:
                        j = block[1]
                        A,B,C = down[i].bit_count(),down[j].bit_count(),(down[i]&down[j]).bit_count()
                        q = Q(1,B)
                        joint = p*q+Q(C,A*B*(A+B-C))
                        b = [1-p-q+joint,p+q-2*joint,joint]
                        assert ((b[1]**2-4*b[0]*b[2])>=0) == ((A-B)**2*(A+B-C)>=4*A*B*C)
                    out=[Q(0)]*(len(a)+len(b)-1)
                    for i0,x in enumerate(a):
                        for j0,y in enumerate(b): out[i0+j0] += x*y
                    a=out
                assert tuple(a)==distribution(down,[1]*n)
                counts['matching'] += 1
    # Six-vertex height-two nonforest with a real-rooted unit-rate count.
    down = [1,2,4,8,1|16,1|2|4|8|32]
    a = distribution(down,[1]*6)[4:]
    assert len(a)==3 and a[1]**2>4*a[0]*a[2]
    # Complete height-two: beta-binomial formula, with arbitrary lower weights.
    for h in range(1,4):
        for t in range(2,5):
            down = [1<<i for i in range(h)] + [((1<<h)-1)|(1<<j) for j in range(h,h+t)]
            for b in (1,2,5,10):
                w = list(range(1,h+1)) + [b]*t
                a = distribution(down,w)[h:]
                beta = Q(sum(w[:h]),b)
                assert all(a[k+1]*(t-k-1+beta)==a[k]*(t-k) for k in range(t))
                assert all((a[k]**2>=a[k-1]*a[k+1])==(beta>=1) for k in range(1,t))
    print(counts)
    print('36 beta-binomial parameter systems passed; all exact rational tests passed.')


if __name__ == '__main__':
    main()
