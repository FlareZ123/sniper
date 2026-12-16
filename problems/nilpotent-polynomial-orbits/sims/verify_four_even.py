"""Director: exact even-exponent census; Python standard library only."""
import base64, gzip, json
from functools import lru_cache
from itertools import product
from math import gcd, prod
from pathlib import Path

rows, cert = json.loads(gzip.decompress(base64.b64decode(
    Path(__file__).with_name('four_even_cert.b64').read_text())))
cert = {int(p): record for p, record in cert.items()}

@lru_cache(None)
def prime(p):
    assert p >= 2
    a, fs = cert[p]
    assert 1 <= a < p
    factorization(p-1, fs)
    assert pow(a,p-1,p) == 1
    assert all(gcd(pow(a,(p-1)//q,p)-1,p) == 1 for q,_ in fs)
    # The order of a is p-1, hence phi(p) >= p-1: p is prime.
    return True

def factorization(n, fs):
    assert n >= 1
    assert len({q for q,e in fs}) == len(fs)
    assert all(2 <= q <= n and e >= 1 and prime(q) for q,e in fs)
    assert prod(q**e for q,e in fs) == n

def divisors(fs):
    for exps in product(*(range(e+1) for _,e in fs)):
        yield prod(q**i for (q,_),i in zip(fs,exps))

expected = [(v,s,sign) for v in range(2,71,2)
            for s in range(2,v,2) if v%s==0 and v//s>=5 and (v//s)%2
            for sign in (1,-1)]
assert [tuple(row[:3]) for row in rows] == expected
hits=[]
ntests=npass=0
for v,s,sign,fs in rows:
    a=sign*3**s
    t=v//s
    R=(a**(t-1)-1)//(a-1)
    factorization(abs(R),fs)
    for ka in divisors(fs):
        for k in (ka,-ka):
            ntests+=1
            if R%(k*(a*k-1)):continue
            npass+=1
            b=1+a*(a-1)*k
            q=1+(a-1)*b+(k-1)*b*(b-1)
            m=b*(b-1)*(b-a)
            assert m!=0
            if (a**t-q)%m:continue
            c=(a**t-q)//m
            e=-sign
            orbit=[3**v,3**v+e,3**v+e*a,3**v+e*b,0]
            if min(orbit[:-1])<=0 or len(set(orbit))!=5:continue
            def f(x):
                z=e*(x-3**v)
                return 3**v+e*(1+(a-1)*z+(k-1)*z*(z-1)+c*z*(z-1)*(z-a))
            assert all(f(x)==y for x,y in zip(orbit,orbit[1:]))
            hits.append((v,s,a,k,b,c))
assert hits==[(70,2,9,-1,-71,-6120783218391142413232521484)]
assert prime.cache_info().currsize==len(cert)
assert pow(9,35,408960)==(-10791)%408960
assert 408960==9*45440 and (-10791)%9==0 and pow(9,560,45440)==1
print('branches',len(rows),'certified primes',len(cert),'signed divisor tests',ntests,'adjacent factor passes',npass)
print('unique hit',hits[0])
