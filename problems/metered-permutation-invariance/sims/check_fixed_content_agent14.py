"""Finite diagnostics for the fixed-n, fixed-exceptional-content theorem.
No sampling is used for the finite arithmetic/operational lemmas; sampled
longer words use a fixed seed.  The unbounded theorem is proved in the note.
"""
from itertools import combinations, combinations_with_replacement, product
from collections import Counter, deque
from random import Random


def first_failure(n,L,w):
    a=deque(); occ=set()
    for i,v in enumerate(w):
        x=v
        while x in occ: x+=1
        if x>n: return i
        a.append(x); occ.add(x)
        if len(a)==L: occ.remove(a.popleft())
    return None


def qtail(n,M):
    b=sorted(M,reverse=True)
    return next((q for q in range(2,min(len(b),n)+1) if b[q-1]>=n-q+2),n+1)


def unsafe_rank(n,L,M):
    b=sorted(M,reverse=True)+[1]*(n+1)
    d=[n+1-i-v for i,v in enumerate(b)]
    j=d.index(0)
    return max(d[:j])<L, b, j


def stretch(p,R,T): return p+(T-R)*(p//R)


def test_lemma(n,L,M,w):
    i=first_failure(n,L,w)
    if i is None: return
    good,b,j=unsafe_rank(n,L,M)
    assert good
    P=[p for p in range(i+1) if w[p]>1]
    assert P[-1]==i
    a=len(P)-1
    while a and P[a]-P[a-1]<L: a-=1
    vals=[w[p] for p in P[a:]]
    s=len(vals)
    if s<=n-L:
        q=qtail(n,vals)
        assert q<=s,(n,L,w,vals)
        if qtail(n,M)==s:
            assert all(v>=n-s+2 for v in vals)


def main():
    # Rank classification/constructive witness, including k>L.
    ranks=stair=tail=0
    for n in range(2,11):
        for h in range(0,7):
            for M in combinations_with_replacement(range(2,n+1),h):
                q=qtail(n,M)
                for L in range(2,n+1):
                    good,b,j=unsafe_rank(n,L,M); ranks+=1
                    if not good: continue
                    k=n-L+1
                    if q<=k:
                        v=b[:q][::-1]
                        assert min(v)>L and first_failure(n,L,v)==q-1
                        tail+=1
                    else:
                        v=b[:k][::-1]
                        assert all(i+2<=x<=L+i for i,x in enumerate(v))
                        assert first_failure(n,L,[1]*L+v)==L+k-1
                        stair+=1
    # Complete small words plus independently sampled longer words.
    words=0
    for n in range(2,6):
        for m in range(0,8):
            for w in product(range(1,n+1),repeat=m):
                M=[v for v in w if v>1]
                for L in range(1,n+1):
                    test_lemma(n,L,M,w); words+=1
    rng=Random(141211)
    for _ in range(20000):
        n=rng.randrange(2,30); L=rng.randrange(1,n+1); m=rng.randrange(1,80)
        w=[rng.randrange(1,n+1) if rng.random()<0.25 else 1 for _ in range(m)]
        test_lemma(n,L,[v for v in w if v>1],w); words+=1
    pairs=0
    for R in range(1,15):
        for T in range(R+1,16):
            for p in range(50):
                for q in range(p+1,51):
                    x,y=stretch(p,R,T),stretch(q,R,T)
                    assert x<y and (q-p<R)==(y-x<T)
                    if p==0: assert (q<R)==(y+1<T)
                    pairs+=1
    print('rank cases',ranks,'tail witnesses',tail,'staircases',stair,
          'word/horizon cases',words,'stretch pairs',pairs)


if __name__=='__main__': main()
