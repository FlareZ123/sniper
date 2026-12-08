"""Exact certificate check; Python 3 standard library only.
Run from any directory. The companion JSON records complete factorization
of |A-1| and recursively certified primes, with witnessed quadratic roots.
"""
import base64
import gzip
import json
from math import gcd, prod
from pathlib import Path

F = lambda k: k*k-k-8
D = json.loads(gzip.decompress(base64.b64decode(Path(__file__).with_name('quotient_nine67.json.gz.b64').read_text())))
P = {int(p): record for p, record in D['primes'].items()}
checked = set()

def check_factors(n, fs):
    assert all(1 < p <= n and e > 0 for p,e in fs)
    assert len({p for p,e in fs}) == len(fs)
    assert prod(p**e for p,e in fs) == n
    for p,e in fs:
        check_prime(p)

def check_prime(p):
    if p in checked:
        return
    a, fs, roots = P[p]
    if p == 2:
        assert (a,fs,roots) == (0,[],[0,1])
    else:
        assert p > 2 and p % 2 == 1 and 1 < a < p
        check_factors(p-1, fs) # recursive arguments strictly decrease
        assert pow(a,p-1,p) == 1
        assert all(gcd(pow(a,(p-1)//r,p)-1,p) == 1 for r,e in fs)
        # The full order p-1 forces phi(p) >= p-1, hence p prime.
        assert len(set(roots)) == len(roots)
        assert all(0 <= r < p and F(r)%p == 0 for r in roots)
        if p in (3,11):
            assert len(roots) == 1
        else:
            chi = pow(33,(p-1)//2,p)
            assert chi in (1,p-1)
            assert len(roots) == (2 if chi == 1 else 0)
    checked.add(p)

def roots_power(p,e):
    roots = P[p][2][:]
    mod = p
    for _ in range(1,e):
        lifts = []
        for r in roots:
            assert F(r)%mod == 0
            derivative = (2*r-1)%p
            if derivative:
                t = -(F(r)//mod)*pow(derivative,-1,p)%p
                lifts.append(r+t*mod)
            else:
                assert p in (3,11)
                lifts.extend(r+t*mod for t in range(p) if F(r+t*mod)%(p*mod)==0)
        roots = lifts
        mod *= p
    return roots, mod

def residues(fs):
    roots, mod = [0], 1
    for p,e in fs:
        new, M = roots_power(p,e)
        inv = pow(mod,-1,M)
        roots = [r+mod*((s-r)*inv%M) for r in roots for s in new]
        mod *= M
    return roots,mod

assert [a for a,fs in D['branches']] == [sign*3**s for s in range(1,38) for sign in (1,-1)]
assert 3**37 < 10**18 <= 3**38
stats = [0,0,0,0,0,0]  # branches, nonempty CRT, k candidates, adjacent, simultaneous, hits
for a,fs in D['branches']:
    x,q=abs(a),a-1
    check_factors(abs(q),fs)
    roots,mod = residues(fs)
    assert mod == abs(q) and len(roots)==len(set(roots))
    stats[0] += 1
    stats[1] += bool(roots)
    R8,R9 = sum(a**i for i in range(8)),sum(a**i for i in range(9))
    for r in roots:
        for k in range(r or mod,2*x,mod):
            assert F(k)%q == 0
            stats[2]+=1
            B=1+a*q*k
            d=k*(a*k-1)
            if R8%d: continue
            stats[3]+=1
            if R9%B: continue
            stats[4]+=1
            L=R8//d
            print('simultaneous:',a,k,B,L,'remainder',(L-1-q*(k-1))%(abs(q*B)))
            if (L-1-q*(k-1))%(q*B): continue
            stats[5]+=1
            raise AssertionError((a,k))
assert checked==set(P)
assert stats == [74,8,69,4,1,0],stats
print('certified primes',len(checked),'counts',stats,'PASS')
