#!/usr/bin/env python3
"""Independent exact regression for composite-base excess reduction.
Uses reduced primitive forms as a class-number oracle only on the test side.
No external libraries.  All target formulae use integer/modular arithmetic.
"""
from functools import lru_cache
from itertools import combinations
from math import gcd, isqrt, prod


def leg(a, p):
    a %= p
    if not a:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def half_factorial(p):
    return prod(range(1, (p + 1) // 2)) % p


@lru_cache(None)
def class_number(D):
    """All reduced primitive positive definite forms of discriminant -D."""
    assert D >= 7 and D % 8 == 7
    count = 0
    for a in range(1, isqrt(D // 3) + 1):
        for b in range(-a, a + 1):
            if (D + b*b) % (4*a):
                continue
            c = (D + b*b) // (4*a)
            if c < a or ((abs(b) == a or a == c) and b < 0):
                continue
            if gcd(gcd(a, b), c) == 1:
                count += 1
    return count


def semiprime_half_class_mod4(p, q):
    assert p % 8 == 7 and q % 8 == 1
    s = (q - 1) // 4
    chi = leg(p, q)
    z = pow(p, -s, q)
    if chi == -1:
        z = (-z * half_factorial(q)) % q
    assert z in (1, q - 1)
    z = 1 if z == 1 else -1
    return (-int(chi == -1) * leg(half_factorial(p), p) + 1 - z) % 4


def triple_quarter_class_parity(ps):
    assert len(ps) == 3 and prod(ps) % 8 == 7
    neg = [p for p in ps if p % 8 == 7]
    if len(neg) == 1:
        p = neg[0]
        q, r = (x for x in ps if x != p)
        a, b, c = (int(leg(i, j) == -1) for i, j in ((p,q),(p,r),(q,r)))
        return (a*b + a*c + b*c) % 2
    assert len(neg) == 3
    return (1 + sum(all(leg(q, p) == -1 for q in ps if q != p)
                    for p in ps)) % 2


def primes_upto(n):
    return [p for p in range(2, n+1)
            if all(p % d for d in range(2, isqrt(p)+1))]


def test_fundamental():
    ps = primes_upto(299)
    pn = [p for p in ps if p % 8 == 7]
    pp = [q for q in ps if q % 8 == 1]
    two = three = 0
    split_cases = set()
    for p in pn:
        for q in pp:
            h = class_number(p*q)
            z = semiprime_half_class_mod4(p,q)
            assert h % 2 == 0 and h//2 % 4 == z, (p,q,h,z)
            direct_f = sum(leg(r,q)==-1 and r*pow(p,-1,q)%q>q//2
                           for r in range(1,(q+1)//2)) % 2
            assert z == ((class_number(p) if leg(p,q)==-1 else 0)+2*direct_f)%4
            split_cases.add((leg(p,q),z))
            two += 1
    assert split_cases == {(-1,1),(-1,3),(1,0),(1,2)}
    pn = [p for p in pn if p < 150]
    pp = [q for q in pp if q < 150]
    triple_cases = set()
    for ts in [(p,q,r) for p in pn for q,r in combinations(pp,2)] + list(combinations(pn,3)):
        h = class_number(prod(ts))
        z = triple_quarter_class_parity(ts)
        assert h % 4 == 0 and h//4 % 2 == z, (ts,h,z)
        triple_cases.add((sum(p%8==7 for p in ts),z))
        three += 1
    assert triple_cases == {(1,0),(1,1),(3,0),(3,1)}
    print('FUNDAMENTAL_CLASS_RESIDUES_PASS',two,three)


@lru_cache(None)
def factor(n):
    ans = []
    p = 2
    while p*p <= n:
        if n%p == 0:
            e = 0
            while n%p == 0:
                e += 1
                n //= p
            ans.append((p,e))
        p = 3 if p == 2 else p+2
    if n > 1:
        ans.append((n,1))
    return tuple(ans)


def divisors(n):
    out = [1]
    for p,e in factor(n):
        out = [a*p**j for a in out for j in range(e+1)]
    return sorted(out)


@lru_cache(None)
def norm_rows(t):
    """D -> V for the unique positive odd norm pair at exponent t."""
    N = 1 << (t+2)
    rows = {}
    for u in range(1,isqrt(N-1)+1,2):
        f = factor(N-u*u)
        D = prod(p for p,e in f if e%2)
        V = prod(p**(e//2) for p,e in f)
        assert D >= 7 and D%8 == 7 and D not in rows
        assert all(p%8 in (1,7) for p,e in f)
        rows[D] = V
    return rows


def order_rows(t):
    return {D*f*f for D,V in norm_rows(t).items() for f in divisors(V)}


def exact_direct(t):
    exact = order_rows(t).difference(*(order_rows(d) for d in divisors(t) if d<t))
    total = 0
    cells = [0,0,0]
    for m in sorted(exact):
        fm = factor(m)
        D = prod(p for p,e in fm if e%2)
        wD = len(factor(D))
        if wD < 2 or len(fm) > 3:
            continue
        H = class_number(m)
        assert H % (t*2**(len(fm)-1)) == 0
        val = H//t - 2**(len(fm)-1)
        total += val
        cells[0 if wD==2 and len(fm)==2 else 1 if wD==2 else 2] += val
    return total%8,tuple(c%8 for c in cells),len(exact)


def relative_jacobi(D,n):
    if len(factor(n))==2:
        return 1
    (p,_), = factor(n)
    return prod(leg(p,q) for q,e in factor(D))


def exact_formula(t):
    ds = divisors(t)
    assert set(p for p,e in factor(t)) <= {3,5}
    cells = [0,0,0]
    for D,V in norm_rows(t).items():
        ps = tuple(p for p,e in factor(D))
        if len(ps) not in (2,3):
            continue
        h = min(d for d in ds if D in norm_rows(d))
        v0 = dict(factor(norm_rows(h)[D]))
        aa = {p:v0.get(p,0) for p in ps}
        NN = prod(e+1 for e in aa.values())
        if len(ps)==3:
            if h == t:
                cells[2] += 4*NN*(1-triple_quarter_class_parity(ps))
            continue
        p,q = sorted(ps,key=lambda p: p%8,reverse=True)
        K = (h*semiprime_half_class_mod4(p,q))%4
        eta = K%2
        if h == t:
            base = (aa[q]+1)*(int(aa[p]%2==0)*K-aa[p]-1)
            cells[0] += 2*base
        n = t//h
        layer = [(ell,e) for ell,e in factor(V) if ell not in ps and
                 all(norm_rows(d).get(D,1)%ell != 0 for d in ds if d<t)]
        # If n=1 the earlier D does not exist and every unramified factor is rank 1.
        om = sum(e for ell,e in layer)
        J = prod(leg(D,ell)**e for ell,e in layer)
        if n>1:
            assert J == relative_jacobi(D,n),(D,t,h,layer,J)
        cells[1] += 4*NN*(om+eta*int(J==-1))
    return sum(cells)%8,tuple(c%8 for c in cells)


def test_census():
    nall = 0
    for t in (1,3,5,9,15):
        val, cells, num = exact_direct(t)
        val2, cells2 = exact_formula(t)
        assert (val,cells)==(val2,cells2),(t,val,cells,val2,cells2)
        print('EXACT_ORDER_CENSUS',t,num,'composite_excess',val,'layers',cells)
        nall += num
    print('EXACT_ORDER_CENSUS_PASS',nall)


def test_conductor_scalar():
    count=0
    for p in (7,23,31):
        for q in (17,41,73):
            for a in range(12):
                for b in range(12):
                    for K in range(8):
                        R = sum(p**j for j in range(a+1))*sum(q**j for j in range(b+1))
                        N = (a+1)*(b+1)
                        assert (K*R-N-(b+1)*(int(a%2==0)*K-a-1))%4==0
                        for ell in (7,17,23,41):
                            for chi in (-1,1):
                                for e in range(1,5):
                                    for rr in (1,3,5,9):
                                        if (ell-chi)%rr: continue
                                        L = ((ell-chi)//2)*sum(ell**j for j in range(e))
                                        assert L%rr==0
                                        direct = K*R*(L//rr)-N*e
                                        bit = N*e*int(K%2==0 or (ell-chi)%4==0)
                                        assert (direct-bit)%2==0
                                        count+=1
    print('CONDUCTOR_SCALAR_PASS',count)


if __name__=='__main__':
    test_fundamental()
    test_census()
    test_conductor_scalar()
    print('COMPOSITE_EXCESS139_PASS')
