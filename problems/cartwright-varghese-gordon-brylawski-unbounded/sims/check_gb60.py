"""Exact integer checks for Cartwright--Varghese Definition 17 (no dependencies)."""
from math import prod, isqrt

def prime_table(bound):
    isprime = bytearray(b'\x01')*(bound+1)
    isprime[:2] = b'\x00\x00'
    for i in range(2, isqrt(bound)+1):
        if isprime[i]:
            isprime[i*i::i] = b'\x00' * ((bound-i*i)//i+1)
    return [i for i in range(2,bound+1) if isprime[i]]

def consecutive_primes(start, k):
    upper = start+1000000
    small = prime_table(isqrt(upper))
    ps = []
    for x in range(start | 1, upper+1, 2):
        if all(x%p for p in small if p*p<=x):
            ps.append(x)
            if len(ps)==k:
                return ps
    raise ValueError('interval too short')

def check(ps):
    n = prod(ps)+1
    s = n.bit_length()-1
    bs = [n >> j for j in range(s+1,0,-1)]
    for p in ps:
        seen = {}
        for j,b in enumerate(bs):
            r=b%p
            for rr in (r,(r-1)%p,(r+1)%p):
                for i in seen.get(rr,()):
                    if (i,j) not in ((0,1),(1,2)):
                        return p,i,j
            seen.setdefault(r,[]).append(j)
    return None

if __name__ == '__main__':
    ps=consecutive_primes(12811987,80)
    assert ps[-1]==12813373
    p,i,j=check(ps)
    assert (p,i,j)==(12812123,22,852)
    n=prod(ps)+1
    s=n.bit_length()-1
    assert (s,(n>>(s-i+1))%p,(n>>(s-j+1))%p)==(1888,3873739,3873740)
    print('Example 18 violation:',p,i,j)
    ps=consecutive_primes(10**11,256)
    assert ps[0]==100000000003 and ps[-1]==100000006193
    assert check(ps) is None
    print('Verified 256 consecutive primes:',ps[0],ps[-1])
