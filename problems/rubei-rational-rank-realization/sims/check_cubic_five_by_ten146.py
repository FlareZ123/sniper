"""Exact arithmetic for the literal cubic 5x10 unit-width detector.

No numerical root approximation or sampled normal is used in the certificate.
Universal geometric forcing and cubic irreducibility are proved in the paper.
"""
from fractions import Fraction as Q
import json

LOWER = [
    [189,189,999,1000,999,1000,999,1000,999,1000],
    [1000,999,1000,999,1810,1810,2467,2467,3000,2999],
    [999,1000,-1,0,1000,999,1810,1810,2467,2467],
    [1000,999,-1234,-1234,-1,0,1000,999,1810,1810],
    [1000,999,-2756,-2756,-1234,-1234,-1,0,999,1000],
]
BOX = [[(Q(v,1000),Q(v+1,1000)) for v in row] for row in LOWER]

def add(x,y): return x[0]+y[0],x[1]+y[1]
def neg(x): return -x[1],-x[0]
def sub(x,y): return add(x,neg(y))
def mul(x,y):
    v=[a*b for a in x for b in y]
    return min(v),max(v)
def inv(x):
    assert x[1]<0 or x[0]>0
    return 1/x[1],1/x[0]
def scalar(v): return Q(v),Q(v)
def cross(a,b):
    return [sub(mul(a[1],b[2]),mul(a[2],b[1])),
            sub(mul(a[2],b[0]),mul(a[0],b[2])),
            sub(mul(a[0],b[1]),mul(a[1],b[0]))]
def f(t): return t**3-4*t*t+6*t-1

a=[row[0] for row in BOX]
c=[row[2] for row in BOX]
sa=add(a[3],a[4]); sc=add(c[3],c[4])
nd=sub(mul(a[2],c[1]),mul(a[1],c[2]))
anchor_normal=[sub(mul(sa,c[2]),mul(a[2],sc)),
               sub(mul(a[1],sc),mul(sa,c[1])),nd,nd]
normals=[([1,2,3,4], [1,-1,1,1],anchor_normal)]
for j,I in enumerate([[0,1,2],[0,2,3],[0,3,4],[0,1,4]],1):
    norms=cross([a[i] for i in I],[BOX[i][2*j] for i in I])
    normals.append((I,[-1,1,-1],norms))
normal_report=[]
for pair,(I,signs,norms) in enumerate(normals):
    signed=[v if s==1 else neg(v) for s,v in zip(signs,norms)]
    assert all(v[0]>0 for v in signed)
    normal_report.append(dict(pair=pair,rows_zero_based=I,signs=signs,
        signed_bounds=[[str(v) for v in z] for z in signed]))

root=(Q(189464,1000000),Q(189465,1000000))
assert f(root[0])<0<f(root[1])
r=sub(root,scalar(1))
root_values=[root,sub(scalar(2),root),
    add(sub(mul(root,root),mul(scalar(3),root)),scalar(3)),
    inv(r),mul(sub(root,scalar(2)),mul(inv(r),inv(r)))]
cells=[(189,190),(1810,1811),(2467,2468),(-1234,-1233),(-2756,-2755)]
for z,(l,h) in zip(root_values,cells):
    assert Q(l,1000)<z[0] and z[1]<Q(h,1000)

q=root[0]; rr=q-1; T=q*q-3*q+3
core=[[q,1,1,1,1],[1,1,2-q,T,3],[1,0,1,2-q,T],
      [1,1/rr,0,1,2-q],[1,(q-2)/rr**2,1/rr,0,1]]
M=[[Q(v) for v in row for _ in range(2)] for row in core]
assert all(BOX[i][j][0]<=M[i][j]<=BOX[i][j][1]
           for i in range(5) for j in range(10))
x=[Q(1),-1/rr,1/rr**2,-1/rr**3]
y=[rr,-rr**2,rr**3,-rr**4]
delta=q*f(q)
assert delta!=0
for i in range(4):
    for j in range(4):
        assert q*core[i+1][j+1]-1 == x[i]*y[j]+(delta if (i,j)==(0,3) else 0)

def rank(A):
    B=[list(row) for row in A]; k=0
    for j in range(len(B[0])):
        p=next((i for i in range(k,len(B)) if B[i][j]),None)
        if p is None: continue
        B[k],B[p]=B[p],B[k]
        t=B[k][j];B[k]=[v/t for v in B[k]]
        for i in range(len(B)):
            if i!=k:
                t=B[i][j];B[i]=[u-t*v for u,v in zip(B[i],B[k])]
        k+=1
    return k
assert rank(M)==3
def det3(A):
    (a,b,c),(d,e,f0),(g,h,i)=A
    return a*(e*i-f0*h)-b*(d*i-f0*g)+c*(d*h-e*g)
minor=det3([[M[i][j] for j in [0,2,8]] for i in [0,1,2]])
assert minor==f(q)!=0
report=dict(status="all-exact-checks-passed",scaled_width=1,common_scale=1000,
    lower_endpoints=LOWER,normal_bounds=normal_report,
    root_bracket=[str(v) for v in root],root_signs=[str(f(v)) for v in root],
    root_function_enclosures=[[str(v) for v in z] for z in root_values],
    rational_q=str(q),rational_rank=3,unscaled_three_minor=str(minor),
    scaled_three_minor=str(1000**3*minor),
    unscaled_rational_witness=[[str(v) for v in row] for row in M],
    scope="Exact interval-normal and rational-witness certificate; universal rank-two forcing and real cubic-field uniqueness are analytic.")
print(json.dumps(report,indent=2))
