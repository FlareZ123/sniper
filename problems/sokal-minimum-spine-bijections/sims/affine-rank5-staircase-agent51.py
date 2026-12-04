#!/usr/bin/env python3
"""Exact rank-five affine Hankel certificate at z=0.

Uses integer polynomial rings and divided differences, with independent
nonnegative gap variables u_j. The only omitted coefficients are the two
explicit signed bands proved compensated in the accompanying manuscript.
The rank-four source supplies the free backward basis and corner map.
Run without arguments for the complete certificate, or with
  norm k first last
  corner k first last
for a slice of the lexicographically ordered k-low-column cases.
"""
import importlib
import math
import sys
from functools import lru_cache
from itertools import combinations

import sympy as sp
from sympy import ZZ
from sympy.polys.rings import ring

base = importlib.import_module('affine-rank4-staircase-agent51')
x,c = base.x,base.c
m=4

EXPECTED = {
    'norm': {1:69317, 2:1296340, 3:2602956, 4:1530318, 5:432534},
    'corner': {0:1386, 1:37470, 2:50020, 3:12620, 4:1135},
}


def basis(mode):
    steps = (10,9,8,7) if mode=='norm' else (4,3,2,1)
    W=steps[0]+1
    L=[base.free_column(m,m+i) for i in range(W)]
    for j,k in enumerate(steps):
        for i in range(1,k+1):
            L[i]=(L[i]+(m+i-j+c)*L[i-1]).applyfunc(sp.expand)
    q=sp.Symbol('q')
    H=base.high_column(m,q)
    if mode=='corner':
        L=[base.corner(m,v) for v in L]
        H=base.corner(m,H)
    return L,[sp.Poly(h,q) for h in H]


def certify(mode,k,first=0,last=None):
    L,Hpoly=basis(mode)
    r=m+1 if mode=='norm' else m
    W=len(L);h=r-k
    R,X,C,*U=ring('x,c'+''.join(',u'+str(i) for i in range(h)),ZZ)
    # q_j = m+W+j+u_0+...+u_j. For the normalized kernel
    # the high region begins at 15; for the corner it begins at 9.
    qs=[m+W+j+sum(U[:j+1],R.zero) for j in range(h)]

    @lru_cache(None)
    def complete(j,k):
        if k==0:return R.one
        if j<0:return R.zero
        return complete(j-1,k)+qs[j]*complete(j,k-1)

    # Divided difference of q^d at q_0,...,q_j is h_{d-j}.
    # Replacing high columns by these successive differences divides
    # the determinant by precisely their positive Vandermonde.
    H=[[sum((R.from_expr(a)*complete(j,d-j)
             for (d,),a in p.terms() if d>=j),R.zero)
        for p in Hpoly] for j in range(h)]
    R0,*_=ring('x,c',ZZ)
    L=[[R0.from_expr(v) for v in col] for col in L]

    @lru_cache(None)
    def lowdet(rows,cols):
        if not cols:return R0.one
        return sum(((-1)**j*L[cols[0]][i]*lowdet(rows[:j]+rows[j+1:],cols[1:])
                    for j,i in enumerate(rows) if L[cols[0]][i]),R0.zero)

    @lru_cache(None)
    def hidet(rows,j):
        if j==h:return R.one
        return sum(((-1)**a*H[j][i]*hidet(rows[:a]+rows[a+1:],j+1)
                    for a,i in enumerate(rows) if H[j][i]),R.zero)

    RR=tuple(range(r));parts=[]
    for rows in combinations(RR,k):
        rem=tuple(i for i in RR if i not in rows)
        p=(-1)**(sum(rows)-k*(k-1)//2)*hidet(rem,0)
        if p:parts.append((rows,p))

    def band(p,degree):
        return R.from_dict({(0,*e[1:]):v for e,v in p.items() if e[0]==degree})

    allids=list(combinations(range(W),k));num=nz=0
    for ids in allids[first:last]:
        d=R.zero
        for rows,p in parts:
            low=lowdet(rows,ids)
            if low:d+=R.from_dict({(*e,*([0]*h)):v for e,v in low.items()})*p
        if mode=='norm' and ids==(0,):
            assert d.degree(X)==18
            assert band(d,18)==C*(C+1)
            assert band(d,17)==-3*C*(C+1)*(2*C+3)
            d+=3*C*(C+1)*(2*C+3)*X**17
        if mode=='norm' and ids==(0,10):
            # Boundary predecessor of (0; 15,q_1,q_2,q_3).
            assert d.degree(X)==24
            assert band(d,24)==C*(C+1)*sp.prod(q-14 for q in qs)
        if mode=='corner' and not ids:
            assert d.degree(X)==19
            assert band(d,19)==C
            assert band(d,18)==-3*C*(C+1)
            d+=3*C*(C+1)*X**18
        if mode=='corner' and ids==(4,):
            # Boundary predecessor of (9,q_1,q_2,q_3).
            assert d.degree(X)==19
            assert band(d,19)==C*sp.prod(q-8 for q in qs)

        # Exactly clear c=t/(1+t) by multiplying (1+t)^deg.
        deg=d.degree(C);Z={}
        for e,a in d.items():
            for j in range(deg-e[1]+1):
                key=(e[0],e[1]+j,*e[2:]);Z[key]=Z.get(key,0)+a*math.comb(deg-e[1],j)
        assert Z and any(v>0 for v in Z.values()),(mode,ids,'zero')
        assert all(v>=0 for v in Z.values()),(mode,ids,'negative')
        num+=1;nz+=sum(v>0 for v in Z.values())
    if first==0 and (last is None or last>=len(allids)):
        assert nz==EXPECTED[mode][k],(mode,k,nz)
    print(mode,k,first,last,'cases',num,'positive coefficients',nz,flush=True)
    return num,nz


if __name__=='__main__':
    if len(sys.argv)>1:
        mode=sys.argv[1];k=int(sys.argv[2])
        certify(mode,k,int(sys.argv[3]) if len(sys.argv)>3 else 0,
                int(sys.argv[4]) if len(sys.argv)>4 else None)
    else:
        n=z=0
        for mode,counts in EXPECTED.items():
            for k in counts:
                a,b=certify(mode,k);n+=a;z+=b
        assert (n,z)==(1054,6034096)
        print('PASS:',n,'boundary patterns;',z,'positive integer coefficients')
