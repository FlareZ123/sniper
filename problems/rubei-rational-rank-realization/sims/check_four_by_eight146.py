#!/usr/bin/env python3
"""Exact arithmetic certificate for the literal 4-by-8 width-one box.

This verifies the interval normal-sign bounds and the rational rank-three
witness. The unbounded rank-two forcing argument is in the manuscript.
Only Python's standard library is used; there is no floating-point test.
"""
from fractions import Fraction as Q
import json

# Each integer is the lower endpoint of a width-one interval, after the
# common scaling by 1000. The columns are the four (+,-) duplicate pairs.
LOWER = [
    [999, 1000, -1, 0, -619, -619, 1000, 999],
    [-1, 0, 999, 1000, 1000, 999, -619, -619],
    [1618, 1618, 1000, 999, 0, -1, 999, 1000],
    [1000, 999, 1618, 1618, 999, 1000, 0, -1],
]
BOX = [[(Q(x,1000),Q(x+1,1000)) for x in row] for row in LOWER]
OBSERVED = [(0,1,3),(0,1,2),(1,2,3),(0,2,3)]
SIGNS = [(-1,-1,1),(-1,-1,1),(1,1,-1),(1,-1,1)]
BASE = [
    [1,0,None,1],
    [0,1,1,None],
    [None,1,0,1],
    [1,None,1,0],
]

def add(a,b): return (a[0]+b[0],a[1]+b[1])
def neg(a): return (-a[1],-a[0])
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    vals=[x*y for x in a for y in b]
    return (min(vals),max(vals))
def cross(a,b):
    return [sub(mul(a[1],b[2]),mul(a[2],b[1])),
            sub(mul(a[2],b[0]),mul(a[0],b[2])),
            sub(mul(a[0],b[1]),mul(a[1],b[0]))]
def signed(a,s): return a if s==1 else neg(a)
def determinant(A):
    B=[list(map(Q,row)) for row in A]
    value=Q(1)
    for j in range(len(B)):
        pivot=next((i for i in range(j,len(B)) if B[i][j]),None)
        if pivot is None: return Q(0)
        if pivot!=j:
            B[j],B[pivot]=B[pivot],B[j]
            value=-value
        v=B[j][j]; value*=v
        for i in range(j+1,len(B)):
            c=B[i][j]/v
            for k in range(j,len(B)):
                B[i][k]-=c*B[j][k]
    return value
def rank(A):
    B=[list(map(Q,row)) for row in A]
    r=0
    for j in range(len(B[0])):
        pivot=next((i for i in range(r,len(B)) if B[i][j]),None)
        if pivot is None: continue
        B[r],B[pivot]=B[pivot],B[r]
        v=B[r][j]
        for i in range(r+1,len(B)):
            c=B[i][j]/v
            for k in range(j,len(B[0])):
                B[i][k]-=c*B[r][k]
        r+=1
        if r==len(B): break
    return r

def main():
    a=[BOX[i][0] for i in range(4)]
    b=[BOX[i][2] for i in range(4)]
    anchor=sub(mul(a[0],b[1]),mul(a[1],b[0]))
    assert anchor[0] == Q(499,500) > 0
    normal_rows=[]
    for j,(indices,signs) in enumerate(zip(OBSERVED,SIGNS)):
        normal=cross([a[i] for i in indices],[b[i] for i in indices])
        bounds=[signed(v,s) for v,s in zip(normal,signs)]
        assert all(lo>0 for lo,hi in bounds)
        for i,s in zip(indices,signs):
            base=Q(BASE[i][j]); ep=Q(1,1000)
            expected_plus=(base,base+ep) if s==1 else (base-ep,base)
            expected_minus=(base-ep,base) if s==1 else (base,base+ep)
            assert BOX[i][2*j] == expected_plus
            assert BOX[i][2*j+1] == expected_minus
        normal_rows.append({'pair':j+1,'observed_rows_one_based':[i+1 for i in indices],
            'signs':list(signs),'signed_bounds':[[str(v) for v in x] for x in bounds],
            'lower_bounds_times_1000000':[int(x[0]*1000000) for x in bounds]})
    lo,hi=Q(1618,1000),Q(1619,1000)
    assert lo>Q(1,2) and lo*lo-lo-1<0 and hi*hi-hi-1>0
    q=Q(161803,100000)
    x,z,w,y=q,-1/q,1-q,1+1/q
    A=[[Q(1),Q(0),z,Q(1)],[Q(0),Q(1),Q(1),w],
       [x,Q(1),Q(0),Q(1)],[Q(1),y,Q(1),Q(0)]]
    M=[[v for x in row for v in (x,x)] for row in A]
    assert all(BOX[i][j][0]<=M[i][j]<=BOX[i][j][1] for i in range(4) for j in range(8))
    assert rank(M)==3
    delta=(q*q-q-1)/q
    assert delta!=0
    actual=determinant([[M[i][j] for j in (0,2,6)] for i in (0,1,3)])
    assert actual==delta
    schur=[[A[i+2][j+2]-sum(A[i+2][k]*A[k][j+2] for k in range(2))
            for j in range(2)] for i in range(2)]
    assert schur==[[Q(0),Q(0)],[Q(0),delta]]
    output={'status':'all-exact-checks-passed','scaled_interval_lower_endpoints':LOWER,
      'scaled_width':1,'common_scale':1000,'anchor_lower_bound':str(anchor[0]),
      'normal_sign_bounds':normal_rows,'golden_root_bracket':[str(lo),str(hi)],
      'golden_polynomial_at_bracket':[str(lo*lo-lo-1),str(hi*hi-hi-1)],
      'q':str(q),'unscaled_rational_witness':[[str(v) for v in row] for row in M],
      'rational_rank':3,'unscaled_nonzero_three_minor':str(delta),
      'scaled_nonzero_three_minor':str(1000**3*delta),
      'scope':'Exact interval and rational-witness certificate; universal rank-two exclusion and real uniqueness are analytic in manuscript.'}
    print(json.dumps(output,indent=2))

if __name__=='__main__': main()
