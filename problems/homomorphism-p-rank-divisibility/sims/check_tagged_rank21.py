"""Exact diagnostics for the independent-character tag construction.
The subset formula is proved analytically; the small GL enumeration is independent.
"""
from itertools import product, combinations
from math import prod


def vp(n, p):
    assert n > 0
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def gl_order(p, d):
    return prod(p**d-p**i for i in range(d))


def fixed_chars_count(p, d, j):
    return p**(j*(d-j))*gl_order(p, d-j)


def tagged_sum(p, d, primes):
    return sum(fixed_chars_count(p,d,j)*prod(q-1 for q in S)
               for j in range(len(primes)+1) for S in combinations(primes,j))


def rank2(rows):
    piv = {}
    for r in rows:
        while r:
            h=r.bit_length()-1
            if h in piv:r ^= piv[h]
            else:piv[h]=r;break
    return len(piv)


def literal_gl2(d, primes):
    out = 0
    count = 0
    for rows in product(range(1,2**d),repeat=d):
        if rank2(rows)!=d:continue
        count += 1
        out += prod(q for i,q in enumerate(primes) if rows[i] == 1<<i)
    assert count == gl_order(2,d)
    return out


def isprime(q):
    return q >= 2 and all(q % j for j in range(2,int(q**0.5)+1))


def tags(p,k):
    out=[]
    q=1+p
    while len(out)<k:
        if isprime(q):out.append(q)
        q += p*p
    return out


def main():
    checks = 0
    for p in (2,3,5,7,11):
        for d in range(4,11):
            c=d*(d-1)//2
            for k in range(4,d+1):
                primes=tags(p,k)
                b=c-k*(k-1)//2+k
                assert all(vp(q-1,p)==1 for q in primes)
                assert vp(tagged_sum(p,d,primes),p)==b<c
                assert all(vp(fixed_chars_count(p,d,j),p)+j>b for j in range(k))
                checks += 1
    primes=[3,7,11,19]
    small=literal_gl2(4,primes)
    assert small==tagged_sum(2,4,primes)
    A=prod(primes)*small
    assert vp(A,2)==4
    print('GL(4,2) literal',gl_order(2,4),'tagged sum',small,'end count',A,'valuation',vp(A,2))
    print('subset valuation cases',checks,'PASS')


if __name__ == '__main__':
    main()
