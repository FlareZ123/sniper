#!/usr/bin/env python3
"""Exact rank-two affine high-profile classification, F4.
All weights are rational numbers; no floating-point LP is used.
"""
from fractions import Fraction as Q
from itertools import product, combinations

MUL=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
I=(1,0,0,1); ZERO=(0,0,0,0)
MATS=list(product(range(4),repeat=4))
PTS=[(1,i) for i in range(4)]+[(0,1)]
def add(a,b): return tuple(x^y for x,y in zip(a,b))
def scale(a,v): return tuple(MUL[a][x] for x in v)
def mv(M,x):
    a,b,c,d=M;u,v=x
    return (MUL[a][u]^MUL[b][v],MUL[c][u]^MUL[d][v])
def det(M):
    a,b,c,d=M
    return MUL[a][d]^MUL[b][c]
def normalize(v):
    u=next(x for x in v if x)
    return scale(next(a for a in range(1,4) if MUL[a][u]==1),v)
def rank(a):
    a=[list(map(Q,row)) for row in a];r=0
    for j in range(len(a[0])):
        i=next((i for i in range(r,len(a)) if a[i][j]),None)
        if i is None: continue
        a[r],a[i]=a[i],a[r]
        v=a[r][j];a[r]=[x/v for x in a[r]]
        for i in range(r+1,len(a)):
            if a[i][j]:
                v=a[i][j];a[i]=[x-v*y for x,y in zip(a[i],a[r])]
        r+=1
        if r==len(a): break
    return r
ALLOWED=[M for M in MATS if det(M) and det(add(M,I))]
BINS=[(x,y) for x in PTS for y in product(range(4),repeat=2) if y not in ((0,0),x)]
def matrix(ms): return [[int(mv(M,x)==y) for M in ms] for x,y in BINS]
def verify(A,w,b): assert all(sum(x*y for x,y in zip(row,w))==b for row in A)
assert len(ALLOWED)==124 and len(BINS)==70

# Nonscalar trace-zero normal: swap, so b=c.
ms=[M for M in ALLOWED if M[1]==M[2]];A=matrix(ms)
assert len(ms)==36 and rank(A)==35
spaces=[]
for g in [(0,1,1,2),(0,1,1,3)]:
    S={add(scale(a,I),scale(b,g)) for a,b in product(range(4),repeat=2)}
    assert len(S)==16 and all(T==ZERO or det(T) for T in S)
    spaces.append(S)
    verify(A,[int(M in S) for M in ms],1)
assert spaces[0]&spaces[1]=={scale(a,I) for a in range(4)}
print('symmetric hyperplane: allowed=36 rank=35, two 16-element field spaces, intersection scalar line; PASS')

# Scalar normal, affine trace one. Six-dimensional real circulation space
# on K5 plus one determinant-class parameter.
ms=[M for M in ALLOWED if M[0]^M[3]==1];A=matrix(ms)
assert len(ms)==44 and rank(A)==37

def weights(f,p):
    assert all(f[i][j]==-f[j][i] for i in range(5) for j in range(5))
    assert all(sum(row)==0 for row in f)
    ans=[]
    for M in ms:
        d=det(M)
        if d==1:
            i=next(i for i,x in enumerate(PTS) if mv(M,x)==scale(2,x))
            j=next(j for j,x in enumerate(PTS) if mv(M,x)==scale(3,x))
            ans.append(Q(1,4)+f[i][j]);continue
        cyc=[0]
        for _ in range(4): cyc.append(PTS.index(normalize(mv(M,PTS[cyc[-1]]))))
        assert len(set(cyc))==5 and PTS.index(normalize(mv(M,PTS[cyc[-1]])))==0
        E=sum(f[cyc[i]][cyc[(i+1)%5]] for i in range(5))
        H=sum(f[cyc[i]][cyc[(i+2)%5]] for i in range(5))
        g=Q(3*E+H,10)
        ans.append(p+g if d==2 else Q(3,4)-p-g)
    return ans
f0=[[0]*5 for _ in range(5)];w0=weights(f0,Q(0))
verify(A,w0,1)
cols=[]
for i,j in combinations(range(1,5),2):
    f=[[0]*5 for _ in range(5)]
    # oriented triangle 0->i->j->0 gives a circulation basis.
    for u,v in [(0,i),(i,j),(j,0)]: f[u][v]=1;f[v][u]=-1
    cols.append([a-b for a,b in zip(weights(f,Q(0)),w0)])
cols.append([a-b for a,b in zip(weights(f0,Q(1)),w0)])
for col in cols: verify(A,col,0)
assert rank(list(zip(*cols)))==7
assert [sum(det(M)==d for M in ms) for d in (1,2,3)]==[20,12,12]
print('trace-one slice: allowed=44 rank=37, 7 independent exact affine parameters, class sizes 20/12/12; PASS')
