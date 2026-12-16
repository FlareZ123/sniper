#!/usr/bin/env python3
"""Exact replay of the F17 mass-204 excess-four obstruction.

Compile and run the adjacent lacunary_pencil_agent30.cpp first; give its
stdout file as the sole argument. No numerical optimizer is used here.
"""
from itertools import combinations
from math import comb
from pathlib import Path
import json, sys

Q = 17


def hist(e, V):
    W = 216 + 17*e
    E = 948 - 187*e + 17*(e*(e-1)-V)
    if E < 0:
        return
    for h6 in range(min(W//6, 18+3*e)+1):
        R = W - 6*h6
        D = 5*R - E
        if D < 0 or D > 4*R:
            continue
        for h5 in range(min(R//5, D//20)+1):
            for h4 in range(min((R-5*h5)//4, (D-20*h5)//12)+1):
                for h3 in range(min((R-5*h5-4*h4)//3, (D-20*h5-12*h4)//6)+1):
                    d = D-20*h5-12*h4-6*h3
                    if d % 2:
                        continue
                    h2 = d//2
                    h1 = R-5*h5-4*h4-3*h3-2*h2
                    if h1 < 0:
                        continue
                    h = (h1,h2,h3,h4,h5,h6)
                    if sum(h[:5]) >= 36-e and sum(h) >= 54+e:
                        yield h


def patterns(total, cap=18, k=6):
    if total < 0 or cap < 0:
        return
    if k == 1:
        if total <= cap:
            yield (total,)
        return
    for n in range(min(total//k, cap)+1):
        for p in patterns(total-n*k, cap-n, k-1):
            yield p+(n,)


def tcounts(T,V,k):
    if k == 1:
        if V == 0:
            yield (T,)
        return
    cost = k*(k-1)
    for n in range(min(T//k,V//cost)+1):
        for p in tcounts(T-n*k,V-n*cost,k-1):
            yield p+(n,)


def tprofiles(T,V):
    k=1
    while (k+1)*k <= V:
        k+=1
    for p in tcounts(T,V,k):
        p=list(p)
        while p and p[-1]==0:
            p.pop()
        yield (307-sum(p),*p)


def features(p):
    return (1,*p,*(comb(x,2) for x in p),
            *(p[i]*p[j] for i,j in combinations(range(6),2)))


def rhs(h,ts):
    return (307,*(18*x for x in h),*(comb(x,2) for x in h),
            *(h[i]*h[j] for i,j in combinations(range(6),2)),*ts)


def columns(ts,allowed):
    for t,n in enumerate(ts):
        if n==0:
            continue
        for p in patterns(12+17*t):
            if sum(p[:5])==0 or (t==0 and sum(p)<3):
                continue
            if t==1 and p not in allowed and sum(p)!=18:
                continue
            yield features(p)+tuple(int(t==j) for j in range(len(ts)))


def dot(x,y):
    assert len(x)==len(y)
    return sum(a*b for a,b in zip(x,y))


def read_census(path):
    expected=(0,0,2,9,42,78,84,79,73,0,0,0,0)
    expected_reps=(4,10,10,17,17,17,10,10,4,3,1,1,1)
    seen=set(); profiles=set(); census={}
    for line in Path(path).read_text().splitlines():
        if line.startswith('r='):
            row=dict(x.split('=') for x in line.split())
            r=int(row['r']);nr=int(row['reps']);np=int(row['profiles'])
            assert r not in census and 5<=r<=17
            assert np==expected[r-5] and nr==expected_reps[r-5]
            ways={0:1}
            for _ in range(r):
                ways={s:sum(ways.get(s-k,0) for k in range(1,7)) for s in range(30)}
            assert int(row['assignments'])==nr*ways[29]
            assert 0<=int(row['checked'])<=int(row['assignments'])
            census[r]=np
            continue
        fields=line.split()
        assert fields[0]=='P' and len(fields)==10
        h=tuple(map(int,fields[1:7]));mask,left,right=map(int,fields[7:])
        assert h not in profiles and 0<mask<1<<17
        roots=[i for i in range(17) if mask>>i&1]
        r=len(roots);mid=r//2
        weights=[(left>>(3*i))&7 for i in range(mid)]+[(right>>(3*i))&7 for i in range(r-mid)]
        assert all(1<=w<=6 for w in weights) and sum(weights)==29
        assert tuple(weights.count(i) for i in range(1,7))==h
        p=[1]+[0]*16
        for b,w in zip(roots,weights):
            for _ in range(w):
                p=[p[0]]+[(p[i]-b*p[i-1])%17 for i in range(1,17)]
        assert p[13:17]==[0]*4
        profiles.add(h)
    assert len(profiles)==367 and set(census)==set(range(5,18))
    for r in census:
        assert sum(sum(h)==r for h in profiles)==census[r]
    return profiles


def verify(data,allowed):
    e=4
    expected={(V,ts) for V in range(0,16,2) for ts in tprofiles(84,V)}
    assert len(data)==len(expected)==17
    observed=set();allpairs=0;allcols=0
    for rec in data:
        assert rec['e']==e
        V,ts=rec['V'],tuple(rec['ts'])
        assert (V,ts) in expected and (V,ts) not in observed
        observed.add((V,ts))
        hs=list(hist(e,V));cs=list(columns(ts,allowed));ys=rec['cuts']
        assert len(hs)=={0:29023,2:20832,4:13961,6:8506,8:4494,10:1805,12:335,14:7}[V]
        assert len(ys)==1
        y=ys[0]
        assert all(type(a) is int for a in y)
        assert min(dot(y,c) for c in cs)>=0
        assert max(dot(y,rhs(h,ts)) for h in hs)<0
        print(f'e={e} V={V} t={ts}: {len(hs)} histograms, {len(cs)} columns, exact cut PASS')
        allpairs+=len(hs);allcols+=len(cs)
    assert observed==expected
    print('Total histogram/profile combinations',allpairs,'column tests',allcols)


if __name__=='__main__':
    assert len(sys.argv)==2
    allowed=read_census(sys.argv[1])
    verify(json.loads(Path(__file__).with_name('seventeen204_e4_certificates.json').read_text()),allowed)
