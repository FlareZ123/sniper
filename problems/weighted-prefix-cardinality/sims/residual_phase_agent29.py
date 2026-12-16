#!/usr/bin/env python3
"""Literal diagnostic for residual-to-missing-phase injections.
No external packages. This is a finite test, not the proof.
"""
from functools import lru_cache
from itertools import combinations
from random import Random


def sp(code):
    seen, queue = set(), []
    def add(w):
        if 'a' not in w:  # b is a factor, including the empty collision
            return False
        if w not in seen:
            seen.add(w); queue.append(w)
        return True
    for u in code:
        for v in code:
            if u != v and u.startswith(v) and not add(u[len(v):]):
                return None
    for r in queue:
        for w in code:
            if r.startswith(w):
                if not add(r[len(w):]): return None
            elif w.startswith(r):
                if not add(w[len(r):]): return None
    return seen


def stairs(residuals, p, q):
    out = [q]*p
    for w in residuals:
        if w.count('a') == 1:
            i,j = map(len,w.split('a'))
            assert i < p
            for u in range(i+1):
                out[u] = min(out[u],j)
    return out


def separators(code):
    L = {''} | {w[2:] for w in code if 'b' in w and w.startswith('aa')}
    R = {'','a'} | {w[:-j] for w in code if 'b' in w
                         for j in range(1,len(w)-len(w.rstrip('a'))+1)}
    # The analytic row orientation gives precisely these properties. In the
    # diagnostic they are checked explicitly instead of assuming orientation.
    if not all(not w or (w.count('a') == 1 and w.endswith('b')) for w in L):
        return None
    if not all(w in ('','a') or ('b' in w and 1 <= w.count('a') <= 2) for w in R):
        return None
    return L,R


def check(code,p,q,max_s):
    r=sp(code); assert r is not None
    rr=sp(tuple(w[::-1] for w in code)); assert rr is not None
    k=stairs(r,p,q); ell=stairs(rr,q,p)
    sep=separators(code)
    if sep is None: return None
    L,R=sep
    @lru_cache(None)
    def star(w):
        return not w or any(w.startswith(v) and star(w[len(v):]) for v in code)
    @lru_cache(None)
    def present(w):
        return any(len(l)+len(r)<=len(w) and w.startswith(l) and w.endswith(r)
                   and star(w[len(l):len(w)-len(r)]) for l in L for r in R)
    n=nR=nL=nE=0
    for s in range(max_s+1):
        targets=set()
        for i in range(s):
            j=s-i; w='b'*i+'a'+'b'*j
            if present(w):continue
            n+=1
            if i<p and j>=k[i]:
                target=w+'aab'; nR+=1
            elif j<q and i>=ell[j]:
                target='baa'+w; nL+=1
            else:
                assert i<p and j<q and j<k[i] and i<ell[j]
                nE+=1; continue
            assert not present(target),(code,w,target,k,ell)
            assert target.count('a')==3 and target.count('b')==s+1
            assert target.endswith('b') and not target.startswith('aa')
            assert target not in targets
            targets.add(target)
    return n,nR,nL,nE


def main():
    rng=Random(291412729)
    stats=[0]*4; tested=0; base_count=0; additions=0
    candidates={S:[ ''.join('a' if k in pos else 'b' for k in range(s+r))
                  for s in range(1,S+1) for r in (2,3)
                  for pos in combinations(range(s+r),r)] for S in (5,8,11)}
    for _ in range(1500):
        p,q=rng.randint(1,7),rng.randint(1,7)
        C=['b','aa','aba','b'*p+'a'+'b'*q]
        if sp(C) is None: continue
        base_count+=1
        cand=candidates[rng.choice((5,8,11))].copy();rng.shuffle(cand)
        for w in cand[:100]:
            if w not in C and sp(C+[w]) is not None:
                C.append(w);additions+=1
        for D,a,b in ((C,p,q),([w[::-1] for w in C],q,p)):
            result=check(tuple(D),a,b,20)
            if result is not None:
                tested+=1
                stats=[x+y for x,y in zip(stats,result)]
    print('PASS: bases',base_count,'accepted additions',additions,'oriented diagnostics',tested,
          'missing, right-image, left-image, unresolved',stats)

if __name__=='__main__':main()
