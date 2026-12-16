#!/usr/bin/env python3
"""Exact small and random diagnostics for relative token-aligned normalization."""
from collections import Counter, defaultdict
from itertools import product, combinations
from math import factorial
from random import Random

def ud(code):
    C=tuple(code)
    if len(set(C))!=len(C) or '' in C: return False
    stack=[v[len(u):] for u in C for v in C if len(u)<len(v) and v.startswith(u)]
    seen=set()
    while stack:
        r=stack.pop()
        if r in seen: continue
        seen.add(r)
        for w in C:
            if r==w: return False
            if r.startswith(w): stack.append(r[len(w):])
            elif w.startswith(r): stack.append(w[len(r):])
    return True

def prefix_free(C):
    C=list(C)
    return len(C)==len(set(C)) and not any(u!=v and v.startswith(u) for u in C for v in C)

def norm(w,S):
    j=0
    while j<len(w) and w[j] in S: j+=1
    assert j<len(w)
    return w[j:]+w[:j]

def typ(w,A): return tuple(w.count(a) for a in A)
def le(a,b): return all(x<=y for x,y in zip(a,b))
def cap(b,A,S):
    k=sum(b);m=factorial(k)
    den=1
    for x in b: den*=factorial(x)
    h=sum(x for x,a in zip(b,A) if a not in S)
    assert (h*m)%(k*den)==0
    return h*m//(k*den)

def perms(b,A):
    if not sum(b): yield '';return
    for i,a in enumerate(A):
        if b[i]:
            c=list(b);c[i]-=1
            for u in perms(tuple(c),A): yield a+u

def greedy(L,A,S):
    by=defaultdict(list)
    for w in L:by[typ(w,A)].append(w)
    if any(len(by[b])+sum(len(ws) for c,ws in by.items() if b!=c and le(b,c))>cap(b,A,S) for b in by):return None
    chosen=[];out={}
    for b in sorted(by,key=sum,reverse=True):
        gen=(w for w in perms(b,A) if w[0] not in S)
        for w in by[b]:
            v=next(v for v in gen if not any(z.startswith(v) for z in chosen))
            chosen.append(v);out[w]=v
    assert prefix_free([*S,*chosen])
    return out

def test(C,A,S,stats):
    assert ud(C)
    L=[w for w in C if w not in S]
    R=[norm(w,S) for w in L]
    assert len(R)==len(set(R))
    assert all(v[0] not in S and Counter(v)==Counter(w) for w,v in zip(L,R))
    counts=Counter(typ(w,A) for w in L)
    assert all(n<=cap(b,A,S) for b,n in counts.items())
    stats['UD']+=1
    if len(set(map(len,L)))<=1:
        assert prefix_free([*S,*R]);stats['grade']+=1
    if all(b==c or not le(b,c) for b in counts for c in counts):
        assert prefix_free([*S,*R]);stats['antichain']+=1
    ans=greedy(L,A,S)
    if ans is not None:
        assert all(Counter(w)==Counter(v) for w,v in ans.items());stats['dominance']+=1
        if len(set(map(len,L)))>1 and not all(b==c or not le(b,c) for b in counts for c in counts):stats['strict_dominance']+=1

def main():
    stats=Counter();S=('a',);A='ab'
    W=[''.join(w) for k in range(1,5) for w in product(A,repeat=k) if 'b' in w]
    for k in range(4):
        for L in combinations(W,k):
            C=(*S,*L)
            if ud(C):test(C,A,S,stats)
    rng=Random(7020261214)
    for _ in range(5000):
        A=rng.choice(['ab','abc','abcd']);S=tuple(A[:rng.randint(1,len(A)-1)])
        C=list(S)
        for _ in range(rng.randint(1,12)):
            for _ in range(12):
                w=''.join(rng.choices(A,k=rng.randint(1,7)))
                if w not in C and ud([*C,w]):C.append(w);break
        test(C,A,S,stats)
    # Distinct literal lengths, comparable hole skeletons, and non-bifix S.
    e={'f':'ab','g':'bab','x':'baa','y':'bb','z':'aa'}
    C=('f','g','fx','xx');S=('f','g');R=('f','g','xf','xx')
    E=lambda w: ''.join(e[a] for a in w)
    assert prefix_free(e.values()) and ud(list(map(E,C)))
    assert not prefix_free(['ab'[::-1],'bab'[::-1]])
    assert prefix_free(list(map(E,R))) and all(Counter(E(u))==Counter(E(v)) for u,v in zip(C,R))
    for N in range(max(map(lambda w:len(E(w)),C)),20):assert prefix_free([*map(E,R),'a'*N])
    # Different grades: the rotation map is not a general prefix normalizer.
    assert ud(['a','ab','babb']) and not prefix_free(['a','ba','babb'])
    print(dict(stats));print('physical witness and scope counterexample PASS')
if __name__=='__main__':main()
