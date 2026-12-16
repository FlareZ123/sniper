"""Exact rank-row identities and diagnostics for sparse shifts (not an asymptotic proof)."""
from collections import Counter
from math import comb
import random

def C(n, r):
    return comb(n, r) if 0 <= r <= n else 0

def check_rows():
    rng = random.Random(420333)
    cells = 0
    for _ in range(12000):
        n = rng.randint(1, 150)
        r = rng.randint(0, n)
        a = rng.randint(1, n+1)
        b0 = rng.randint(0, n+1)
        den = C(n,r)
        lhs = sum(C(n-a-b, r-b) for b in range(b0,n-a+1))
        expected = C(n-a-b0+1,r-b0) if a <= n-r and b0 <= r else 0
        assert lhs == expected
        assert lhs*n**(a-1) <= den*(n-r)**(a-1)
        assert lhs*n**b0 <= den*r**b0
        cells += 1
    return cells

def ud(words):
    words = set(words)
    cur = {v[len(u):] for u in words for v in words if u != v and v.startswith(u)}
    seen = set()
    while cur:
        if '' in cur or cur & words:
            return False
        key = frozenset(cur)
        if key in seen:
            return True
        seen.add(key)
        cur = {v[len(u):] for u in cur for v in words if v.startswith(u)} | {
            u[len(v):] for u in cur for v in words if u.startswith(v)}
    return True

def profile(words):
    return Counter((w.count('a'),w.count('b')) for w in words)

def rank_stock(hist):
    demands = {}
    for (a,b),m in hist.items():
        demands.setdefault(a+b, {})[b] = m
    free = [1]
    for n in range(1,max(demands,default=0)+1):
        free = [x+y for x,y in zip(free+[0],[0]+free)]
        for b,m in demands.get(n,{}).items():
            free[b] -= m
        if min(free)<0:
            return False
    return True

def shift(hist,t,h=None,L=0,beta=0):
    shifted = Counter()
    for (a,b),m in hist.items():
        assert a>=L+t
        shifted[(a-L-t,b+t)] += (2**(beta+t))*m
    if h is not None:
        assert L==0 and beta==0
        shifted[(0,h)] += 1
    return shifted

def weighted(hist):
    W=Counter()
    for (a,b),m in hist.items():
        W[a+b] += 2**a*m
    return W

def check_samples():
    rng = random.Random(420334)
    counts = [0,0,0,0]
    for _ in range(800):
        words=set()
        for _ in range(rng.randint(1,12)):
            a=rng.randint(10,26)
            b=rng.randint(0,40)
            chars=list('a'*a+'b'*b)
            rng.shuffle(chars)
            words.add(''.join(chars))
        h=rng.randint(1,10)
        if not ud(words|{'b'*h}):
            continue
        orig=profile(words)
        for t in (1,2):
            sh=shift(orig,t,h)
            target=orig.copy();target[(0,h)]+=1
            assert weighted(sh)==weighted(target)
            counts[0]+=1
            if rank_stock(sh):
                counts[1]+=1
                N=max(a+b for a,b in sh)+1
                sh[(N,0)]+=1
                assert rank_stock(sh)
            L=rng.randint(1,4); beta=rng.randint(0,L)
            suf=shift(orig,t,L=L,beta=beta)
            actual=Counter({(a+L-beta,b+beta):m for (a,b),m in suf.items()})
            assert weighted(actual)==weighted(orig)
            counts[2]+=1
            counts[3]+=rank_stock(suf)
    return counts

if __name__=='__main__':
    print('Exact row-line identities and both power bounds:',check_rows())
    a,b,c,d=check_samples()
    print('Small-instance shift diagnostics below proved cutoffs:',b,'/',a,'with pure-b and literal long pure-a marker; localized',d,'/',c)
