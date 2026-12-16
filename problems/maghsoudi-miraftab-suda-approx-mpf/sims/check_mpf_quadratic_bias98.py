#!/usr/bin/env python3
"""Exact scalar, rectangular affine-downset, and tournament diagnostics."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product


def margins():
    assert F(1,512*17)<F(1,8192)
    assert F(1,2**16*17)<F(1,2**20)
    assert F(1,8192)+F(1,32)<F(1,16)
    assert F(2,128)+(F(5,8192)+F(1,2**20))/2<F(1,4)
    assert F(2,128*64)+F(5,8192)+F(1,2**20)+F(1,256)<F(1,128)
    assert F(1,8192)+F(5,8192)+F(1,2**20)+F(1,512)<F(1,256)
    assert (F(1,8192)+F(4,8192)+F(1,2**20))/2+F(1,32)<F(49,1024)
    assert 4<=2*3 and 32*11>=256
    assert F(1,4)+F(7,2)/16-F(17,4)/256==F(463,1024)


def downsets(m):
    for mask in range(1 << (1<<m)):
        d=[x for x in range(1<<m) if mask>>x&1]
        if all((mask>> (x^(1<<i)))&1 for x in d for i in range(m) if x>>i&1):
            yield d


def cumulative(s, tmax):
    return [sum(x.bit_count()<=t for x in s) for t in range(tmax+1)]


def rectangular(m,n):
    ds=[(d,cumulative(d,max(m,n))) for d in downsets(m)]
    checks=0
    for cols in product(range(1<<n),repeat=m+1):
        image=[]
        for x in range(1<<m):
            v=cols[-1]
            for i in range(m):
                if x>>i&1: v^=cols[i]
            image.append(v)
        for d,c in ds:
            h=cumulative(set(image[x] for x in d),max(m,n))
            assert all(a<=b for a,b in zip(h,c)), (m,n,cols,d,h,c)
            checks+=1
    return checks


def tournaments(n):
    edges=list(combinations(range(n),2))
    counts=Counter()
    for mask in range(1<<len(edges)):
        score=[0]*n
        for i,(u,v) in enumerate(edges):
            score[u if mask>>i&1 else v]+=1
        counts[tuple(score)]+=1
    checks=0
    for d,c in counts.items():
        for u,v in product(range(n),repeat=2):
            if d[u]>=d[v]+2:
                new=list(d);new[u]-=1;new[v]+=1
                assert counts[tuple(new)]>=c
                checks+=1
        if n%2:
            reg=((n-1)//2,)*n
            assert counts[reg]>=c
    if n%2:
        assert counts[reg]*n**n>=1<<len(edges)
    return len(counts),checks


if __name__=='__main__':
    margins()
    print('All exact scalar margins PASS')
    tests=sum(rectangular(m,n) for m in range(4) for n in range(4))
    print(f'{tests} rectangular affine/downset cumulative-weight cases PASS (dimensions 0..3)')
    total=0
    for n in range(1,7):
        a,b=tournaments(n);total+=b
        print(f'n={n}: {a} tournament score vectors, {b} balancing transfers')
    print(f'{total} tournament score balancing checks PASS (orders 1..6)')
