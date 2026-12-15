#!/usr/bin/env python3
"""Independent F2 witness test in quotient coordinates, both orientations.
Uses a canonical 8-coordinate RREF state with symmetric colors and exact
submask enumeration. No heuristic or search-depth cutoff.
"""
from functools import lru_cache

M = (
    '01001110000011', '01011010000110', '01000110001110',
    '11000110000000', '00111001000001', '00011011010111',
    '00100101001001', '00000111011111', '00000000111111',
    '10000111010001', '10000000110001', '10010011010100',
    '11111000100001', '11110000101100',
)
I=(0,1,2,3,4,5,8)
INV=(
    (0,0,-1,1,0,0,0),(0,1,0,0,0,-1,0),(0,0,0,0,1,-1,0),
    (-1,0,1,0,0,1,0),(1,0,-1,0,0,0,0),(0,-1,1,0,0,1,0),
    (0,0,0,0,0,0,1),
)

def encode(s): return sum(int(x)<<i for i,x in enumerate(s))
def xor_all(vs):
    y=0
    for v in vs:y^=v
    return y

def append_basis(b,v):
    """Reduced, descending highest-pivot canonical basis."""
    for u in b:
        if v>>(u.bit_length()-1)&1:v^=u
    if not v:return b
    j=v.bit_length()-1
    return tuple(sorted([v]+[u^v if u>>j&1 else u for u in b],reverse=True))

def rank(xs):
    b=()
    for x in xs:b=append_basis(b,x)
    return len(b)

def check_exact():
    a=[[int(x) for x in r] for r in M]
    b=[[a[i][j] for j in I] for i in I]
    assert all(sum(b[i][k]*INV[k][j] for k in range(7))==(i==j) for i in range(7) for j in range(7))
    coeff=[[sum(a[i][I[k]]*INV[k][j] for k in range(7)) for j in range(7)] for i in range(14)]
    assert all(sum(coeff[i][k]*a[I[k]][j] for k in range(7))==a[i][j] for i in range(14) for j in range(14))
    for rows in (a, list(zip(*a))):assert rank(map(encode,rows))==7
    assert rank(map(encode,a[:7]))==rank(map(encode,a[7:]))==6
    # The explicit row split is rank <=6 over R by the integral coefficient
    # factorization; use direct linear relations to show both rank <=6.
    # Exact rational elimination below verifies both blocks independently.
    from fractions import Fraction
    def qrank(rows):
        basis={}
        for row in rows:
            v=list(map(Fraction,row))
            for i in range(len(v)):
                x=v[i]
                if not x:continue
                if i in basis:v=[y-x*z for y,z in zip(v,basis[i])]
                else:
                    basis[i]=[y/x for y in v];break
        return len(basis)
    assert qrank(a[:7])==qrank(a[7:])==6

def exclude(vectors):
    cbase=tuple(vectors[j] for j in I)
    # Construct every vector in W and its unique coordinate, then project
    # arbitrary ambient vectors via the seven actual basis rows.
    lookup={xor_all(cbase[j] for j in range(7) if z>>j&1):z for z in range(128)}
    assert len(lookup)==128
    coord={sum(((x>>j)&1)<<i for i,j in enumerate(I)):z for x,z in lookup.items()}
    assert len(coord)==128
    def residual(x):
        z=coord[sum(((x>>j)&1)<<i for i,j in enumerate(I))]
        return z,x^xor_all(cbase[j] for j in range(7) if z>>j&1)
    residuals=set()
    cols=[]
    for c in vectors:
        zc,qc=residual(c);assert qc==0
        opts={}
        x=c
        while True:
            z,q=residual(x);opts.setdefault(q,[]).append(z);residuals.add(q)
            if not x:break
            x=(x-1)&c
        cols.append((zc,opts))
    # Every active quotient line is represented by a literal subcolumn;
    # F2 lines have a unique nonzero representative.
    total=0
    for q in sorted(residuals):
        choices=[]
        for zc,opts in cols:
            v=list(opts[0])
            if q:v.extend(z|128 for z in opts.get(q,[]))
            choices.append((zc,tuple(v)))
        choices.sort(key=lambda t:len(t[1]))
        @lru_cache(None)
        def go(i,a,b):
            if i==len(choices):return True
            zc,opts=choices[i]
            for x in opts:
                aa=append_basis(a,x);bb=append_basis(b,zc^x)
                if len(aa)>5 or len(bb)>5:continue
                if aa>bb:aa,bb=bb,aa
                if go(i+1,aa,bb):return True
            return False
        assert not go(0,(),()),q
        total+=go.cache_info().currsize
    return len(residuals),total

if __name__=='__main__':
    check_exact()
    for name,v in [('columns',tuple(map(encode,zip(*M)))),('rows',tuple(map(encode,M)))]:
        n,states=exclude(v)
        print(f'{name}: {n} supported quotient lines including zero, {states} canonical states; NO SPLIT',flush=True)
    print('PASS: independent literal rank-seven lower witness')
