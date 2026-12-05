#!/usr/bin/env python3
"""Exact finite sublemmas for the size-61 exclusion in Q_8.
No optimization solver, floating-point arithmetic, or non-stdlib dependency.
The surrounding proof derives every necessary condition.
"""
from math import comb
from fractions import Fraction as F

N=8
def radial(m,a,b):
    cap=[comb(N,k) for k in range(N+1)]
    def visit(v,remaining):
        k=len(v)
        if k==N+1:
            if remaining==0 and v[N]+v[N-1]>=2:
                yield tuple(v)
            return
        need=2*cap[k-1]-v[-1]-(N+2-k)*v[-2]
        lo=max(0,(need+k-1)//k)
        if k==N:
            lo=max(lo,remaining)
        for x in range(lo,min(cap[k],remaining)+1):
            yield from visit(v+[x],remaining-x)
    if a+b>=2:
        yield from visit([a,b],m-a-b)

def split(rad,b=6):
    groups=[[(k-j,j) for j in range(N-b+1) if 0<=k-j<=b]
            for k in range(N+1)]
    cap={(i,j):comb(b,i)*comb(N-b,j) for G in groups for i,j in G}
    v={}
    count=[0]*(N+1)
    def compositions(total,G):
        if not G:
            if total==0:
                yield ()
            return
        lo=max(0,total-sum(cap[x] for x in G[1:]))
        hi=min(total,cap[G[0]])
        for x in range(lo,hi+1):
            for tail in compositions(total-x,G[1:]):
                yield (x,)+tail
    def cov(i,j):
        return (v.get((i,j),0)+(i+1)*v.get((i+1,j),0)
                +(b-i+1)*v.get((i-1,j),0)
                +(j+1)*v.get((i,j+1),0)
                +(N-b-j+1)*v.get((i,j-1),0))
    def visit(k):
        if k==N+1:
            return int(all(cov(*x)>=2*cap[x] for x in groups[N]))
        ans=0
        for t in compositions(rad[k],groups[k]):
            if k==1 and dict(zip(groups[k],t))!={(1,0):b,(0,1):0}:
                continue
            v.update(zip(groups[k],t))
            if k==0 or all(cov(*x)>=2*cap[x] for x in groups[k-1]):
                count[k]+=1
                ans+=visit(k+1)
            for x in groups[k]:
                v.pop(x)
        return ans
    return visit(0),count

EXPECTED=[
    (1,6,3,10,21,14,3,2,1),
    (1,6,3,11,21,13,3,2,1),
    (1,6,4,8,20,16,3,2,1),
    (1,6,4,8,20,16,4,1,1),
    (1,6,4,9,20,15,3,2,1),
    (1,6,4,9,20,15,4,1,1),
    (1,6,4,10,20,14,3,2,1),
]
COUNTS=[
    [1,1,5,153,23,5,1,0,0],
    [1,1,5,181,85,20,2,0,0],
    [1,1,7,142,22,2,0,0,0],
    [1,1,7,142,22,2,0,0,0],
    [1,1,7,181,86,7,0,0,0],
    [1,1,7,181,86,7,2,0,0],
    [1,1,7,220,210,16,0,0,0],
]
for a,b in [(0,7),(0,8),(1,6),(1,7),(1,8)]:
    got=list(radial(61,a,b))
    assert got==(EXPECTED if (a,b)==(1,6) else []),(a,b,got)
for r,c in zip(EXPECTED,COUNTS):
    assert split(r)==(0,c),(r,split(r),c)
print("PASS: all high-coverage radial and split profiles excluded")

# Verify the exact distance-distribution inequality.
R=[[int(i==j)+(N-i+1)*int(j==i-1)+(i+1)*int(j==i+1)
    for j in range(N+1)] for i in range(N+1)]
R2=[[sum(R[i][k]*R[k][j] for k in range(N+1))
     for j in range(N+1)] for i in range(N+1)]
v=[3*(N-2*j)+3*(-1)**j-26*R[8][j]+2*R2[7][j]+2*R2[8][j]-3
   for j in range(N+1)]
assert v==[24,12,12,0,0,0,0,0,0]
rhs=3*8+3-26*159+2*1172*8+2*1172-3*61**2
assert rhs==5826
assert F(rhs,12)-2*61==F(727,2)
assert (9*61+2*364)-(4*256+4*37)==105
print("PASS: exact 12-scaled distance certificate gives Q>=105")

hist=[]
for a in range(38):
    for b in range(19):
        for c in range(13):
            for d in range(10):
                if a+2*b+3*c+4*d==37 and a+4*b+9*c+16*d>=105 and 3*a+5*c>=61:
                    hist.append((a,b,c,d))
assert hist==[(1,0,12,0),(2,1,11,0)]
chars=[s for s in range(256) if s.bit_count()==3]
assert all(any((s&x).bit_count()%2 for s in chars) for x in range(1,256))
print("PASS: only two excess histograms; weight-3 characters separate vertices")

# Upper bound: two perfect Hamming-code cosets in Q_7, duplicated in Q_8.
def syndrome(x):
    y=0
    for i in range(7):
        if x>>i&1:
            y^=i+1
    return y
C=[x for x in range(256) if syndrome(x) in (0,1)]
assert len(C)==64
assert all(sum((x^y).bit_count()<=1 for y in C)>=2 for x in range(256))
print("PASS: explicit 64-word upper bound")
