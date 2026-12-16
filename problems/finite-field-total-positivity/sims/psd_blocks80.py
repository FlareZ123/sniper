#!/usr/bin/env python3
"""Independent exact enumeration of normalized matrices over F3,F7.
All principal minors are computed by modular Gaussian elimination; no block
classification is used by exhaustive search. Compare rank polynomials to the
labelled-component/Stirling recurrence. No external dependencies.
"""
from collections import Counter
from itertools import combinations, product
from math import comb
import argparse


def rank_det(a, p):
    n = len(a)
    a = [list(row) for row in a]
    r, d = 0, 1
    for j in range(n):
        i = next((i for i in range(r, n) if a[i][j] % p), None)
        if i is None:
            continue
        if i != r:
            a[r], a[i] = a[i], a[r]
            d = -d
        x = a[r][j] % p
        d = d * x % p
        inv = pow(x, -1, p)
        for k in range(r + 1, n):
            v = a[k][j] * inv % p
            for l in range(j, n):
                a[k][l] = (a[k][l] - v * a[r][l]) % p
        r += 1
    return r, d % p if r == n else 0


def exhaustive(p, max_n, local_limit=None, compressed=False):
    sq = {a*a % p for a in range(p)}
    vals = [a for a in range(p) if (1-a*a) % p in sq
            and (not compressed or a not in (1, p-1))]
    hist = [Counter() for _ in range(max_n+1)]
    hist[0][0] = 1
    def recurse(a):
        n = len(a)
        if n == max_n:
            return
        cap = min(n, (local_limit or max_n)-1)
        subsets = [s for k in range(2,cap+1) for s in combinations(range(n),k)]
        for v in product(vals, repeat=n):
            b = [row+[v[i]] for i,row in enumerate(a)] + [list(v)+[1]]
            if any(rank_det([[b[i][j] for j in s+(n,)] for i in s+(n,)], p)[1] not in sq
                   for s in subsets):
                continue
            hist[n+1][rank_det(b,p)[0]] += 1
            recurse(b)
    recurse([])
    return hist


def convolve(a,b):
    c=Counter()
    for i,x in a.items():
        for j,y in b.items():
            c[i+j]+=x*y
    return c


def formulas(p,N):
    blocks = {1:{1:1}} if p == 3 else {1:{1:1},2:{2:2},3:{2:12,3:4},4:{2:24}}
    g=[Counter({0:1})]+[Counter() for _ in range(N)]
    for n in range(1,N+1):
        for k,B in blocks.items():
            if k<=n:
                for r,c in convolve(B,g[n-k]).items():
                    g[n][r]+=comb(n-1,k-1)*c
    S=[[0]*(N+1) for _ in range(N+1)]; S[0][0]=1
    for n in range(1,N+1):
        for k in range(1,n+1):
            S[n][k]=k*S[n-1][k]+S[n-1][k-1]
    norm=[Counter() for _ in range(N+1)]
    allm=[Counter() for _ in range(N+1)]
    for n in range(N+1):
        for k in range(n+1):
            for r,c in g[k].items():
                norm[n][r]+=S[n][k]*2**(n-k)*c
        for k in range(n+1):
            for r,c in norm[k].items():
                allm[n][r]+=comb(n,k)*((p-1)//2)**k*c
        # Independently derived all-odd-field rank-1/2 formulas.
        assert allm[n][1] == (p**n-1)//2
        M=(p*p+1)//2; L=(p+1)//2
        assert allm[n][2] == (M**n-1-L*(p**n-1))//(2*(p+1))
    return g,norm,allm


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--n3',type=int,default=6)
    parser.add_argument('--n7',type=int,default=5)
    parser.add_argument('--compressed7',type=int,default=6)
    args=parser.parse_args()
    for p,n,cmax in [(3,args.n3,args.n3),(7,args.n7,args.compressed7)]:
        g,norm,allm=formulas(p,max(n,cmax,10))
        raw=exhaustive(p,n)
        truncated=exhaustive(p,n,local_limit=3 if p==3 else 4)
        comp=exhaustive(p,cmax,compressed=True)
        assert raw==norm[:n+1],(p,raw,norm)
        assert truncated==raw,(p,truncated,raw)
        assert comp==g[:cmax+1],(p,comp,g)
        print('p=',p,'literal all-minor ranks and local-minor ranks agree through',n,
              '; compressed full-minor ranks agree through',cmax,flush=True)
        for k in range(n+1):
            print('n=',k,'normalized=',dict(sorted(norm[k].items())),
                  'total=',sum(allm[k].values()),'all ranks=',dict(sorted(allm[k].items())),flush=True)
        print('predicted counts n=0..10:',[sum(x.values()) for x in allm[:11]],flush=True)
    print('PASS',flush=True)
if __name__=='__main__':
    main()
