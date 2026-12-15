#!/usr/bin/env python3
"""Exact finite diagnostics for the edge-anchor first-defect theorem (A115).
No finite search is used as the proof of its unbounded assertions.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
import random

def sp(C):
    C = frozenset(C)
    todo = [v[len(u):] for u in C for v in C if u != v and v.startswith(u)]
    seen = set()
    while todo:
        s = todo.pop()
        if not s or s in C:
            return False
        if s in seen:
            continue
        seen.add(s)
        for w in C:
            if s.startswith(w):
                todo.append(s[len(w):])
            if w.startswith(s):
                todo.append(w[len(s):])
    return True

def universe(K):
    for k in range(1, K+1):
        for b in (1, 2):
            for I in combinations(range(k), b):
                w = ''.join('b' if i in I else 'a' for i in range(k))
                if w not in ('b', 'bb'):
                    yield w

def cores(s, b):
    if s == 1:
        if b == 0:
            yield 'a'
        return
    for gaps in combinations_with_replacement(range(s-1), b):
        c = Counter(gaps)
        yield ''.join('a'+'b'*c[j] for j in range(s-1))+'a'

def realizations(C, u):
    """Count lists of positive-a endpoints, singleton b allowed internally.
    Exterior b-runs are exactly the endpoints' literal exteriors (<=2).
    """
    ans = 0
    for l in range(3):
        for r in range(3):
            w = 'b'*l+u+'b'*r
            @lru_cache(None)
            def dp(i):
                if i == len(w):
                    return 1
                return sum(dp(i+len(v)) for v in C if w.startswith(v, i)
                           and (i != 0 or 'a' in v)
                           and (i+len(v) != len(w) or 'a' in v))
            ans += dp(0)
    return ans

def audit(C):
    C = tuple(sorted(C))
    assert 'b' in C
    assert sp(C)
    d = Counter(w.count('a') for w in C if w.count('b') == 1)
    v = Counter(w.count('a') for w in C if w.count('b') == 2)
    f = []
    H = 0
    for s in range(max(map(len, C))+3):
        H += 1-d[s]
        f.append(H-v[s])
    e = next(s for s,x in enumerate(f) if x)
    h = f[e]
    assert e >= 1 and h > 0
    assert (d[1],v[1]) in ((0,0),(1,0),(0,1))
    assert (e==1) == (d[1]+v[1]==0)
    missing = []
    for s in range(1, e+2):
        row = []
        for b in range(4):
            absent = []
            for u in cores(s,b):
                n = realizations(C,u)
                assert n <= 1, (C,u,n)
                if n == 0:
                    absent.append(u)
            row.append(absent)
        if s < e:
            assert not any(row), (C,e,s,row)
        if s >= e:
            missing.append(row)
    a,b = missing
    U = sum(map(len,a)); V = sum(map(len,b))
    assert U == h
    u0,u1,u2=map(len,a[:3])
    assert f[e+1] == V-2*h-d[1]*(3*u0+2*u1+u2)-v[1]*(2*u0+u1)
    images = []
    for u in a[0]:
        images += ['abbb'+u,u+'bbba']
    if 'bba' in C or 'ba' in C:
        images += ['abb'+u for u in a[1]]
    elif 'abb' in C or 'ab' in C:
        images += [u+'bba' for u in a[1]]
    images = set(images)
    assert all(w in b[3] for w in images), (C,a,b,images)
    if e==1:
        bound=-h
    elif 'bba' in C or 'abb' in C:
        assert len(images)==2*u0+u1
        bound=-2*h
    else:
        bound=-3*h
    assert f[e+1] >= bound
    return e, h, f[e+1]-bound, len(images)

def exhaustive(K=4):
    # Reversal symmetry: enumerate bba and b; abb is its mirror.
    U = [w for w in universe(K) if w != 'bba']
    out = []
    def walk(i,C):
        if i == len(U):
            out.append(audit(C))
            return
        walk(i+1,C)
        D = C+[U[i]]
        if sp(D):
            walk(i+1,D)
    walk(0,['b','bba'])
    return out

def random_codes(N=600):
    rng = random.Random(115)
    out = []
    for j in range(N):
        K = 5+j%6
        anchor = ('bba','abb','ba','ab','bab',None)[j%6]
        U = [w for w in universe(K) if w != anchor]
        rng.shuffle(U)
        C = ['b']+([anchor] if anchor else [])
        for w in U[:rng.randrange(1,min(35,len(U))+1)]:
            if sp(C+[w]):
                C.append(w)
        out.append(audit(C))
    # Saturated large-e canonical head: b, a^i b a^(s-i) b (i=1..s),
    # for s<h (every word starts a); the shortest is abb.
    for e in range(2,13):
        C=['b']+['a'*i+'b'+'a'*(s-i)+'b' for s in range(1,e) for i in range(1,s+1)]
        out.append(audit(C))
        out.append(audit([w[::-1] for w in C]))
    return out

def collisions_and_family():
    for N in range(2,129):
        u='ab'+'a'*(N-1)
        v='a'*(N-1)+'ba'
        assert 'bab'+v+'b' == 'b'+u+'bab'
        assert not sp({'b','bab',u,v})
    for e in range(6,129):
        K=e+4; N=K-1
        d={0:1,N:N}; v={s:s for s in range(e)}
        v.update({e:e-4,e+1:e+13,e+2:e-6})
        def f(s): return s+1-sum(x for j,x in d.items() if j<=s)-v.get(s,0)
        assert all(f(s)==0 for s in range(e))
        assert f(e)==4 and f(e+1)==-12 < -2*f(e)
        W=sum(n*2**s*3**(K-s-b) for b,dd in ((1,d),(2,v)) for s,n in dd.items())
        assert 4*(3**K-W)==3*2**K

def main():
    E=exhaustive(); R=random_codes(); collisions_and_family()
    print('exhaustive',len(E),'seeded and structured',len(R),
          'largest first deficit',max(x[0] for x in E+R),
          'minimum margin over proved bound',min(x[2] for x in E+R),
          'nonempty injections',sum(x[3]>0 for x in E+R))
    print('PASS: exact core-count identity, propagation, collisions, and scalar family arithmetic')
if __name__=='__main__':
    main()
