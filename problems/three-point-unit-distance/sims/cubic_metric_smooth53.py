#!/usr/bin/env python3
"""Exact mod-31 smoothness certificate for a cubic-field rank-four unit curve.
Only SymPy is required.  The characteristic-zero construction is specified by
stereographic parameters in Q[a]/(a^3-2).  All computations below are exact.
"""
from itertools import combinations
import sympy as sp

P=31
ROOTS=[a for a in range(P) if (a*a*a-2)%P==0]
assert len(ROOTS)==3
# (u,v) coefficient triples in the basis (1,a,a^2)
PARAMS=[((0,1,0),(1,0,1)),((1,1,0),(0,1,1)),((1,0,1),(-1,1,0)),((2,1,-1),(1,-1,1))]

def ev(c,a): return sum(ci*pow(a,i,P) for i,ci in enumerate(c))%P

def mat(a):
    cols=[]
    for U,V in PARAMS:
        u,v=ev(U,a),ev(V,a)
        den=(1+u*u+v*v)%P
        if not den: raise ValueError(f'zero denominator at root {a}')
        inv=pow(den,-1,P)
        cols.append([(1-u*u-v*v)*inv%P,2*u*inv%P,2*v*inv%P])
    return sp.Matrix(3,4,lambda i,j:cols[j][i])

def rank_mod(M):
    A=[[int(x)%P for x in M.row(i)] for i in range(M.rows)]
    r=0
    for j in range(M.cols):
        pivot=next((i for i in range(r,len(A)) if A[i][j]),None)
        if pivot is None: continue
        A[r],A[pivot]=A[pivot],A[r]
        v=pow(A[r][j],-1,P)
        A[r]=[v*x%P for x in A[r]]
        for i in range(len(A)):
            if i==r: continue
            c=A[i][j]; A[i]=[(a-c*b)%P for a,b in zip(A[i],A[r])]
        r+=1
        if r==len(A): break
    return r

def main():
    Ts=[mat(a) for a in ROOTS]
    print('roots',ROOTS,'params',PARAMS)
    for T in Ts:
        assert rank_mod(T)==3
        assert all(int(x)%P==1 for x in (T.T*T).diagonal())
        print('T=',T.tolist())
    assert rank_mod(sp.Matrix.vstack(*Ts))==4
    Gs=[T.T*T for T in Ts]
    assert rank_mod(sp.Matrix([[int(G[i,j]) for i in range(4) for j in range(i,4)] for G in Gs]))==3
    x=sp.symbols('x0:5'); v=sp.Matrix(x[1:]);
    F=[sp.Poly((v.T*G*v)[0]-x[0]**2,*x,modulus=P).as_expr() for G in Gs]
    J=sp.Matrix(F).jacobian(x)
    minors=[sp.Poly(J[:,list(I)].det(),*x,modulus=P).as_expr() for I in combinations(range(5),3)]
    print('quadrics:',F)
    for i in range(5):
        variables=x[:i]+x[i+1:]
        polys=[f.subs(x[i],1) for f in F+minors]
        G=sp.groebner(polys,*variables,modulus=P,order='grevlex')
        print(f'chart {i}:',list(G),flush=True)
        assert len(G)==1 and G[0]==1
    print('PASS: all projective singular charts empty over algebraic closure, stacked rank 4, Gram span 3')
if __name__=='__main__': main()
