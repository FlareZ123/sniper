#!/usr/bin/env python3
"""Exact elementary binary-code certificate for semisimple prime-pair lifting.

For p=17,23, enumerate every even cyclic coset of each of the two minimal
nontrivial binary cyclic codes. Check a maximum-weight representative with
zero-coordinate rank deficiency <=1. All arithmetic is XOR over F_2.
"""
from collections import Counter
from itertools import combinations

def mul(a,b):
    z=0
    while b:
        if b&1: z^=a
        a<<=1;b>>=1
    return z

def rem(a,b):
    while a.bit_length()>=b.bit_length():
        a^=b<<(a.bit_length()-b.bit_length())
    return a

def rank(words):
    piv={}
    for w in words:
        while w:
            h=w.bit_length()-1
            if h in piv:w^=piv[h]
            else:piv[h]=w;break
    return len(piv)

def poly(*exponents): return sum(1<<j for j in exponents)

FACTORS={
17:(poly(8,5,4,3,0),poly(8,7,6,4,2,1,0)),
23:(poly(11,9,7,6,5,1,0),poly(11,10,6,5,4,2,0)),
}

for p,(a,b) in FACTORS.items():
    k=(p-1)//2
    assert mul(a,b)==(1<<p)-1
    # Verify both factors irreducible by trial division through every monic
    # polynomial of degree at most half the factor degree.
    for g in (a,b):
        assert g.bit_length()==k+1
        for j in range(1,k//2+1):
            assert all(rem(g,(1<<j)|h)!=0 for h in range(1<<j))
    for g in (a,b):
        base=mul(3,g)
        rows=[base<<i for i in range(k)]
        assert rows[-1]<(1<<p) and rank(rows)==k
        code=[0]
        for row in rows:code += [w^row for w in code]
        mask=(1<<p)-1
        assert all(w.bit_count()%2==0 for w in code)
        assert all(((w<<1)&mask)|(w>>(p-1)) in set(code) for w in rows)
        other=mul(3,b if g==a else a)
        others=[0]
        for j in range(k):others += [w^(other<<j) for w in others]
        assert rank(rows+[other<<j for j in range(k)])==p-1
        cols=[sum(((row>>i)&1)<<j for j,row in enumerate(rows)) for i in range(p)]
        hist=Counter(); minmax=p
        for t in others:
            # Only compute ranks among the highest-weight words; this also
            # certifies the exact covering radius statistic in the printout.
            n=min(p-(t^w).bit_count() for w in code)
            deficit=min(n-rank(cols[i] for i in range(p) if not((t^w)>>i)&1) for w in code if p-(t^w).bit_count()==n)
            assert deficit<=1,(p,g,t,n,deficit)
            hist[n,deficit]+=1
        print('p',p,'factor',hex(g),'words',len(code),'cosets',len(others),'(min zeros, min deficiency among max weight):',sorted(hist.items()),flush=True)
