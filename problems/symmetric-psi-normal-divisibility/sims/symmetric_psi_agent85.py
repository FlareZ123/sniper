#!/usr/bin/env python3
"""Independent exact sanity checks for the all-n symmetric psi proof.
No extrapolation from the finite checks is used by the theorem."""
from collections import Counter
from itertools import permutations
from math import factorial, lcm, prod


def partitions(n, k=1):
    if n == 0:
        yield ()
    for first in range(k, n+1):
        for tail in partitions(n-first, first):
            yield (first,)+tail


def cycle_sum(n):
    ev = od = weighted = 0
    for p in partitions(n):
        den = prod(k**a * factorial(a) for k,a in Counter(p).items())
        q, r = divmod(factorial(n), den)
        assert r == 0
        o = lcm(*p)
        if (n-len(p)) % 2:
            od += q*o
        else:
            ev += q*o
        weighted += q*prod(p)
    return ev, od, weighted


def literal(n):
    ev = od = weighted = 0
    for sigma in permutations(range(n)):
        seen=set(); lengths=[]
        for i in range(n):
            if i in seen: continue
            k=0; j=i
            while j not in seen:
                seen.add(j); k+=1; j=sigma[j]
            lengths.append(k)
        o=lcm(*lengths)
        if (n-len(lengths)) % 2: od+=o
        else: ev+=o
        weighted+=prod(lengths)
    return ev,od,weighted


def main():
    E=[1,1]; O=[0,0]; B=[1,1]
    for n in range(2,1001):
        E.append(E[-1]+(n-1)*O[-2])
        O.append(O[-1]+(n-1)*E[-2])
        B.append((2*n-1)*B[-1]-(n-1)*(n-2)*B[-2])
        assert E[n] % (1 << (n//4)) == O[n] % (1 << (n//4)) == 0
        if n>=33: assert 6*B[n]<=7*n*B[n-1]
        if n>=8: assert 4*B[n]<n*factorial(n)*(1 << (n//4+1))
    small=[(7,6),(31,36),(211,260),(1411,1860),(12601,18732)]
    for n in range(0,51):
        a,b,w=cycle_sum(n)
        assert w==B[n] and a%2==1
        assert b % (1 << (n//4+1)) == 0
        if n>=3: assert b%a != 0
        if n>=8: assert 4*a>=n*factorial(n)
        if 3<=n<=7: assert (a,b)==small[n-3]
        if n<=8: assert (a,b,w)==literal(n)
    print('PASS: 1001 recurrence degrees, 51 exact cycle-type sums, 9 literal permutation censuses; small cases',small)


if __name__=='__main__': main()
