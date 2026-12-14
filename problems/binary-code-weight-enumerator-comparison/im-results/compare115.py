#!/usr/bin/env python3
"""Exact finite diagnostics for Agent 115's symbolic COMPARE reductions."""
from collections import Counter
from itertools import product
from math import comb
from random import Random


def parity(x):
    return x.bit_count() & 1

def block(vs, table, z):
    """Affine parity columns (mask, constant), integer offset."""
    vs = tuple(vs) + (z,)
    k = len(vs)
    out, offset = [], 0
    for s in range(1, 1 << k):
        c = -(16 // (1 << k)) * sum(
            ((y >> (k-1)) & 1) * ((table >> (y & ((1 << (k-1))-1))) & 1)
            * (-1 if parity(y & s) else 1) for y in range(1 << k))
        mask = sum(1 << v for j,v in enumerate(vs) if (s >> j) & 1)
        out.extend([(mask, int(c < 0))] * abs(c))
        offset += max(0, -c)
    return out, offset

def wt(cols, u):
    return sum(parity(mask & u) ^ c for mask,c in cols)

def pred(vs, table, u):
    return (table >> sum(((u >> v)&1) << j for j,v in enumerate(vs))) & 1

def words(rows):
    a = [0]
    for r in rows:
        a += [v ^ r for v in a]
    return a

def weight_enum(rows):
    w = words(rows)
    assert len(set(w)) == len(w)
    return Counter(v.bit_count() for v in w)

def codepair(n, constraints):
    m = len(constraints)
    N = n+m
    cols, M = [(0,1)], 1+N
    for j,(vs,table) in enumerate(constraints):
        b,c = block(vs,table,n+j)
        cols += b
        M += c
    for j in range(N):
        cols += [(1 << j,0), (1 << j,1)]
    c = sum(a << i for i,(g,a) in enumerate(cols))
    T = [sum(((g >> j)&1) << i for i,(g,a) in enumerate(cols)) for j in range(N)]
    K = [T[j] ^ (T[0] if j >= n else 0) for j in range(1,N)]
    return K+[c], K+[c^T[0]], M

def delta(n,constraints):
    return sum((1 if not (u&1) else -1) for u in range(1<<n)
               if all(pred(vs,table,u) for vs,table in constraints))

def phasecode(n, qs):
    """q_j are lists of distinct monomial masks in the n base variables."""
    N=n+len(qs)
    f={1}
    for j,q in enumerate(qs):
        for mask in q:
            g=mask | (1 << (n+j))
            if g in f: f.remove(g)
            else: f.add(g)
    mult=Counter()
    for s in f:
        d=s.bit_count()
        assert 1 <= d <= 3
        t=s
        while t:
            mult[t] += (1 if t.bit_count()&1 else -1)*(1 << (3-d))
            t=(t-1)&s
    cols=[(g,0) for g,m in mult.items() for _ in range(m%8)]
    cols += [(1<<j,0) for j in range(N) for _ in range(8)]
    return cols, N

def tag(C,k,i):
    n=len(C); L=n+1; H=8*L; t=1<<k
    cols=[x for g in C for x in (g,g^t)] + [t]*H
    ab=[(2,2),(4,2)] if i==0 else [(3,1),(3,3)]
    for j,(a,b) in enumerate(ab):
        h=1<<(k+1+j)
        cols += [h]*(a*L) + [h^t]*(b*L)
    return cols

def poly_mul(a,b):
    c=Counter()
    for i,x in a.items():
        for j,y in b.items(): c[i+j]+=x*y
    return +c

def enum_cols(C,k):
    return Counter(sum(parity(g&u) for g in C) for u in range(1<<k))

def eval_q(c,a,b,u):
    return (c+sum(ai for j,ai in enumerate(a) if (u>>j)&1)
            +2*sum(v for (j,k),v in b.items() if (u>>j)&1 and (u>>k)&1))%4

def compress_q(n,F):
    c=F(0)%4
    a=[(F(1<<j)-c)%4 for j in range(n)]
    b={}
    for j in range(n):
        for k in range(j+1,n):
            v=(F((1<<j)|(1<<k))-a[j]-a[k]-c)%4
            assert v in (0,2)
            b[j,k]=v//2
    return c,a,b

def cmul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
I=[(1,0),(0,1),(-1,0),(0,-1)]

def gauss(c,a,b):
    scale=(1,0)
    while a:
        m=len(a)-1; p=a[m]
        ell=sum((b.get((j,m),0)&1)<<j for j in range(m))
        A=lambda u:eval_q(c,a,b,u)
        if p%2:
            scale=cmul(scale,(1,I[p][1]))
            c,a,b=compress_q(m,lambda u:A(u)-p*parity(ell&u))
        elif ell==0:
            if p==2:return (0,0)
            scale=cmul(scale,(2,0)); c,a,b=compress_q(m,A)
        else:
            k=(ell&-ell).bit_length()-1
            def F(u):
                v=(u&((1<<k)-1))|((u>>k)<<(k+1))
                v|=(p//2 ^ parity(v&ell))<<k
                return A(v)
            scale=cmul(scale,(2,0)); c,a,b=compress_q(m-1,F)
    return cmul(scale,I[c%4])

def main():
    rng=Random(11520261214)
    tables=rows=0
    for k in range(4):
        for table in range(1<<(1<<k)):
            vs=tuple(range(k));cols,M=block(vs,table,k);tables+=1
            assert len(cols)<=240
            for u in range(1<<(k+1)):
                assert wt(cols,u)==M+8*((u>>k)&1)*pred(vs,table,u)
                rows+=1
    for _ in range(500):
        n=rng.randrange(1,6);m=rng.randrange(0,4)
        P=[]
        for j in range(m):
            k=rng.randrange(0,min(3,n)+1)
            P.append((rng.sample(range(n),k),rng.randrange(1<<(1<<k))))
        A,B,M=codepair(n,P);a,b=weight_enum(A),weight_enum(B)
        D=delta(n,P); target={M+8*j:D*(-1)**j*comb(m,j) for j in range(m+1)}
        assert all(a[t]-b[t]==target.get(t,0) for t in a.keys()|b.keys()|target.keys())
    for _ in range(400):
        n=rng.randrange(1,7);m=rng.randrange(0,4)
        mon=[v for v in range(1<<n) if v.bit_count()<=2]
        qs=[rng.sample(mon,rng.randrange(len(mon)+1)) for j in range(m)]
        cols,N=phasecode(n,qs)
        residues=Counter()
        for u in range(1<<N):
            f=u&1
            for j,q in enumerate(qs):
                f ^= ((u>>(n+j))&1) & (sum((u&s)==s for s in q)&1)
            w=wt(cols,u)%8
            assert w==4*f
            residues[w]+=1
        D=sum(1 if not(u&1) else -1 for u in range(1<<n)
              if all(not(sum((u&s)==s for s in q)&1) for q in qs))
        assert residues[0]-residues[4]==(1<<m)*D
    for _ in range(200):
        k=rng.randrange(0,6)
        C=[1<<j for j in range(k)]
        if k:C += [rng.randrange(1,1<<k) for _ in range(rng.randrange(0,5))]
        n=len(C);L=n+1;H=8*L
        a,b=[enum_cols(tag(C,k,i),k+3) for i in range(2)]
        c=poly_mul(poly_mul(Counter({2*w:m for w,m in enum_cols(C,k).items()}),
                            {0:1,4*L:1}),{0:1,6*L:1})
        c[H+n+4*L]+=1<<(k+1);c[H+n+6*L]+=1<<(k+1)
        assert a==b==c
        tags=[]
        for i in range(2):
            M=Counter(tag(C,k,i));t=1<<k
            assert M[t]==H and sum(v==H for v in M.values())==1
            tags.append(sorted(tuple(sorted((v,M[g^t]))) for g,v in M.items() if L<=v<H and g<(g^t)))
        assert tags[0]!=tags[1]
    for _ in range(1000):
        n=rng.randrange(0,10);c=rng.randrange(4)
        a=[rng.randrange(4) for j in range(n)]
        b={(j,k):rng.randrange(2) for j in range(n) for k in range(j+1,n)}
        vals=Counter(eval_q(c,a,b,u) for u in range(1<<n))
        assert gauss(c,a,b)==(vals[0]-vals[2],vals[1]-vals[3])
    print(f'PASS: {tables} exhaustive local truth tables, {rows} local assignments; 500 whole-enumerator identities, 400 eighth-root phase systems, 200 tagged-code pairs, 1000 exact Gaussian sums')

if __name__=='__main__':main()
