#!/usr/bin/env python3
"""Exact supplementary S5 certificate: i=2,j=k=1,n=6.
Requires verify_s5_sharp55.py in this directory (checked ideal consequence engine).
Run with ordinary Python (assertions enabled), SymPy exact rational arithmetic.
"""
import itertools as it
import time
import sympy as sp
from verify_s5_sharp55 import factor_checked, guard, prove_no_zero, counts

def delta5(vals):
    assert len(vals)==5
    S=sum(vals); zs=[S-2*t for t in vals]
    return sp.expand(3*sp.prod(zs)-S*sum(sp.prod(z for j,z in enumerate(zs) if i!=j) for i in range(5)))

def scalar_checks():
    vals=sp.symbols('t0:5')
    S=sum(vals)
    M=sp.Matrix(5,5,lambda i,j:0 if i==j else S-vals[i]-vals[j])
    assert sp.expand(M.det(method='berkowitz')+sp.Rational(3,4)*delta5(vals))==0
    A,B,C,D,E,F,X,Z=sp.symbols('A B C D E F X Z')
    P=Z**6-A*Z**5+B*Z**4-C*Z**3+D*Z**2-E*Z+F
    Q,r=sp.div(P,Z-X,Z)
    assert sp.expand(P-(Z-X)*Q-r)==0
    assert sp.expand(r-P.subs(Z,X))==0
    N=sp.expand((32*(3*Q-Z*sp.diff(Q,Z))).subs(Z,(A-X)/2))
    N_expected=72*X**5-56*A*X**4-8*(A*A-9*B)*X**3-8*(A**3-2*A*B+9*C)*X**2+8*(A*A*B-2*A*C+8*D)*X-8*(A*A*C-4*A*D+12*E)
    assert sp.expand(N-N_expected)==0
    # If exactly one double ratio is normalized to 1, all five distinct roots
    # must be the roots of N, so N=72 P/(X-1). The two leading nontrivial
    # coefficients give 2A=9 and A^2-9A+9=0, impossible in char zero.
    H=sp.div(P.subs(Z,X),X-1,X)[0]
    diff=sp.Poly(N-72*H,X)
    assert sp.expand(diff.nth(4)-8*(2*A-9))==0
    assert sp.expand(diff.nth(3)+8*(A*A-9*A+9))==0
    assert sp.expand(4*(A*A-9*A+9)-(2*A-9)**2+45)==0
    print('determinant and five/six-distinct scalar identities PASS',flush=True)

def repeated_pattern(mm):
    vs=sp.symbols('a:'+str(len(mm)-1)); rr=(sp.S(1),)+vs
    ls=sum(([t]*m for t,m in zip(rr,mm)),[])
    if not vs:
        assert delta5(ls[1:])!=0
        return 0
    fs=[]
    for r in rr:
        vals=ls[:]; vals.remove(r)
        p=delta5(vals)
        assert p!=0
        _,fac=factor_checked(p,vs)
        fs.append([f for f,k in fac if f not in vs])
    n=0
    for eq in it.product(*fs):
        prove_no_zero(eq,vs,guard(vs))
        n+=1
    return n

if __name__=='__main__':
    scalar_checks()
    # All partitions of 6 with at most four distinct values.
    patterns=[(6,),(5,1),(4,2),(3,3),(4,1,1),(3,2,1),(2,2,2),(3,1,1,1),(2,2,1,1)]
    n=0; start=time.time()
    for mm in patterns:
        m=repeated_pattern(mm)
        n+=m
        print('PASS',mm,'branches',m,flush=True)
    assert n==99
    print('PASS ALL',n,'branches',dict(counts),'seconds',round(time.time()-start,3),flush=True)
