"""Independent exact census of the even-exponent minimum (Agent 20).
Run with the original four_even_cert.b64 beside this file.
No external dependencies; Lucas witnesses establish primality, not PRP tests.
"""
from base64 import b64decode
from gzip import decompress
from itertools import product
from math import gcd, prod
from pathlib import Path
import json

rows, raw_primes = json.loads(decompress(b64decode(
    Path(__file__).with_name('four_even_cert.b64').read_bytes())))
certs = {int(p): record for p, record in raw_primes.items()}
proven = set()
for p in sorted(certs):
    g, factors = certs[p]
    assert p >= 2 and 0 < g < p
    assert len({q for q, e in factors}) == len(factors)
    assert all(q in proven and e > 0 for q, e in factors)
    assert prod(q**e for q, e in factors) == p-1
    assert pow(g, p-1, p) == 1
    assert all(gcd(pow(g, (p-1)//q, p)-1, p) == 1
               for q, _ in factors)
    proven.add(p)
# For any prime divisor ell of p, the order of g modulo ell is p-1,
# hence ell-1 >= p-1. Thus ell=p, which proves p prime.
expected = {(v,s,sign) for v in range(2,71,2)
            for s in range(1,v+1) if v%s == 0 and v//s >= 5 and (v//s)%2
            for sign in (-1,1)}
assert len(rows) == len(expected)
assert {tuple(row[:3]) for row in rows} == expected
hits = []
ndiv = nadj = 0
for v,s,sign,factors in rows:
    a = sign * 3**s
    t = v//s
    R = sum(a**j for j in range(t-1))
    assert len({q for q,e in factors}) == len(factors)
    assert all(q in proven and e > 0 for q,e in factors)
    assert prod(q**e for q,e in factors) == abs(R)
    for exps in product(*(range(e+1) for _,e in factors)):
        d = prod(q**e for (q,_),e in zip(factors,exps))
        for k in (-d,d):
            ndiv += 1
            if R % (k*(a*k-1)):
                continue
            nadj += 1
            B = 1+a*(a-1)*k
            Q = 1+(a-1)*B+(k-1)*B*(B-1)
            D = B*(B-1)*(B-a)
            assert D != 0
            c, rem = divmod(a**t-Q,D)
            if rem == 0:
                hits.append((v,s,a,k,B,c))
                assert a**t == Q+c*D
                r = 3**v
                e = -sign
                orbit = [r,r+e,r+e*a,r+e*B,0]
                assert min(orbit[:-1]) > 0 and len(set(orbit)) == 5
                def f(x):
                    z = e*(x-r)
                    return r+e*(1+(a-1)*z+(k-1)*z*(z-1)+c*z*(z-1)*(z-a))
                assert [f(x) for x in orbit[:-1]] == orbit[1:]
assert (len(rows), len(proven), ndiv, nadj) == (66,63,162044,147)
assert hits == [(70,2,9,-1,-71,-6120783218391142413232521484)]
assert (9**35+10791)%408960 == 0
assert (9**560-1)%45440 == 0
print(f'PASS: {len(rows)} branches, {len(proven)} Lucas primes, {ndiv} signed divisors, {nadj} adjacent passes; {hits}')
