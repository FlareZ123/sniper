#!/usr/bin/env python3
"""Exact scalar and combinatorial certificate for the quintic X=8 residue proof."""
from fractions import Fraction as F
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import argparse
import json
from cone_quintic_fixed63 import scalars, valuation


def cycle(n):
    A=[[0]*n for _ in range(n)]
    for i in range(n):A[i][(i+1)%n]=A[(i+1)%n][i]=1
    return A


def mul(A,B):
    return [[sum(a*b for a,b in zip(row,col)) for col in zip(*B)] for row in A]


def run():
    for n in (3,4,5):
        A=cycle(n);A2=mul(A,A)
        if n==3:assert all(A[i][j]+int(i==j)==1 for i in range(n) for j in range(n))
        if n==4:assert all(A2[i][j]+2*A[i][j]==2 for i in range(n) for j in range(n))
        if n==5:assert all(A2[i][j]+A[i][j]-int(i==j)==1 for i in range(n) for j in range(n))
    initial=scalars(8,5,3,205)
    opposite=scalars(initial['Y'],initial['g'],initial['a'],initial['b']+1)
    ell=97
    assert all(ell%d for d in range(2,10))
    nu=lambda t:valuation(t,ell)
    assert (initial['Y'],initial['v0'],initial['g'],initial['d'],initial['e'])==(544,410,133,207,414)
    assert (nu(initial['Go']),nu(initial['c']),nu(initial['ci']))==(-1,0,0)
    assert min(nu(initial[k]) for k in ('U','D','Q'))==0
    assert nu(initial['b']*initial['c']+initial['v0']*initial['co'])==0
    assert nu(initial['co'])==0
    assert nu(initial['x']+1)==1
    eigenvalue=initial['Lambda']+initial['ci']
    assert eigenvalue==F(1945333836,9239965) and nu(eigenvalue)==1
    Do=opposite['D'];W=initial['W']
    assert Do==F(2372911,564921216) and nu(Do)==1
    assert W==F(1017431,564921216) and nu(W)==0
    assert W.numerator*pow(W.denominator,-1,ell)%ell==32
    v=[1,-1,1,-1,0,0,0,0];w=[0,0,0,0,1,-1,1,-1]
    H=[[0]*8 for _ in range(8)]
    for offset in (0,4):
        for i in range(4):H[offset+i][offset+(i+1)%4]=H[offset+(i+1)%4][offset+i]=1
    AF=[[int(i!=j)-H[i][j] for j in range(8)] for i in range(8)]
    T=[[v[i]*w[j]+w[i]*v[j] for j in range(8)] for i in range(8)]
    assert mul(AF,T)==T
    assert all(sum(row)==0 for row in T)
    assert [sum(T[i][j]*v[j] for j in range(8)) for i in range(8)]==[4*a for a in w]
    axes=[]
    for inds in combinations(range(8),3):
        a,b=sum(v[i] for i in inds),sum(w[i] for i in inds)
        assert abs(a)<=2 and abs(b)<=2
        if a*b%ell==0:
            assert (a,b) in [(1,0),(-1,0),(0,1),(0,-1)]
            axes.append((inds,a,b))
    assert len(axes)==40
    assert 2*initial['v0']>initial['Y']
    assert 2*(initial['v0']+1)>initial['Y']
    return {'all_pass':True,'prime':ell,'profile':{k:initial[k] for k in ('X','f','b','p','Y','g','v0','d','e')},
            'opposite_diagonal':str(Do),'opposite_edge':str(W),'schur_eigenvalue':str(eigenvalue),
            'valuations':{'Go':-1,'c':0,'ci':0,'Do':1,'W':0,'schur_eigenvalue':1},
            'triple_count':56,'zero_product_axis_triples':len(axes),
            'degree_bipartite_contradiction':[2*initial['v0'],initial['Y']],
            'degree_two_components_contradiction':[2*(initial['v0']+1),initial['Y']],
            'source_sha256':sha256(Path(__file__).read_bytes()).hexdigest()}


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--output',default='cone-quintic-x8-residue63-output.json')
    args=parser.parse_args();result=run();Path(args.output).write_text(json.dumps(result,indent=2)+'\n')
    print('PASS: exact X8 cycle identities, scalar ledger, all56 cross triples, and degree contradictions')
