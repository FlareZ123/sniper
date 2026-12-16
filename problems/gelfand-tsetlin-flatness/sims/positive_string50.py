#!/usr/bin/env python3
"""Exact rational replay of the extended positive-charge Gram lemma.
No modular group-algebra rank computation; verifies actual hook ratios and
triangular reduction, including nonempty same-residue removable sets.
"""
from fractions import Fraction as Q
from itertools import product, permutations
from math import prod, factorial
from functools import lru_cache
import argparse


def partitions(n, cap=None):
    if n == 0:
        yield ()
    else:
        for a in range(min(n, n if cap is None else cap), 0, -1):
            for b in partitions(n-a, a):
                yield (a,) + b


def corners(lam):
    # Row and content, zero-based row/column.
    A = [(r, (lam[r] if r < len(lam) else 0)-r)
         for r in range(len(lam)+1) if r == 0 or r == len(lam) or lam[r-1] > lam[r]]
    R = [(r, lam[r]-1-r) for r in range(len(lam))
         if r+1 == len(lam) or lam[r] > lam[r+1]]
    return A, R


def add(lam, row):
    l = list(lam)
    if row == len(l): l.append(1)
    else: l[row] += 1
    return tuple(l)


@lru_cache(None)
def dim(lam):
    hooks = [a-c+sum(b>c for b in lam[r+1:]) for r,a in enumerate(lam) for c in range(a)]
    h = prod(hooks)
    f = factorial(sum(lam))
    assert f % h == 0
    return f//h


def red(v, p):
    assert v.denominator % p, (v, p)
    return v.numerator * pow(v.denominator, -1, p) % p


def check(lam, p, i, s, A, R, moments, weights):
    d = sum(c % p == i for _,c in A) - sum(c % p == i for _,c in R)
    assert 1 <= s <= d
    pts = [(r,c,c-i,weights[c]) for r,c in A if c%p==i]
    caps = tuple(d-t for t in range(1,s+1))
    basis = sorted(product(*(range(cap+1) for cap in caps)), key=lambda a:(sum(a),a))
    N = prod(cap+1 for cap in caps)
    assert len(basis) == N
    pathweights=[]
    for C in permutations(pts,s):
        x=tuple(t[2] for t in C)
        dl=prod(x[b]-x[a] for a in range(s) for b in range(a+1,s))
        v=prod(t[3] for t in C) * prod(Q((x[b]-x[a])**2,(x[b]-x[a])**2-1)
              for a in range(s) for b in range(a+1,s))
        L=lam
        for row,c,_,_ in C:
            assert (row,c) in corners(L)[0]
            L=add(L,row)
        exact=Q(dim(L),prod(range(sum(lam)+1,sum(lam)+s+1))*dim(lam))
        assert v==exact
        pathweights.append((x,v/dl))
    # Exact rational moments of the crossed trace, cached by exponent vector.
    @lru_cache(None)
    def gram(exp):
        return red(sum((v*prod(xj**aj for xj,aj in zip(x,exp)) for x,v in pathweights),Q(0)),p)
    diag=(-1)**(s*(s-1)//2)*moments[d-1]**s % p
    assert diag
    for u,a in enumerate(basis):
        for v,ap in enumerate(basis[:u+1]):
            b=tuple(c-z for c,z in zip(caps,ap))
            x=gram(tuple(z+t for z,t in zip(a,b)))
            assert x==(diag if u==v else 0),(lam,p,i,s,a,ap,x)
    return N, len(pathweights), gram.cache_info().currsize


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-n',type=int,default=16);ap.add_argument('--max-d',type=int,default=4)
    args=ap.parse_args()
    count=rows=paths=entries=rem=rem_multi=0
    examples=[]
    for n in range(args.max_n+1):
        for lam in partitions(n):
            A,R=corners(lam)
            weights={c:Q(prod(c-r for _,r in R),prod(c-a for _,a in A if a!=c)) for row,c in A}
            assert sum(weights.values())==1
            for row,c in A: assert weights[c]==Q(dim(add(lam,row)),(n+1)*dim(lam))
            for p in (2,3,5,7):
                for i in range(p):
                    ai=sum(c%p==i for _,c in A);ri=sum(c%p==i for _,c in R);d=ai-ri
                    if d<=0: continue
                    mu=[red(sum((weights[c]*(c-i)**j for _,c in A if c%p==i),Q(0)),p) for j in range(ai+2)]
                    assert mu[d-1] and not any(mu[d:]), (lam,p,i,mu)
                    if d>args.max_d: continue
                    for s in range(1,d+1):
                        N,L,E=check(lam,p,i,s,A,R,mu,weights)
                        count+=1;rows+=N;paths+=L;entries+=E
                        if ri:
                            rem+=1
                            if s>=2:
                                rem_multi+=1
                                if len(examples)<8: examples.append((lam,p,i,ai,ri,s,N))
        print(n,count,rows,paths,entries,rem,rem_multi,flush=True)
    print('PASS',count,'Gram matrices;',rows,'basis rows;',paths,'path terms;',entries,'crossed moments;',rem,'with removables;',rem_multi,'multi-step with removables')
    print('examples',examples)

if __name__=='__main__':main()
