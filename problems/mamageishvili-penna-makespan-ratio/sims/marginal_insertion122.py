#!/usr/bin/env python3
"""Sharp square-cost insertion envelope: exact construction and certificates.
The proof uses generic balanced arrays to exclude all other low-error bins.
The finite replay additionally checks every possible subset of the only
relevant cardinality m for m<=5 (m=6 optional).
"""
from fractions import Fraction as F
from itertools import combinations
from math import isqrt
import sys

def generic_matrix(m):
    n=(m-1)**2; C=3**n
    B=[[C]*m for _ in range(m)]
    k=0
    for i in range(m-1):
        for j in range(m-1):
            v=3**k; k+=1
            B[i][j]+=v; B[i][-1]-=v; B[-1][j]-=v; B[-1][-1]+=v
    assert all(x>0 for row in B for x in row)
    assert all(sum(row)==m*C for row in B)
    assert all(sum(B[i][j] for i in range(m))==m*C for j in range(m))
    return B,C

def star(mask,m):
    return (len({i//m for i in mask})==1 or len({i%m for i in mask})==1)

def check_baseline(m,B,C):
    v=[x for row in B for x in row]; T=m*C
    tested=0; stars=0
    for ix in combinations(range(m*m),m):
        hit=sum(v[i] for i in ix)==T
        assert hit==star(ix,m),(m,ix)
        stars+=hit; tested+=1
    assert stars==2*m
    return tested

def construct(m,s,D,B=None,C=None):
    s,D=F(s),F(D); assert m>=2 and 0<s<=D
    if B is None: B,C=generic_matrix(m)
    # Column deficits before insertion.  Each row loses exactly D/m.
    a,b=(s,D-s) if D<=2*s else (D/2,D/2)
    ds=[a,b]+[F(0)]*(m-2)
    # A generous rational scaling; nonstar gap after perturbation is > D+s.
    K=2*(D+s)+1; T=K*m*C
    W=[[K*B[i][j]-ds[j]/m for j in range(m)] for i in range(m)]
    assert min(x for row in W for x in row)>s
    p=[sum(row) for row in W]; q=[sum(W[i][j] for i in range(m)) for j in range(m)]
    assert p==[T-D/m]*m and q==[T-d for d in ds]
    E0=D*D/m
    Erow=E0+s*s-2*s*D/m
    Ecol=min(sum((ds[j]-(s if j==k else 0))**2 for j in range(m)) for k in range(m))
    assert any(q[k]+s<=T for k in range(m))
    envelope=min(s*s-2*s*D/m,(D-s)**2-D*D/m)
    assert min(Erow,Ecol)-E0==envelope
    # Nonstar baseline difference >=1, hence >=K after scaling.
    # Subtract at most D from old entries, and add at most s.
    # A single nonstar bin already has more error than either relevant optimum.
    assert (K-D-s)**2>min(Erow,Ecol)
    return T,W,E0,min(Erow,Ecol),envelope

def main():
    maxm=6 if '--large' in sys.argv else 5
    checked=cases=0
    for m in range(2,9):
        B,C=generic_matrix(m)
        if m<=maxm: checked+=check_baseline(m,B,C)
        for s in (F(1,3),F(1),F(m),F(7,2)):
            for x in (F(1),F(5,4),F(3,2),F(7,4),F(2),F(5,2),F(3),F(m),F(m+1)):
                T,W,e0,e1,delta=construct(m,s,s*x,B,C); cases+=1
                c=F(-1,2) if m==2 else 1-F(4,m)
                assert delta<=c*s*s
                if (m==2 and x==1) or (m>=3 and x==2): assert delta==c*s*s
    T,W,e0,e1,delta=construct(5,5,10)
    print('5-machine example: T =',T,'E0 =',e0,'E1 =',e1,'excess =',delta)
    print('old matrix:')
    for row in W: print(' '.join(str(x) for x in row))
    print('baseline subset checks',checked,'exact envelope constructions',cases,'PASS')

if __name__=='__main__': main()
