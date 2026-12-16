#!/usr/bin/env python3
"""Independent exact transverse-root census and local count checks.
Uses integral real Gram and multiplication by zeta, not author's complex pair code.
Python 3 + NumPy for fast exact small-integer root enumeration.
"""
from itertools import product
from math import gcd
from fractions import Fraction
import numpy as np

B=np.array([[2,1,-1,-1,0,0,0,0], [1,2,0,-1,0,0,0,0],
 [-1,0,2,1,-1,-1,0,0], [-1,-1,1,2,0,-1,0,0],
 [0,0,-1,0,2,1,-1,-1], [0,0,-1,-1,1,2,0,-1],
 [0,0,0,0,-1,0,2,1], [0,0,0,0,-1,-1,1,2]], dtype=np.int64)
J=np.kron(np.eye(4,dtype=np.int64), np.array([[0,-1],[1,1]],dtype=np.int64))
assert np.array_equal(J.T@B@J,B)
# Exact Gauss-Jordan, no floating-point determinant.
A=[[Fraction(int(x)) for x in row]+[Fraction(i==j) for j in range(8)] for i,row in enumerate(B)]
det=Fraction(1)
for i in range(8):
    p=next(j for j in range(i,8) if A[j][i])
    if p!=i: A[p],A[i]=A[i],A[p];det=-det
    t=A[i][i];det*=t;A[i]=[x/t for x in A[i]]
    for j in range(8):
        if j==i: continue
        t=A[j][i];A[j]=[x-t*y for x,y in zip(A[j],A[i])]
assert det==1
assert [A[i][8+i] for i in range(8)]==[2,2,4,4,4,4,2,2]
# Positivity exact via successive leading principal pivots (also follows author's SOS).
G=[[Fraction(int(x)) for x in row] for row in B]
for i in range(8):
    assert G[i][i]>0
    for j in range(i+1,8):
        t=G[j][i]/G[i][i]
        for k in range(i+1,8): G[j][k]-=t*G[i][k]
# Every root lies in box: x_i^2 <= (B^-1)_ii * x^TBx <=8.
R=np.array(list(product(range(-2,3),repeat=8)),dtype=np.int64)
R=R[np.sum((R@B)*R,axis=1)==2]
assert len(R)==240
pair=R@B@R.T
pairJ=R@B@J@R.T
assert B[0,2]==-1 and (B@J)[0,2]==-1
for i in range(3):
    assert B[2*i,2*i+2]==-1 and (B@J)[2*i,2*i+2]==-1
for i,j in [(0,2),(0,3),(1,3)]:
    assert B[2*i,2*j]==(B@J)[2*i,2*j]==0
mask=lambda row: sum(1<<int(i) for i in np.flatnonzero(row))
edge=[mask((pair[i]==-1)&(pairJ[i]==-1)) for i in range(240)]
ortho=[mask((pair[i]==0)&(pairJ[i]==0)) for i in range(240)]
def bits(x):
    while x:
        l=x&-x;yield l.bit_length()-1;x^=l
counts=[]
for i in range(240):
    count=0
    for j in bits(edge[i]):
        for k in bits(edge[j]&ortho[i]):
            count+=(edge[k]&ortho[i]&ortho[j]).bit_count()
    counts.append(count)
assert set(counts)=={648}
assert sum(counts)==155520
print('roots',len(R),'completions per root',set(counts),'group',sum(counts),'double',2*sum(counts)**2)

# Literal transverse q residue counts via chain transfer, then sum two independent chains.
# Full 16-dimensional enumeration is not needed: dynamic transfer over each of 4 E-pairs.
def q_hist(m):
    pairs=list(product(range(m),repeat=2))
    # q per block = a*a+a*b+b*b; cross term = -a*c-a*d-b*d.
    cur={ab:[0]*m for ab in pairs}
    for a,b in pairs:cur[a,b][(a*a+a*b+b*b)%m]=1
    for _ in range(3):
        nxt={ab:[0]*m for ab in pairs}
        for (a,b),hist in cur.items():
            for c,d in pairs:
                shift=(c*c+c*d+d*d-a*c-a*d-b*d)%m
                dst=nxt[c,d]
                for r,z in enumerate(hist):dst[(r+shift)%m]+=z
        cur=nxt
    h=[sum(hist[r] for hist in cur.values()) for r in range(m)]
    out=[sum(h[i]*h[(r-i)%m] for i in range(m)) for r in range(m)]
    assert sum(out)==m**16
    return out

def ramanujan(d,n):
    # Independent integer formula via Mobius inversion of gcd classes.
    def mob(a):
        p=2;s=1
        while p*p<=a:
            if a%p==0:
                a//=p;s=-s
                if a%p==0:return 0
            p+=1
        return -s if a>1 else s
    return sum(k*mob(d//k) for k in range(1,d+1) if d%k==0 and n%k==0)

for m in [2,3,4,5,6,7,8,9,10,12,16,25]:
    h=q_hist(m)
    for n in range(m):
        expected=m**15*sum((Fraction(ramanujan(d,n),d**8) for d in range(1,m+1) if m%d==0),Fraction(0))
        assert expected==h[n],(m,n,expected,h[n])
    print('q residue exact',m,'total',sum(h),'classes',len(h))
print('PASS independent real-Gram root and residue certificates')
