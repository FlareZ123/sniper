#!/usr/bin/env python3
"""Independent exact regression of two-row discrepancy and one-site obstruction."""
from itertools import product
from random import Random
from math import prod
from fractions import Fraction

def row_options(w, u, v):
    for s in (0, 1):
        h = s
        kinds = []
        for i in range(w):
            x, y = (u >> i) & 1, (v >> i) & 1
            h2 = h + x - y
            if h2 not in (0, 1):
                break
            kinds.append(2 if x != y else (1 if h == x else 0))
            h = h2
        else:
            if h == s:
                yield s, kinds

def counts(w, h, weights):
    opts = [[(v, s, kinds) for v in range(1 << w)
             if v.bit_count() == u.bit_count()
             for s, kinds in row_options(w, u, v)] for u in range(1 << w)]
    z = z3 = 0
    for u in range(1 << w):
        def dfs(v, t, j, weight):
            nonlocal z, z3
            if j == h:
                if v == u:
                    z += weight
                    if (2*u.bit_count()-w) % 3 == (2*t-h) % 3 == 0:
                        z3 += weight
                return
            for vv, s, ks in opts[v]:
                dfs(vv, t+s, j+1, weight*prod(weights[j][i][k] for i,k in enumerate(ks)))
        dfs(u, 0, 0, 1)
    return z, z3

# Z[omega] where omega^2+omega+1=0.
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def mul(x,y):
    a,b=x; c,d=y
    return (a*c-b*d,a*d+b*c-b*d)
def mm(A,B):
    return [[add(mul(A[i][0],B[0][j]),mul(A[i][1],B[1][j])) for j in range(2)] for i in range(2)]
def strip_formula(weights):
    M = [[(1,0),(0,0)],[(0,0),(1,0)]]
    S = 1
    for (a,b,c),(A,B,C) in zip(*weights):
        x,y,t=a*B,b*A,c*C
        M=mm(M,[[(-y,x-y),(0,t)],[(-t,-t),(-x,y-x)]])
        S*=a*A+b*B
    tr=add(M[0][0],M[1][1])
    assert tr[1]==0
    return 2*(tr[0]-S)

def same_col_formula(weights):
    w=len(weights[0]); a,b,c=zip(*weights[0]);
    return 2*((-1)**w*(prod(x*y+z*z for x,y,z in zip(a,b,c))+prod(x*y-z*z for x,y,z in zip(a,b,c)))-prod(x*x+y*y for x,y in zip(a,b)))

def phase_equal(cols):
    # cos(phi0-phi1) = ((a0+b0)(a1+b1)+3(a0-b0)(a1-b1))/(4*c0*c1)
    # sin(phi0-phi1)/sqrt(3)=(a0*b1-b0*a1)/(2*c0*c1).
    vals=[]
    for (a,b,c),(A,B,C) in cols:
        vals.append(((a+b)*(A+B)+3*(a-b)*(A-B),2*(a*B-b*A),4*c*C))
    x,y,z=vals[0]
    return all(x*zz==xx*z and y*zz==yy*z for xx,yy,zz in vals)

def main():
    rng=Random(230638)
    direct=0; col=0; sharp=0
    for w in range(2,7):
        for _ in range(20):
            arr=[[tuple(rng.randrange(0,6) for k in range(3)) for i in range(w)] for j in range(2)]
            z,z3=counts(w,2,arr)
            assert 3*z3-z==strip_formula(arr)
            direct+=1
            arr[1]=arr[0][:]
            z,z3=counts(w,2,arr)
            assert 3*z3-z==same_col_formula(arr)==strip_formula(arr)
            col+=1
    triples=[(a,b,c) for a,b,c in product(range(1,10),repeat=3) if c*c==a*a+b*b-a*b]
    for w in range(2,11,2):
        for j in range(300):
            arr=[[rng.choice(triples) for i in range(w)] for _ in range(2)]
            if j%5==0: arr[1]=arr[0][:]
            if j%5==1:
                arr=[[(1,1,1)]*w,[(3,8,7)]*w]
            gap=strip_formula(arr)-2*prod(a-b for row in arr for a,b,c in row)
            assert gap>=0 and (gap==0)==phase_equal(list(zip(*arr)))
            cc=[]; pp=[]; qq=[]; rr=[]
            for (a,b,c),(A,B,C) in zip(*arr):
                cc.append(c*C)
                pp.append(a*B-b*A)  # p = sqrt(3)/2 * pp
                qq.append(Fraction(a*A+b*B+(a-b)*(A-B),2))
                rr.append(Fraction(a*B+b*A,2))
            lower=4*sum((cc[i]*cc[j]-Fraction(3*pp[i]*pp[j],4)-qq[i]*qq[j])*prod(rr[k] for k in range(w) if k not in (i,j)) for i in range(w) for j in range(i+1,w))
            assert gap>=lower>=0
            if w==2: assert gap==lower
            sharp+=1
    arr=[[(1,1,1)]*4 for _ in range(4)]; arr[0][0]=(3,8,7)
    z,z3=counts(4,4,arr)
    assert (z,z3,3*z3-z)==(17820,6042,306)
    print('PASS',direct,'arbitrary strip counts,',col,'column-homogeneous counts,',sharp,'sharp inequality/equality checks, 4x4 defect:',z,z3,3*z3-z)

if __name__=='__main__': main()
