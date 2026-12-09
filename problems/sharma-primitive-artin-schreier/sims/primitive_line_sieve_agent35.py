"""Exact certificates for the finite part of the uniform primitive-line theorem.
No external packages, numerical logarithms, or probable-prime tests.
"""
from bisect import bisect_right
from math import isqrt, prod, gcd as intgcd, comb
from functools import lru_cache

S = 1 << 40

@lru_cache(None)
def trial_prime(x):
    return x >= 2 and all(x % d for d in range(2, isqrt(x)+1))

P, PP, H = [], [1], [0]
for l in range(2, 200000):
    if trial_prime(l):
        P.append(l); PP.append(PP[-1]*l); H.append(H[-1]+(S+l-1)//l)
        if PP[-1] > 1 << (34*1024): break
assert PP[-1] > 1 << (34*1024)

def interval(n, b):
    r = bisect_right(PP, 1 << (n*(b+1)))-1
    c = b+2+(n-1).bit_length(); d = 1 << (b+1)
    Q_tail = (S*c+d-1)//d
    for k in range(min(r,100)+1):
        D = S-H[r]+H[k]-Q_tail
        if D > 0 and (1 << (b*(n//2-1)))*D > (1 << k)*(D+(n*(1 << b)+r)*S):
            return k
    return None

def factors(x):
    out = []; d = 2
    while d*d <= x:
        if x%d == 0:
            out.append(d)
            while x%d == 0: x //= d
        d += 1 if d == 2 else 2
    if x > 1: out.append(x)
    return out

def recip(a):
    h = [0]
    for l in a: h.append(h[-1]+(S+l-1)//l)
    return h

def precise(p,n,actual=False):
    q = p**n; Q = (q**p-1)//(q-1)
    if actual:
        a = sorted(set(factors(p**(n//2)-1)+factors(p**(n//2)+1)))
    else:
        a = P[:bisect_right(PP,q-1)-1]
    b = []; v = 1; i = 0
    while True:
        i += 1; l = 2*p*i+1
        if not trial_prime(l): continue
        v *= l
        if v > Q: break
        b.append(l)
    h0,h1 = recip(a),recip(b)
    for k in range(len(a)+1):
        for j in range(len(b)+1):
            D = S-h0[-1]+h0[k]-h1[-1]+h1[j]
            r = len(a)+len(b)-k-j; W = 1 << (k+j)
            if D > 0 and p**(n//2)*D > (p-1)*(W*(2*D+max(r-1,0)*S)-D):
                return (k,j)
    return None

CERTS = {
    11898664849: (13,{2:4,3:2,7:1,43:1,274517:1}),
    1169382127: (3,{2:1,3:1,11:1,17717911:1}),
    637265428480297: (5,{2:3,3:3,7:1,11:1,31:1,1235987813:1}),
    1235987813: (2,{2:2,37:1,1889:1,4421:1}),
    17717911: (3,{2:1,3:1,5:1,7:2,17:1,709:1}),
}

@lru_cache(None)
def certified_prime(n):
    if n < 10**7: return trial_prime(n)
    a, f = CERTS[n]
    return (prod(l**e for l,e in f.items()) == n-1
            and all(certified_prime(l) for l in f)
            and pow(a,n-1,n) == 1
            and all(intgcd(pow(a,(n-1)//l,n)-1,n) == 1 for l in f))

# Coefficients of f(Y), low first; distinct primes of p^(6p)-1.
WITNESSES = {
    3: ([2,0,1,2,2,2,1], [2,7,13,19,37,757]),
    5: ([3,1,2,2,2,3,1], [2,3,7,11,31,61,71,181,521,1741,7621]),
    7: ([3,0,4,3,4,4,1], [2,3,19,29,43,113,911,4733,51031,309079,11898664849]),
    11: ([7,3,8,3,5,0,1], [2,3,5,7,19,23,37,67,89,199,661,1453,9439,15797,991651,58367,1806113,1169382127,637265428480297]),
}

def mul(a,b,p,g):
    n = len(g)-1; bits = (n*(p-1)**2).bit_length()+1; mask = (1 << bits)-1
    def enc(a):
        x = 0
        for z in reversed(a): x = (x << bits)|z
        return x
    x = enc(a)*enc(b); c = []
    for _ in range(2*n-1): c.append((x&mask)%p); x >>= bits
    nz = [(i,z) for i,z in enumerate(g[:-1]) if z]
    for j in range(2*n-2,n-1,-1):
        z = c[j]%p
        if z:
            for i,y in nz: c[j-n+i] = (c[j-n+i]-z*y)%p
    return tuple(c[:n])

def power(a,e,p,g):
    n = len(g)-1; out = (1,)+(0,)*(n-1)
    while e:
        if e&1: out = mul(out,a,p,g)
        e >>= 1
        if e: a = mul(a,a,p,g)
    return out

def gcdpoly(a,b,p):
    a,b = list(a),list(b)
    while a and not a[-1]: a.pop()
    while b and not b[-1]: b.pop()
    while b:
        w = pow(b[-1],-1,p)
        while len(a) >= len(b):
            v = a[-1]*w%p; j = len(a)-len(b)
            for i,x in enumerate(b): a[i+j] = (a[i+j]-v*x)%p
            while a and not a[-1]: a.pop()
        a,b = b,a
    return a

def witness(p):
    f, fs = WITNESSES[p]; n = 6*p; M = p**n-1; g = [0]*(n+1)
    for i,a in enumerate(f):
        for k in range(i+1):
            j = i+(p-1)*k; g[j] = (g[j]+a*(-1)**i*comb(i,k))%p
    assert g[-1] == 1 and g[0] != 0
    r = M
    for l in fs:
        assert certified_prime(l) and r%l == 0
        while r%l == 0: r //= l
    assert r == 1
    x = (0,1)+(0,)*(n-2); one = (1,)+(0,)*(n-1)
    assert power(x,M,p,g) == one
    for l in factors(n):
        y = [(a-b)%p for a,b in zip(power(x,p**(n//l),p,g),x)]
        assert len(gcdpoly(g,y,p)) == 1
    for l in fs: assert power(x,M//l,p,g) != one

def run():
    small = [l for l in P if l < 64]
    assert 2**(6*len(small)) < 38**6*prod(small)
    assert 3**852 > (380*36)**96 and 3**29*36**96 > 37**96
    assert 70**10 < 512**7 and 20*(1024+2+6) < 2**1025
    good = 0; exceptions = []
    for n in range(6,36,2):
        for b in range(3,1024):
            if interval(n,b) is None: exceptions.append((n,b))
            else: good += 1
    assert exceptions == [(6,3),(6,4),(6,5),(6,6),(8,3),(8,4),(10,3)]
    print('intervals',good,'exceptional intervals',exceptions)
    pending = []; count = 0
    for n in range(6,36,2):
        candidates = {3,5,7}
        for m,b in exceptions:
            if m == n: candidates.update(p for p in range(1<<b,1<<(b+1)) if trial_prime(p))
        for p in sorted(candidates):
            result = precise(p,n)
            if result is None and (n<=10 or p<=7): result = precise(p,n,True)
            if result is None: pending.append((p,n))
            else: count += 1
    assert pending == [(3,6),(5,6),(7,6),(11,6)]
    print('individual sieve passes',count,'explicit witnesses',pending)
    for p,n in pending: witness(p)
    print('PASS: all four primitive polynomial certificates')

if __name__ == '__main__': run()
