"""Exact certificates for fixed smaller shore s=14,...,24.
No external libraries. Run with the adjacent primes JSON file.
"""
from functools import cache
from math import comb, factorial, gcd, isqrt, prod
import json
from pathlib import Path

DATA = json.loads(Path(__file__).with_name('fixed_shore1_primes.json').read_text())

@cache
def prime(p):
    assert p >= 2
    if p < 100000:
        assert all(p % d for d in range(2, isqrt(p)+1)), p
        return True
    fs, ws = DATA['primes'][str(p)]
    qs = sorted(set(fs))
    assert prod(fs) == p-1 and len(ws) == len(qs)
    for q,a in zip(qs,ws):
        assert q < p and prime(q)
        assert pow(a,p-1,p) == 1 and gcd(pow(a,(p-1)//q,p)-1,p) == 1
    return True

@cache
def stir(n,k):
    if n == 0: return int(k == 0)
    if not 1 <= k <= n: return 0
    return k*stir(n-1,k) + stir(n-1,k-1)

@cache
def coeff(s):
    return tuple((-1)**(u-1)*factorial(u-1)*stir(s,u) for u in range(1,s+1))

def a(s,j,mod=None):
    if mod is None:
        return sum(c*u**(s+j) for u,c in enumerate(coeff(s),1))
    return sum(c*pow(u,s+j,mod) for u,c in enumerate(coeff(s),1)) % mod

@cache
def chrom(s,t):
    return (-1)**t * a(s,t-s)

# P_{a,b}(z) enumerates valid partitions, weighting each connected block
# by its linear chromatic coefficient and one factor of z. All arithmetic
# is modulo q. The empty partition has weight 1. R = P/z.
def polynomial(s,t,j,q):
    @cache
    def P(a,b):
        if a == b == 0: return (1,)
        if a == 0 or b == 0: return (0,)
        out = [0]*(min(a,b)+1)
        for u in range(1,a+1):
            for v in range(1,b+1):
                if (u-v)%j: continue
                w = comb(a-1,u-1)*comb(b,v)*chrom(u,v) % q
                for d,c in enumerate(P(a-u,b-v)):
                    if c: out[d+1] = (out[d+1]+w*c)%q
        return tuple(out)
    return P(s,t)[1:]

def evaluate(cs,x,q):
    z=0
    for c in reversed(cs): z=(c+x*z)%q
    return z

def main():
    bad=[]
    for s in range(14,25):
        fs=DATA['factors'][str(s)]
        assert prod(fs)==abs(a(s,1))
        for p in sorted(set(fs)):
            assert prime(p)
            if a(s,p,p*p)==0:
                # E modulo p^3 is A(p^2) modulo p^3.
                r=a(s,p*p,p**3)
                assert r and r%(p*p)==0,(s,p,r)
                bad.append((s,p,r))
    assert bad==[(14,7,49),(14,17,289),(19,5,100)],bad
    print('factorization + prime certificates + p^2 tests PASS')
    for s,p,r in bad:
        q=23 if (s,p)==(14,17) else 2
        cs=polynomial(s,s+p,p,q)
        vals=[evaluate(cs,h,q) for h in range(q)]
        assert all(vals),(s,p,q,vals)
        print(f's={s}, j={p}, E mod p^3={r}, q={q}, coeffs={cs}, values={vals}')
    print('ALL s=14..24 PASS, all admissible group orders; all prime powers.')
    print('Certified distinct primes (including recursive factors):',prime.cache_info().currsize)

if __name__=='__main__': main()
