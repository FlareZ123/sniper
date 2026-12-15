#!/usr/bin/env python3
"""Exact diagnostic for the Agent93 bb rank-three reservoir lemma."""
from collections import Counter
from itertools import combinations
from math import comb

def prefix_free(words):
    w = sorted(words)
    return len(w) == len(set(w)) and all(not y.startswith(x) for x,y in zip(w,w[1:]))

def ud(words):
    C = set(words)
    pending = {y[len(x):] for x in C for y in C if x != y and y.startswith(x)}
    seen = set()
    while pending:
        r = pending.pop()
        if not r:
            return False
        if r in seen:
            continue
        seen.add(r)
        for w in C:
            if w.startswith(r):
                pending.add(w[len(r):])
            if r.startswith(w):
                pending.add(r[len(w):])
    return True

def rank_words(k,b):
    for pos in combinations(range(k),b):
        w = ['a']*k
        for i in pos:
            w[i] = 'b'
        yield ''.join(w)

def blocked(w, leaves):
    return any(w[:i] in leaves for i in range(1,len(w)+1))

def hist(C):
    return Counter((w.count('a'),w.count('b')) for w in C)

def profile(C):
    ans = Counter()
    for w in C:
        ans[len(w)] += 1 << w.count('a')
    return ans

def first_defect(C):
    H = hist(C)
    cum = 0
    for s in range(max(a for a,b in H)+2):
        cum += H[s,1]
        f = s+1-cum-H[s,2]
        if f:
            assert f>0
            return s
    raise AssertionError('finite code has a first defect')

def make(C,S,s,r):
    assert len(set(C)) == len(C) and all(1<=w.count('b')<=2 for w in C)
    L = [w for w in C if w.count('a')<S]
    tail = [w for w in C if w.count('a')>=S]
    H = hist(L)
    u1=u2=0
    for j in range(S):
        u1 += 1-H[j,1]
        u2 += u1-H[j,2]
        assert min(u1,u2)>=0
        if j==s:
            assert u2>0
    P=set()
    for (a,b),m in sorted(H.items(),key=lambda z:sum(z[0])):
        selected=0
        for w in rank_words(a+b,b):
            if not blocked(w,P):
                P.add(w)
                selected+=1
                if selected==m:
                    break
        assert selected==m
    assert prefix_free(P) and hist(P)==H
    u=next(w for w in rank_words(s+2,2) if not blocked(w,P))
    t=u+'b'
    assert all(not w.startswith(t) and not t.startswith(w) for w in P)
    v0=S-s-2
    k0=S+1
    assert v0>=r
    assert comb(v0-1,r-1) >= (1<<(r+2))*k0 + (1<<(r+1))*comb(k0,2)
    T=Counter()
    for w in tail:
        T[len(w)] += 1<<(r+3-w.count('b'))
    for k,n in sorted(T.items()):
        v=k-len(t)
        assert v>=v0 and n<=comb(v-1,r-1)
        for i,w in enumerate(rank_words(v-1,r-1)):
            if i>=n:
                break
            P.add(t+w+'b')
    assert prefix_free(P)
    assert profile(P)==profile(C)
    assert all(1<=w.count('b')<=r+3 for w in P)
    assert len(P)<=len(C)*(1<<(r+2))
    N=2*max(map(len,C))+1
    assert prefix_free(P|{'a'*N})
    assert profile(P|{'a'*N})==profile(C+['a'*N])
    return len(P)

def source(e,J):
    return ['bb','ba']+['a'*i+'b' for i in range(1,e)]+[
        w+'a'*(e*j) for j in range(1,J+1) for w in ('ab','abba')
    ]

def main():
    for r,e0 in [(6,40),(9,30)]:
        for v in range(e0-2,1001):
            k=2*v+5
            assert comb(v-1,r-1) >= (1<<(r+2))*k+(1<<(r+1))*comb(k,2)
    tests=0
    for r,e in [(6,40),(6,41),(6,64),(6,100),(9,30),(9,31)]:
        for J in [1,2,4]:
            C=source(e,J)
            assert ud(C) and not prefix_free(C)
            assert first_defect(C)==e
            n=make(C,2*e,e,r)
            print(f'PASS e={e} J={J} suffix-rank={r} n={len(C)} output={n}')
            tests+=1
    print(f'PASS {tests} genuine UD literal witnesses; exact capacity checks')

if __name__=='__main__':
    main()
