#!/usr/bin/env python3
"""Exact certificate for the all-positive-width 8x8 rank-two obstruction.

No numerical algebraic approximation is used. Values are in Q[phi],
phi^2=phi+1, represented by rational pairs. Interval membership uses the
elementary enclosure 1<phi<2. The core cofactor check is exact at all
corners of each four-variable cofactor box.
"""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import json

def q(a=0,b=0): return (F(a),F(b))
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def neg(x): return (-x[0],-x[1])
def sub(x,y): return add(x,neg(y))
def mul(x,y): return (x[0]*y[0]+x[1]*y[1],x[0]*y[1]+x[1]*y[0]+x[1]*y[1])
def va(u,v): return tuple(add(a,b) for a,b in zip(u,v))
def vs(u,v): return tuple(sub(a,b) for a,b in zip(u,v))
def dot(u,v): return add(mul(u[0],v[0]),mul(u[1],v[1]))

phi=q(0,1); z=q(1,-1)
U=[(q(1),q()),(q(),q(1)),(phi,q(1)),(q(1),phi)]
V=[(q(1),q()),(q(),q(1)),(z,q(1)),(q(1),z)]
U += [va(U[0],U[1]),va(U[1],U[2]),va(U[0],U[3]),va(U[2],U[3])]
V += [va(V[0],V[1]),vs(V[1],V[2]),vs(V[0],V[3]),va(V[2],V[3])]
M=[[dot(u,v) for v in V] for u in U]

C=[[1,0,1],[0,1,1],[1,1,2]]
sign=[1,1,-1]
cores=[([0,1,4],[0,1,4],1),([1,2,5],[2,5,1],-1),
       ([0,3,6],[3,6,0],-1),([2,3,7],[3,2,7],-1)]
delta=F(1,10)
constraints={}
for rows,cols,orientation in cores:
    for i,j in product(range(3),repeat=2):
        value=F(C[i][j]); direction=orientation*sign[i]*sign[j]
        interval=(value,value+delta) if direction==1 else (value-delta,value)
        rc=(rows[i],cols[j])
        assert M[rc[0]][rc[1]]==q(value), (rc,M[rc[0]][rc[1]],value)
        if rc in constraints: assert constraints[rc]==interval
        constraints[rc]=interval

box=[[constraints.get((i,j),(F(-8),F(8))) for j in range(8)] for i in range(8)]
for i,j in product(range(8),repeat=2):
    lo,hi=box[i][j]; a,b=M[i][j]
    assert lo<hi
    val_lo=min(a+b,a+2*b); val_hi=max(a+b,a+2*b)
    assert lo<=val_lo and val_hi<=hi, (i,j,M[i][j],box[i][j])

# C normalized by diag(1,1,-1) has positive cofactors everywhere in
# its closed entrywise 1/10 neighborhood. Cofactors are multi-affine,
# so their minima occur among the sixteen corners checked here.
B=[[F(sign[i]*sign[j]*C[i][j]) for j in range(3)] for i in range(3)]
minimums=[]
for i,j in product(range(3),repeat=2):
    rows=[r for r in range(3) if r!=i]; cols=[c for c in range(3) if c!=j]
    corners=[]
    for bits in product((-1,1),repeat=4):
        vals=[B[r][c]+b*delta for (r,c),b in zip(product(rows,cols),bits)]
        corners.append((-1)**(i+j)*(vals[0]*vals[3]-vals[1]*vals[2]))
    mn=min(corners); assert mn>=F(1,2)
    minimums.append(str(mn))

out={
    'dimension':8,
    'cores':[{'rows':r,'cols':c,'orientation':s} for r,c,s in cores],
    'box':[[[str(a),str(b)] for a,b in row] for row in box],
    'witness_phi_pairs':[[[str(a),str(b)] for a,b in row] for row in M],
    'cofactor_minima':minimums,
    'constrained_cells':len(constraints),
    'all_widths_positive':True,
    'real_witness_in_box':True,
}
Path(__file__).with_name('positive_width122.json').write_text(json.dumps(out,indent=2)+'\n')
print('PASS: 64 positive widths; 64 exact real-witness memberships;')
print('36 core incidences, 32 distinct constrained entries, all overlaps consistent;')
print('144 exact cofactor-corner checks, minima',minimums)
print('The witness is U V^T with a 2x2 identity anchor, hence rank exactly two.')
print('Box entries, scaled by 10:')
for row in box:
    print(' '.join(f'[{int(10*a)},{int(10*b)}]' for a,b in row))
