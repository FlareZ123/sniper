#!/usr/bin/env python3
"""Independent exact leg-state enumeration, hub-correction and mode checks.
No imported graph formulas or prior verification scripts.
"""
from itertools import product
from functools import lru_cache
from collections import Counter


def conv(a, b):
    p = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            p[i + j] += x*y
    return p


def at(p, i):
    return p[i] if 0 <= i < len(p) else 0


@lru_cache(None)
def leg(L, hub):
    # bit=1 means omitted. Flag=1 means first vertex selected.
    p = [[0]*(L+1) for _ in range(2)]
    for bits in product(range(2), repeat=L):
        ext = (hub,) + bits
        ok = True
        for k in range(1,L+1):
            if all(ext[j] for j in range(k-1,min(L,k+1)+1)):
                ok = False
                break
        if ok:
            p[1-bits[0]][sum(bits)] += 1
    return tuple(map(tuple,p))


@lru_cache(None)
def polynomial(a,b,c):
    legs = [1]*a+[2]*b+[3]*c
    r = [0]*(sum(legs)+2)
    for hub in range(2):
        p = [[1], [0]]
        for L in legs:
            q = [[0]*(len(p[0])+L) for _ in range(2)]
            for i,j in product(range(2), repeat=2):
                for k,v in enumerate(conv(p[i],leg(L,hub)[j])):
                    q[i|j][k]+=v
            p=q
        for i in range(len(p[0])):
            r[i+hub]+=p[1][i] if hub else p[0][i]+p[1][i]
    while r and not r[-1]:r.pop()
    assert r and r[0]==1 and all(r)
    return tuple(r)


def lr(a,b):
    nz_a=[i for i,x in enumerate(a) if x];nz_b=[i for i,x in enumerate(b) if x]
    assert nz_a and nz_b
    if nz_a[0]>nz_b[0] or nz_a[-1]>nz_b[-1]:return False
    assert nz_a==list(range(nz_a[0],nz_a[-1]+1))
    assert nz_b==list(range(nz_b[0],nz_b[-1]+1))
    return all(at(a,i)*at(b,i+1)>=at(a,i+1)*at(b,i) for i in range(max(len(a),len(b))))


def mode(a):
    return max(i for i,x in enumerate(a) if x==max(a))


def test_boundaries(N=22):
    count=0
    for d in range(N):
        for b in range(d+1):
            c=d-b
            cases=[((1,b,c),(0,b,c))]
            if b:cases.append(((0,b,c),(1,b-1,c)))
            if c:cases.append(((0,b,c),(0,b+1,c-1)))
            for S,T in cases:
                s,t=polynomial(*S),polynomial(*T)
                assert lr(t,s) and lr(s,(0,)+t),(S,T,s,t)
                assert mode(t)<=mode(s)<=mode(t)+1
                count+=1
    exc=0
    for a,dmax in [(2,5),(3,8)]:
        for d in range(dmax):
            s=polynomial(a,d+1,0);t=polynomial(a+1,d,0)
            assert mode(t)<=mode(s)<=mode(t)+1,(a,d,s,t)
            exc+=1
    print('PASS boundary LR pairs:',count,'; exceptional mode pairs:',exc)


def brute(a,b,c):
    lengths=[1]*a+[2]*b+[3]*c
    n=1+sum(lengths)
    masks=[1<<i for i in range(n)]
    pos=1
    for L in lengths:
        prv=0
        for _ in range(L):
            masks[prv]|=1<<pos
            masks[pos]|=1<<prv
            prv=pos;pos+=1
    out=[0]*(n+1)
    for omit in range(1<<n):
        if all((omit&mask)!=mask for mask in masks):out[omit.bit_count()]+=1
    while out and out[-1]==0:out.pop()
    return tuple(out)


def test_brute(N=12):
    count=0
    for a in range(N):
        for b in range(N//2+1):
            for c in range(N//3+1):
                if 1+a+2*b+3*c<=N:
                    assert polynomial(a,b,c)==brute(a,b,c),(a,b,c)
                    count+=1
    print('PASS exhaustive graph-subset comparisons:',count)


if __name__ == '__main__':
    test_boundaries();test_brute()
