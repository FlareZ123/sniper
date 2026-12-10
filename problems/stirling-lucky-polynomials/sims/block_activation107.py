#!/usr/bin/env python3
"""Independent exact regression for A107's carry-block activation bound.
The tests are diagnostics, not premises of the unbounded proof.
Usage: python3 block_activation107.py [max_length=7].
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from itertools import product
from math import factorial, prod
import sys


def carries(c):
    q = 0
    out = []
    for x in c:
        q = max(0, q + x - 1)
        out.append(q)
    return out


def pure_blocks(c):
    """Return (terminating zero endpoint, doubled labels) for pure primitive blocks."""
    q = carries(c)
    e = q[-1] if q else 0
    cc = c + (0,) * e
    q = carries(cc)
    blocks = []
    a = 0
    for b, x in enumerate(q):
        if x == 0:
            if b > a and 1 not in cc[a:b+1]:
                labels = tuple(j for j in range(a, b+1) if cc[j] == 2)
                if len(labels) >= 2:
                    assert all(b-j >= 2 for j in labels)
                    blocks.append((b, labels))
            a = b+1
    return tuple(blocks)


def hook(c, pi):
    q = carries(c)
    ss = [j for j,x in enumerate(c) if x == 1 and q[j]%2 == pi]
    return factorial(c.count(2)+len(ss)) // prod(
        1 + c[:j].count(2) + k for k,j in enumerate(ss))


@lru_cache(maxsize=None)
def moves(c):
    n = len(c)
    q = carries(c)
    ext = q[-1] if q else 0
    top = max((i for i,x in enumerate(c) if x==1), default=-1)
    out = []
    for j,x in enumerate(c):
        if j == top or (x==2 and j>top):
            b = next((k for k in range(j,n) if q[k]==0), n+ext-1)
            out.append((j,b-j,c[:j]+(x-1,)+c[j+1:]))
    return tuple(out)


def hist(c, word=(), labels=()):
    if not any(c):
        yield word, labels
    else:
        for j,d,cc in moves(c):
            yield from hist(cc,word+(d,),labels+(j,))


def square_cap(c, word, blocks=None):
    blocks = pure_blocks(c) if blocks is None else blocks
    h = hook(c,0)*hook(c,1)
    sizes = [len(ls) for b,ls in blocks]
    r = len(sizes)
    out = Fraction(h)
    for s in sizes:
        out *= Fraction(4*(s-1),s*s)
    if r:
        s = min(sizes)
        K = sum(min(r,sum(d>=2 and d%2==pi for d in word)) for pi in (0,1))
        assert K>=r
        if K == r:
            out = min(out, Fraction(h,s**r))
        elif K < 2*r:
            a = Fraction(r*(s-1),K-r)
            assert a >= 1
            out = min(out,h*((s-1+a)/s)**K/a**r)
    return out


def anchor_cap(c,word,blocks):
    if 1 in c or not blocks:
        return None
    t=c.count(2)
    d=next(x for x in word if x>=2)
    choices=[(b,ls) for b,ls in blocks if b-d in ls]
    assert choices
    a={ls:len(ls)-1 for b,ls in blocks}
    f={ls:Fraction(len(ls)-1+a[ls],len(ls)) for b,ls in blocks}
    # Pure anchor plus optimized weighted moment; all selected blocks included.
    cap=Fraction(factorial(t)**2)*prod(f[ls]**2/a[ls] for b,ls in blocks)
    cap*=sum(a[ls]/f[ls] for b,ls in choices)/t
    # Direct anchor at the same parity position.
    return min(cap, Fraction((len(choices)*factorial(t-1))**2))


def run(nmax):
    states=histories=fibers=block_histories=anchor_words=0
    improved=0
    for n in range(1,nmax+1):
        for c in product((0,1,2),repeat=n):
            B=pure_blocks(c)
            count=Counter()
            for w,js in hist(c):
                histories+=1
                count[w]+=1
                for b,ls in B:
                    first=next(i for i,j in enumerate(js) if j in ls)
                    assert w[first]==b-js[first] and w[first]>=2
                    # The first actual event is also the first recorded event
                    # of this block in the matching parity skeleton.
                    assert not any(j in ls and d%2==w[first]%2
                                   for j,d in zip(js[:first],w[:first]))
                    block_histories+=1
            states+=1
            for w,N in count.items():
                fibers+=1
                cap=square_cap(c,w,B)
                assert N*N<=cap,(c,w,N,cap)
                ac=anchor_cap(c,w,B)
                if ac is not None:
                    anchor_words+=1
                    assert N*N<=ac,(c,w,N,ac)
                    cap=min(cap,ac)
                improved+=cap<min(hook(c,0),hook(c,1))**2
        print('n',n,'states',states,'histories',histories,'fibers',fibers,
              'block-histories',block_histories,'anchor-words',anchor_words,
              'strict-hook-improvements',improved,flush=True)
    # Infinite family witness: m size-four primitive blocks followed by 22.
    # 3m+1 nonroot pairs in descending-label complete histories, displacement 4.
    for m in (50,100,200):
        t=4*m+2
        saving_sq=Fraction(3,4)**m
        assert saving_sq*t*t<=1
    print('PASS: exact squared bounds, first-block events, and family thresholds')

if __name__=='__main__':
    run(int(sys.argv[1]) if len(sys.argv)>1 else 7)
