"""Exact independent integer checks for the weighted 2-primary star theorem.
No external libraries; run with Python 3.11+.
"""
from math import gcd, prod
from itertools import combinations


def parts(n, cap=None):
    if n == 0:
        yield ()
    else:
        for a in range(min(n, n if cap is None else cap), 0, -1):
            for b in parts(n-a, a):
                yield (a,) + b


def v2(x):
    assert x > 0
    return (x & -x).bit_length()-1


def filters(s, R):
    m = 2**s+1
    C = [0]*(s+1)
    b = 1
    for k in range(1, m+1):
        b = b*(m-k+1)//k
        d = k-1
        if d and d%2 == 0:
            C[v2(d)] += gcd(d,R)*b
    return C


def profile(xs, s):
    return tuple(sum(min(i,a) for a in xs) for i in range(1,s+1))


def main():
    groups = coefficients = 0
    for s in range(1,13):
        C = filters(s,3)
        for i in range(1,s+1):
            r=s-i
            expected = 0 if r==0 else 1 if r==1 else (6 if i==1 else 4) if r==2 else r+1
            assert v2(C[i]) == expected, (s,i,v2(C[i]),expected)
            coefficients += 1
        if s >= 5:
            assert 2*C[s-2]+8<C[s-1] and C[s-2]>64
        for n in (2*s,2*s+1):
            P = [profile(xs,s) for xs in parts(n)]
            S = {sum(c*2**a for c,a in zip(C[1:],p)) for p in P}
            assert len(S)==len(P)==len(set(P)), (s,n)
            groups += len(P)
    # General first-order 2-adic residue, every subset of these six odd primes.
    primes=(3,5,7,11,13,17)
    cases=residues=0
    for size in range(len(primes)+1):
        for subset in combinations(primes,size):
            R=prod(subset)
            for s in range(4,10):
                C=filters(s,R)
                cases += 1
                for i in range(1,s-2):
                    r=s-i
                    target=sum((2**r+ell-1)//(2*ell) for ell in subset if ell%4==3)%2
                    assert C[i]%(2**(r+1))==0
                    assert (C[i]//2**(r+1))%2==target, (subset,s,i)
                    residues += 1
    print(f'PASS: {groups} group types, {coefficients} exact valuations, {cases} general filters, {residues} general residues')

if __name__ == '__main__':
    main()
