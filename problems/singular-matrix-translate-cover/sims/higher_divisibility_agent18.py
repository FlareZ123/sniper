#!/usr/bin/env python3
"""Exact bitset diagnostics for higher binary determinant-product divisibility.
No random search is a proof premise. Python 3 standard library only.
"""
from itertools import combinations, combinations_with_replacement, permutations
from random import Random


def valuation(x):
    return (x & -x).bit_length() - 1 if x else 10**9


def xor(xs):
    out = 0
    for x in xs:
        out ^= x
    return out


class Chart:
    def __init__(self, d, r):
        self.d, self.r = d, r
        self.N = 1 << (d*r)
        self.full = (1 << self.N) - 1
        self.var = []
        for j in range(d*r):
            b = 1 << j
            self.var.append((((1 << b)-1) << b) * (self.full // ((1 << (2*b))-1)))
        self.minors = [self.full]
        for s in range(1, min(d,r)+1):
            for I in combinations(range(d),s):
                for J in combinations(range(r),s):
                    self.minors.append(self.minor(I,J))

    def minor(self,I,J):
        terms = []
        for p in permutations(J):
            out = self.full
            for i,j in zip(I,p):
                out &= self.var[i*self.r+j]
            terms.append(out)
        return xor(terms)

    def weight(self, factors):
        out = self.full
        for f in factors:
            out &= f
        return out.bit_count()

    def random_form(self, rng):
        return xor(f for f in self.minors if rng.getrandbits(1))

    def det2(self,b0,b1):
        assert self.d == 2
        def lin(row,b):
            return xor(self.var[row*self.r+j] for j in range(self.r) if b>>j&1)
        return ((self.full^lin(0,b0)) & (self.full^lin(1,b1))) ^ (lin(0,b1)&lin(1,b0))

    def edge(self,a,b):
        assert self.d == 2 and a<b
        if b<2:
            return self.full
        if a<2:
            return self.var[(1-a)*self.r+b-2]
        return self.minor((0,1),(a-2,b-2))


def exponent(d,r,k):
    h=d+r-1-k
    p=(h*max(d,r)+d+r-1)//(d+r)
    if (d,r,k)!=(2,2,1):
        p=max(p,h//2+1)
    return p


def determinant_exponent(r,k):
    return 2*r-3*k if 2*k<=r else r+1-k


def arbitrary_exponent(r,k):
    if k==0:
        return 2*r
    return r-k if r%2==0 and 2*k<=r else r+1-k


def graph_witness(n,m):
    if 2*m<=n:
        E=[(2*i,2*i+1) for i in range(m)]
    else:
        p=n-m; L=2*m-n
        if L>=3:
            E=[tuple(sorted((i,(i+1)%L))) for i in range(L)]
            E += [(L+2*i,L+2*i+1) for i in range(p)]
        elif L==1:
            E=[(0,1),(1,2)]+[(3+2*i,4+2*i) for i in range(p-1)]
        else:
            E=[(2*i,2*i+1) for i in range(m-1)]+[(0,1)]
    assert len(E)==m and (0,1) in E
    E.remove((0,1))
    return E


def main():
    rng=Random(181206)
    total=0
    for d,r in [(2,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(3,3),(3,4),(4,4)]:
        c=Chart(d,r); checked=0
        for k in range(d+r-1):
            for _ in range(160):
                fs=[c.random_form(rng) for _ in range(k)]
                assert valuation(c.weight(fs))>=exponent(d,r,k),(d,r,k,c.weight(fs))
                fs=[rng.choice(c.minors) for _ in range(k)]
                assert valuation(c.weight(fs))>=exponent(d,r,k),(d,r,k,c.weight(fs))
                checked+=2
            if d==2:
                for _ in range(160):
                    fs=[c.det2(rng.randrange(1<<r),rng.randrange(1<<r)) for _ in range(k)]
                    assert valuation(c.weight(fs))>=determinant_exponent(r,k),(r,k,c.weight(fs))
                    fs=[c.random_form(rng) for _ in range(k)]
                    assert valuation(c.weight(fs))>=arbitrary_exponent(r,k),(r,k,c.weight(fs))
                    checked+=2
                w=c.weight(c.edge(a,b) for a,b in graph_witness(r+2,k+1))
                assert valuation(w)==determinant_exponent(r,k),(r,k,w)
                if 1<=k<=r//2:
                    groups=[[] for _ in range(k)]
                    for i in range(r//2):
                        groups[i%k].append(c.minor((0,1),(2*i,2*i+1)))
                    w=c.weight(xor(g) for g in groups)
                assert valuation(w)==arbitrary_exponent(r,k),(r,k,w)
                checked+=2
                if r<=3:
                    ds=[c.det2(a,b) for a in range(1<<r) for b in range(1<<r)]
                    for fs in combinations_with_replacement(ds,k):
                        assert valuation(c.weight(fs))>=determinant_exponent(r,k),(r,k,fs)
                        checked+=1
            # Random Schur-span words, each a sum of products.
            h=d+r-1-k
            if h>=2:
                for _ in range(100):
                    terms=[]
                    for _ in range(rng.randrange(1,9)):
                        f=c.full
                        for _ in range(k):
                            f &= c.random_form(rng)
                        terms.append(f)
                    w=xor(terms).bit_count()
                    assert w==0 or w>=3*(1<<(h-1)),(d,r,k,w)
                    checked+=1
        total+=checked
        print(f'PASS {d}x{r} checks={checked}')
    c=Chart(2,4)
    assert c.weight([c.minor((0,1),(0,1)),c.minor((0,1),(2,3))])==36
    print(f'PASS total={total}; mod-eight counterexample count=36')


if __name__=='__main__':
    main()
