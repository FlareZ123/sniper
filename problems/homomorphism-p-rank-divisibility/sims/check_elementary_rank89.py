"""Exact scalar checks and literal small Jordan-wreath homomorphism counts.
Run with Python 3 (standard library only). These are diagnostics, not premises.
"""
from itertools import product
from math import prod


def val(n, p):
    assert n > 0
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    return v


def tri(k):
    return k * (k - 1) // 2


def epi(p, d, k):
    return prod(p**d - p**i for i in range(k))


def gaussian(p, k, j):
    a, b = epi(p, k, j), epi(p, j, j)
    assert a % b == 0
    return a // b


def regular_count(p, d, k, L):
    r = L * p**k
    return sum(gaussian(p, k, j) * epi(p, d, j)
               * p**(r + L*p**(k-j)*(d-j-1))
               for j in range(k+1))


def jordan_count(p, d, r):
    b, a = (r+p-1)//p, r//p
    return p**(r*d) + (p**d-1)*p**(r+(d-1)*b-a)


def jordan_literal(p, r, d):
    # H = V semidirect C_p, with full Jordan blocks and one residual.
    lengths = [p]*(r//p) + ([r%p] if r%p else [])
    vectors = list(product(range(p), repeat=r))
    elems = [(v, a) for v in vectors for a in range(p)]
    zero = ((0,)*r, 0)

    def shift(v):
        u = [0]*r
        start = 0
        for length in lengths:
            for i in range(start, start+length):
                u[i] = (v[i]+(v[i+1] if i+1<start+length else 0))%p
            start += length
        return tuple(u)

    def mul(g, h):
        v, a = g
        w, b = h
        for _ in range(a):
            w = shift(w)
        return tuple((x+y)%p for x,y in zip(v,w)), (a+b)%p

    def powp(g):
        h = zero
        for _ in range(p):
            h = mul(h,g)
        return h

    good = [g for g in elems if powp(g)==zero]
    # A homomorphism from E_d is exactly a commuting d-tuple of these.
    nbr = [{i for i,h in enumerate(good) if mul(g,h)==mul(h,g)}
           for g in good]
    def rec(candidates, left):
        if left==0:
            return 1
        return sum(rec(candidates & nbr[i], left-1) for i in candidates)
    return rec(set(range(len(good))),d)


def main():
    checks = 0
    for p in (2,3,5,7):
        for d in range(2,7):
            c=tri(d)
            # Exact regular-module formula checked against its unique
            # leading valuation whenever the sufficient condition holds.
            for k in range(1,d+1):
                for L in range(1,4):
                    if L*p**k>250:
                        continue
                    r=L*p**k
                    v=val(regular_count(p,d,k,L),p)
                    if L*((p-1)*(d-k)+1)>k-1:
                        assert v==r+L*(d-k-1)+tri(k)
                    if k==2 and d>=3 and L==1:
                        assert v==r+d-2
                    if k==d-1 and d in (2,3):
                        assert v==r+d-2
                    checks+=1
            for r in range(1,min(300,4*p**d)+1):
                L=r//p**d
                lower=r+min(d-2,c-L)
                for t in (1,min(r,p),min(r,p*p),r):
                    for k in range(d+1):
                        n=p**k
                        f=t//n
                        s=(t+n-1)//n
                        exact=r-f+(d-k)*s+tri(k)
                        assert exact>=lower
                        if r<p:
                            assert exact>=r+d-1
                if r>=2 and r<=100:
                    assert val(jordan_count(p,d,r),p)==r+(d-1)*((r+p-1)//p)-r//p
                if L>=c-d+2:
                    assert L+1>=d
                    if d>=4 or r%p**(d-1):
                        # Proper-image lower bound is strict on the large
                        # residue module, including the boundary L.
                        for k in range(d):
                            q=p**k
                            v=r-r//q+(d-k)*((r+q-1)//q)+tri(k)
                            assert v>r-L+c
                checks+=1
    literal=0
    for p,r,d in ((2,2,2),(2,3,2),(2,4,2),(2,3,3),(3,2,2),(3,3,2),(3,4,2)):
        assert jordan_literal(p,r,d)==jordan_count(p,d,r), (p,r,d)
        literal+=1
    print(f'PASS: {checks} exact scalar/regular-count cases; {literal} literal semidirect-product hom counts')

if __name__=='__main__':
    main()
