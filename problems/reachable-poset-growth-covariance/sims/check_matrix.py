#!/usr/bin/env python3
"""Exact PSD matrix-weight covariance regression; no floating-point arithmetic."""
from fractions import Fraction as F
from functools import lru_cache
from math import comb
from check_covariance import ideals, sub, maxima, posets

D = 4
# Channels: forest, dust, sparse t2, generic with holes.
t = ((1,1,1,1),(2,0,0,1),(0,0,3,0),(0,0,0,2),(0,0,1,0),(0,0,0,4),(0,0,0,1))
def diag(v): return tuple(tuple(v[i] if i==j else 0 for j in range(D)) for i in range(D))
I = diag([1]*D)
Z0 = diag([0]*D)
def add(a,b): return tuple(tuple(a[i][j]+b[i][j] for j in range(D)) for i in range(D))
def mul(a,b): return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(D)) for j in range(D)) for i in range(D))
def inv(a):
    g=[list(map(F,row))+list(I[i]) for i,row in enumerate(a)]
    for i in range(D):
        j=next(j for j in range(i,D) if g[j][i]);g[i],g[j]=g[j],g[i]
        v=g[i][i];g[i]=[x/v for x in g[i]]
        for k in range(D):
            if k!=i:
                v=g[k][i];g[k]=[x-v*y for x,y in zip(g[k],g[i])]
    return tuple(tuple(row[D:]) for row in g)
@lru_cache(None)
def w(c):
    n,m=len(c),len(maxima(c))
    return tuple(sum(comb(n-m,j)*t[m+j][k] for j in range(n-m+1)) for k in range(D))
@lru_cache(None)
def support(c):
    return tuple(all(w(sub(c,p))[k]>0 for p in c) for k in range(D))
@lru_cache(None)
def a(c):
    s=support(c);v=w(c)
    # PSD arbitrary block on inactive channels. Vary it by isotype to
    # exhibit genuinely noncommuting singular-coupling data.
    b=[1+(i+1)*(len(c)+sum(p.bit_count() for p in c))%5 for i in range(D)]
    return tuple(tuple((v[i] if i==j else 0) if s[i] or s[j] else (int(i==j)+b[i]*b[j]) for j in range(D)) for i in range(D))
@lru_cache(None)
def z(c):
    v=Z0
    for s in ideals(c): v=add(v,a(sub(c,s)))
    return v
@lru_cache(None)
def zi(c): return inv(z(c))
@lru_cache(None)
def lam(n): return tuple(sum(comb(n,j)*t[j][k] for j in range(n+1)) for k in range(D))
@lru_cache(None)
def history(c):
    if not c: return I
    out=None
    for i in maxima(c):
        h=sub(c,((1<<len(c))-1)^(1<<i))
        past=sub(c,c[i]);g=mul(a(past),mul(zi(h),history(h)))
        if out is None: out=g
        else: assert out==g,(c,i,out,g)
    # Check every entry, including off-diagonal zero and inactive channels.
    ex=[]
    for k in range(D):
        num=1
        for p in c: num*=w(sub(c,p))[k]
        den=1
        for n in range(len(c)): den*=lam(n)[k]
        ex.append(F(num,den))
    assert out==diag(ex),(c,out,ex)
    return out
def main():
    states=swaps=active=0
    for n in range(6):
        for c in posets(n):
            h=history(c); states+=1;swaps+=len(maxima(c))
            s=support(c);wc=w(c);lc=lam(n);ac=a(c);zc=z(c)
            for k,yes in enumerate(s):
                assert bool(h[k][k])==yes
                if yes:
                    active+=1
                    assert all(ac[i][k]==(wc[k] if i==k else 0) for i in range(D))
                    assert all(zc[i][k]==(lc[k] if i==k else 0) for i in range(D))
    c=(0,1); d=(0,1,3)
    assert mul(a(c),a(d))!=mul(a(d),a(c)),(a(c),a(d))
    print('Exact states, last-vertex histories, active channels:',states,swaps,active)
    print('Explicit noncommuting weight pair:')
    print(a(c));print(a(d))

if __name__=='__main__':main()
