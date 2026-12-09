#!/usr/bin/env python3
"""Literal finite-group checks for Agent 23's exponential rank lower bound.
The argument in the manuscript is general; these are finite diagnostics only.
"""
from itertools import product
from math import prod
from random import Random


class Group:
    def __init__(self, d, e, split):
        self.d, self.e, self.split = d, e, split
        self.mods = [2**e] * (d+1 if split else 1) + [2**(e+2**i) for i in range(d)]
        self.zero = tuple(0 for _ in self.mods), 0
        self.order = prod(self.mods) * 2**d
        self.rank = 2*d+1 if split else d+1+(d+1)//2
        self.v = e*(2*d+1 if split else d+1)-1+2**d

    def c(self, x, y):
        return 0 if self.split else sum(((x >> i) & 1)*((y >> (i+1)) & 1) for i in range(0,self.d-1,2)) % 2

    def mul(self, g, h):
        (a,x),(b,y)=g,h
        bits = [(x>>i)&1 for i in range(self.d)]
        central = a[0]+b[0]+2**(self.e-1)*self.c(x,y)
        off = self.d+1 if self.split else 1
        central -= sum(bits[i]*b[1+i] for i in range(self.d))
        res = [central]
        if self.split:
            res.extend(a[1+i]+(-1)**bits[i]*b[1+i] for i in range(self.d))
        res.extend(a[off+i]+(-1)**bits[i]*b[off+i] for i in range(self.d))
        return tuple(v%m for v,m in zip(res,self.mods)),x^y

    def pow(self,g,k):
        h=self.zero
        while k:
            if k&1: h=self.mul(h,g)
            k//=2
            if k: g=self.mul(g,g)
        return h

    def elements(self):
        return product(product(*(range(m) for m in self.mods)), range(2**self.d))

    def torsion(self):
        return [(tuple(b*(m//2) for b,m in zip(bits,self.mods)),0)
                for bits in product(range(2),repeat=len(self.mods))]

    def check(self):
        counts=[0]*2**self.d
        roots=[]
        for g in self.elements():
            if self.pow(g,2**self.e)==self.zero:
                counts[g[1]]+=1
            if self.pow(g,2)==self.zero:
                roots.append(g)
        base=self.e*(2*self.d+1 if self.split else self.d+1)-1
        assert counts==[2**(base+1)]+[2**(base+x) for x in range(1,2**self.d)]
        assert sum(counts)==2**self.v
        assert self.order==sum(counts)*2**self.d
        rng=Random(self.e*100+self.d*10+self.split)
        elems=lambda: (tuple(rng.randrange(m) for m in self.mods),rng.randrange(2**self.d))
        for _ in range(1000):
            a,b,c=(elems() for _ in range(3))
            assert self.mul(self.mul(a,b),c)==self.mul(a,self.mul(b,c))
        if self.split:
            # For each possible projected subspace J, use all its vectors to
            # test the fixed torsion count, establishing the rank upper bound.
            subspaces={frozenset([0])}
            for x in range(1,2**self.d):
                subspaces |= {J|frozenset(y^x for y in J) for J in subspaces}
            torsion=self.torsion()
            for J in subspaces:
                fixed=sum(all(self.mul(t,(self.zero[0],x))==self.mul((self.zero[0],x),t) for x in J) for t in torsion)
                assert fixed*len(J)==2**self.rank
            assert len(torsion)==2**self.rank
        else:
            torsion=self.torsion()
            for t in torsion:
                for x in range(2**self.d):
                    assert self.mul(t,(self.zero[0],x))==self.mul((self.zero[0],x),t)
            # Literal commuting root pairs: every projected pair is isotropic.
            pairs=product(roots,repeat=2) if len(roots)<=1024 else ((rng.choice(roots),rng.choice(roots)) for _ in range(30000))
            for a,b in pairs:
                if self.mul(a,b)==self.mul(b,a):
                    assert self.c(a[1],b[1])==self.c(b[1],a[1])
            even=sum(1<<i for i in range(0,self.d,2))
            J=[x for x in range(2**self.d) if x & ~even==0]
            assert len(J)*len(torsion)==2**self.rank
            for x in J:
                for y in J:
                    assert self.mul((self.zero[0],x),(self.zero[0],y))==(self.zero[0],x^y)
        print(f'split={self.split} d={self.d} e={self.e} order={self.order} roots={sum(counts)} rank={self.rank} valuation={self.v}')

if __name__=='__main__':
    for split in (True,False):
        for d,e in [(0,1),(1,1),(2,1),(3,1),(1,2),(2,2),(1,3)]:
            Group(d,e,split).check()
    print('All literal diagnostics passed.')
