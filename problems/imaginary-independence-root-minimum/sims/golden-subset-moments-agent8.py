#!/usr/bin/env python3
"""Integer-only replay of nested subset-moment separating certificates."""
from itertools import product
from math import comb
from pathlib import Path
import sys

def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0

X = [(1, 0, 0, 0)]
for _ in range(28):
    a, b, c, d = X[-1]
    X.append((-d, a, b-3*d, c))

def chains(cap, j):
    def go(s):
        if len(s) == j+1:
            yield s
        else:
            for k in range(min(s[-1], cap-len(s))+1):
                yield from go(s+(k,))
    return list(go((cap,)))

def opt(s, w):
    old = w[0][:s[0]+1]
    for t in range(1, len(s)):
        new = [None]*(s[t]+1)
        for d in range(s[t]+1):
            v = w[t][d]
            if v is not None:
                prev = [x for x in old[d:d+s[t-1]-s[t]+1] if x is not None]
                if prev:
                    new[d] = max(prev)+v
        old = new
    return max(x for x in old if x is not None)

def evaluate(q, k, l, kind, ell, j, moments):
    h = 11-q
    x = [sum(a*b for a,b in zip(v,ell)) for v in X]
    y = [[sum(C(d,i)*x[a+i] for i in range(d+1)) for d in range(13)] for a in range(15)]
    weights = [C(h,t) for t in range(j+1)]
    A,B = chains(q,j),chains(12,j)
    row = [(a,p) for a in range(1,q+1) for p in range(min(j,q-a)+1)]
    col = [(b,u) for b in range(1,(12 if kind else 1)+1) for u in range(min(j,12-b)+1)]
    def table(a,p,left):
        W=[]
        for t in range(j+1):
            w=[]
            for d in range(13 if left else q+1):
                forbidden = a>=k and d>=l if left else a>=l and d>=k
                if forbidden or a+d>12 or (t<=p and a+d>12-t):
                    w.append(None); continue
                v=0
                if t<=p and (left or kind):
                    v=weights[t]*(y[a+t][d]-(x[a+t] if kind else 0))
                for aa,bb,r,u,m in moments:
                    if left and aa==a and r<=p and u==t:
                        v+=m*C(d,bb)
                    if not left and bb==a and u<=p and r==t:
                        v-=m*C(d,aa)
                w.append(v)
            W.append(w)
        return W
    rw=[table(a,p,True) for a,p in row]
    cw=[table(b,u,False) for b,u in col]
    ra=[[opt(s,w) for w in rw] for s in B]
    cb=[[opt(s,w) for w in cw] for s in A]
    pa=[2*sum(weights[t]*(y[t][s[t]]-x[t]) for t in range(j+1)) if kind else 0 for s in A]
    pb=[(2 if kind else 1)*sum(weights[t]*y[t][s[t]] for t in range(j+1)) for s in B]
    def mult(s, pairs):
        return [C(s[p],a)-(C(s[p+1],a) if p<j else 0) for a,p in pairs]
    ma=[mult(s,row) for s in A];mb=[mult(s,col) for s in B]
    best=max(pa[a]+pb[b]+sum(m*v for m,v in zip(ma[a],ra[b]))+sum(m*v for m,v in zip(mb[b],cb[a])) for a,b in product(range(len(A)),range(len(B))))
    return len(A)*len(B),best

def main(path):
    z=iter(map(int,Path(path).read_text().split()))
    n=next(z)
    assert 1<=n<=100
    for _ in range(n):
        q,k,l,kind=[next(z) for i in range(4)]
        assert q in (7,8) and k>=1 and l>=1 and kind in (0,1)
        ell=[next(z) for i in range(4)]
        for j in range(1,12-q):
            m=next(z)
            assert 0<=m<=3000
            M=[tuple(next(z) for i in range(5)) for _ in range(m)]
            assert all(1<=a<=q and 1<=b<=(12 if kind else 1) and 0<=r<=j and 0<=t<=j for a,b,r,t,w in M)
            N,v=evaluate(q,k,l,kind,ell,j,M)
            print(f'q={q} K({k},{l})-free kind={kind} j={j} size chains={N} max={v}',flush=True)
            assert v<0
    assert next(z,None) is None
    print('PASS')

if __name__=='__main__':
    main(sys.argv[1])
