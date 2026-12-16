#!/usr/bin/env python3
"""Literal eleven-point rank-three witness. No external dependencies.
Sign strings are indexed by lexicographically sorted triples. All polynomial
identities use exact binary coefficient masks, not numerical evaluation."""
from itertools import combinations, permutations, product
from functools import lru_cache
from collections import Counter

COLS=((1,0,0),(1,0,1),(1,0,4),(1,1,0),(1,1,1),(1,2,2),(1,2,4),(1,7,6),(0,1,0),(0,1,5),(0,0,1))
SIGN='0+++++++0+++++++0++-+0++0-+-++-+-++++++-0+++++++++++0+--0+++---0++-++++++++++++++--+-+---+-+0-+0++--0--++-------++0-+++++-0++++----+-+++--+-++------0++----++-------0'
NB='ABC ABK ACK ADI AEF AHJ BCK BDH BEI CEJ CFH CGI DEK DGJ FGK IJK'.split()
TRIPLES=tuple(combinations(range(11),3))
TABLE={I:{'+':1,'-':-1,'0':0}[v] for I,v in zip(TRIPLES,SIGN)}

def poly_mul(a,b):
    p=0
    while b:
        if b&1:p^=a
        b>>=1;a<<=1
    return p

def mul8(a,b):
    p=poly_mul(a,b)
    while p.bit_length()>3:p^=11<<(p.bit_length()-4)
    return p

def det(cols,mul):
    ans=0
    for p in permutations(range(3)):
        t=1
        for i,j in enumerate(p):t=mul(t,cols[j][i])
        ans^=t
    return ans

@lru_cache(None)
def chi(I):
    if len(set(I))!=3:return 0
    return (-1)**sum(I[i]>I[j] for i in range(3) for j in range(i+1,3))*TABLE[tuple(sorted(I))]

def verify():
    assert len(SIGN)==165
    assert len(set(COLS))==11
    assert all(v and next(a for a in v if a)==1 for v in COLS)
    for a,b,c in product(range(8),repeat=3):
        assert mul8(mul8(a,b),c)==mul8(a,mul8(b,c))
        assert mul8(a,b^c)==mul8(a,b)^mul8(a,c)
    for a,b in product(range(8),repeat=2):assert mul8(a,b)==mul8(b,a)
    for a in range(8):
        assert mul8(a,0)==0 and mul8(a,1)==a
        if a:assert any(mul8(a,b)==1 for b in range(8))
    assert [''.join(chr(65+i) for i in I) for I in TRIPLES if not det([COLS[i] for i in I],mul8)]==NB
    for I in product(range(11),repeat=3):assert bool(chi(I))==bool(det([COLS[i] for i in I],mul8))
    for x,a,b,c,d in product(range(11),repeat=5):
        v=(chi((x,a,b))*chi((x,c,d)),-chi((x,a,c))*chi((x,b,d)),chi((x,a,d))*chi((x,b,c)))
        assert v==(0,0,0) or (-1 in v and 1 in v),(x,a,b,c,d,v)
    print('11 point witness: 149 bases, 16 nonbases, 1331 ordered supports, 161051 ordered GP relations PASS')

# c is X, c+1 is X+1; columns F,G,H scaled respectively by
# 1+c, 1+c, c. All entries now lie in F2[X].
POLY_COLS=((1,0,0),(1,0,1),(1,0,2),(1,1,0),(1,1,1),(3,1,1),(3,1,6),(2,1,3),(0,1,0),(0,1,3),(0,0,1))
FACTORS=((2,'c'),(3,'(c+1)'),(7,'(Q c)'),(13,'(P c)'))
def factorizations():
    counts=Counter();out={}
    for I in TRIPLES:
        v=det([POLY_COLS[i] for i in I],poly_mul)
        assert bool(v)==bool(TABLE[I]);name=''.join(chr(65+i) for i in I)
        if not v:out[I]='0';counts['0']+=1;continue
        factors=[];p=v
        for f,s in FACTORS:
            while p.bit_length()>=f.bit_length():
                q=0;r=p
                while r.bit_length()>=f.bit_length():
                    j=r.bit_length()-f.bit_length();q^=1<<j;r^=f<<j
                if r:break
                factors.append(s);p=q
        assert p==1,(I,v,p)
        expr=' * '.join(factors) if factors else '1'
        out[I]=expr;counts[expr]+=1
    print('symbolic determinant counts',dict(counts))
    assert out[(0,2,3)]=='c'
    assert out[(0,3,7)]=='(c+1)'
    assert out[(0,4,6)]=='(Q c)'
    assert out[(4,6,7)]=='(P c)'
    return out

if __name__=='__main__':verify();factorizations()
