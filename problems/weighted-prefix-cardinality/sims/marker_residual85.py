"""Exact compressed pure-marker residual graph and quadratic-delay diagnostics.
Depends only on the companion marker_endpoint85.py and Python stdlib.
"""
from collections import deque
from heapq import heappush, heappop
from itertools import product
from random import Random
from fractions import Fraction
from marker_endpoint85 import ud, runs, diffs


def reach(adj, seeds):
    seen = set(seeds)
    q = list(seen)
    for r in q:
        for s in adj[r]:
            if s not in seen:
                seen.add(s)
                q.append(s)
    return seen


def build(C):
    C = tuple(set(C))
    assert all('b' in w for w in C)
    K = max(map(len, C), default=0)
    I = {runs(w)[0] for w in C}
    J = {runs(w)[-1] for w in C}
    im, jm = max(I, default=0), max(J, default=0)
    states = {w[k:] for w in C for k in range(1, len(w))}
    states |= {'a'*i for i in range(1, im+1)} | {''}
    starts = {v[len(u):] for u in C for v in C if u != v and v.startswith(u)}
    adj = {r: ({r[len(w):] for w in C if r.startswith(w)} |
               {w[len(r):] for w in C if w.startswith(r)}) for r in states if r}
    adj[''] = set()
    assert all(s in states for vals in adj.values() for s in vals)
    return K, im, jm, I, J, starts, adj


def compress(C):
    K, im, jm, I, J, starts, adj = build(C)
    pure = lambda S: {len(r) for r in S if r and r == 'a'*len(r)}
    source = reach(adj, starts)
    assert '' not in source, 'D must be UD'
    U = pure(source)
    V = set()
    R = {}
    for j in range(1, im+1):
        descendants = reach(adj, adj['a'*j])
        R[j] = pure(descendants)
        if '' in descendants:
            V.add(j)
    di, dj = diffs(I), diffs(J)
    assert U <= dj and V <= di
    assert all(vals <= dj and (not vals or j in di) for j, vals in R.items())
    return K, im, jm, U, V, R, starts, adj


def min_jumps(data, h):
    K, im, jm, U, V, R, _, _ = data
    assert h >= max(1, K)
    # State i is the source of the next jump (trailing residual).
    q = deque((i, 1) for i in sorted(U))
    seen = set(U)
    while q:
        i, count = q.popleft()
        j = h-i
        if not 1 <= j <= im:
            continue
        if j in V:
            return count
        for k in R[j]:
            if k not in seen:
                seen.add(k)
                q.append((k, count+1))
    return None


def literal_min_jumps(C, h):
    """Independent exact Sardinas-Patterson 0/1 weighted graph, no pruning."""
    C = tuple(C)
    a = 'a'*h
    A = (*C, a)
    starts = {v[len(u):] for u in A for v in A if u != v and v.startswith(u)}
    dist = {r: 0 for r in starts}
    q = []
    for r in starts:
        heappush(q, (0, r))
    while q:
        d,r = heappop(q)
        if d != dist[r]:
            continue
        if not r:
            return d
        for w in A:
            t = r[len(w):] if r.startswith(w) else w[len(r):] if w.startswith(r) else None
            if t is not None and d+(w == a)<dist.get(t, 10**9):
                dist[t] = d+(w == a)
                heappush(q,(dist[t],t))
    return None


def check(C):
    assert ud(C)
    data = compress(C)
    K,im,jm,U,V,R,_,_=data
    count=bad=0
    for h in range(max(K,1), max(K,im+jm)+2):
        m=min_jumps(data,h)
        assert m==literal_min_jumps(C,h),(C,h,m)
        assert (m is None)==ud([*C,'a'*h])
        if m is not None:
            assert m>=1 and any(i+j==h for i in U for j in diffs({runs(w)[0] for w in C}))
            assert any(i+j==h for i in diffs({runs(w)[-1] for w in C}) for j in V)
            bad+=1
        count+=1
    return count,bad


def family(m):
    I=list(range(m))+list(range(m*m,m*m+m))
    J=[m*s for s in range(m)]
    return sorted({'a'*(i+1)+'ba' for i in I}|{'ab'+'a'*(j+1) for j in J})


def main():
    C=['a'*7+'ba','a'*5+'ba','a'*5+'baa','b'+'a'*8,'ab'+'a'*5]
    data=compress(C)
    assert data[3]=={1,3} and data[4]=={2}
    assert min_jumps(data,9)==literal_min_jumps(C,9)==3
    assert ud(C) and not ud(C+['a'*9])
    print('Five-word example: U={1,3}, V={2}; minimum marker comparisons=3.')
    total=bad=n=0
    words=[''.join(w) for k in range(1,4) for w in product('ab',repeat=k) if 'b' in w]
    for mask in range(1<<len(words)):
        C=[w for i,w in enumerate(words) if mask>>i&1]
        if ud(C):
            a,b=check(C);total+=a;bad+=b;n+=1
    exhaustive=n
    rng=Random(851208)
    for _ in range(1800):
        K=rng.randrange(4,11)
        C=[]
        for _ in range(40):
            if rng.randrange(3):
                i=rng.randrange(K);j=rng.randrange(K-i)
                w='a'*i+'b'+'a'*j
            else:
                w=''.join(rng.choices('ab',k=rng.randrange(1,K+1)))
            if 'b' in w and w not in C and ud([*C,w]):
                C.append(w)
        a,b=check(C);total+=a;bad+=b;n+=1
    print(f'PASS: {exhaustive} exhaustive and {n-exhaustive} seeded UD codes; {total} exact marker graph comparisons ({bad} bad).')
    delay_tests=0
    p=Fraction(2,3)
    for m in range(2,13):
        C=family(m); data=compress(C);K=data[0]
        assert len(C)==3*m-1 and K==m*m+m+2 and ud(C)
        assert sum(p**w.count('a')*(1-p)**w.count('b') for w in C)<=p*p
        for h in range(K,2*m*m):
            assert min_jumps(data,h)==1
            assert not ud([*C,'a'*h])
            delay_tests+=1
        assert min_jumps(data,2*m*m) is None and ud([*C,'a'*(2*m*m)])
        delay_tests+=1
    print(f'PASS: 11 explicit quadratic-delay family sizes, {delay_tests} marker lengths.')

if __name__=='__main__':
    main()
