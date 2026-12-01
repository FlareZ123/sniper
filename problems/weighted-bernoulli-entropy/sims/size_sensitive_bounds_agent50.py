#!/usr/bin/env python3
"""Exact replay of size-sensitive rank-six cutoff. Input: combined cost table."""
from fractions import Fraction as F
from math import comb
from collections import defaultdict
from itertools import product
import sys
from functools import lru_cache
D=1024; L=10**12; M=10**6
U=defaultdict(int); seen=set()
for line in open(sys.argv[1] if len(sys.argv)>1 else '/tmp/curvature_cost.txt'):
    n,h,d,c=map(int,line.split()); assert (n,h,d) not in seen and c>0
    seen.add((n,h,d)); U[n,h]=max(U[n,h],c)
assert seen=={(n,h,d) for n in range(4,26) for h in range(2,n+1) for d in range(h%2,h-1,2)}
for n in range(4,26):
    assert all(U[n,h]>=U[n,h+1] for h in range(2,n))
def ceildiv(x,y):
    assert x>=0 and y>0
    return (x+y-1)//y
def unitlog(A,B):
    assert 0<B<=A<=2*B
    x,y=A-B,A+B; xx,yy=x*x,y*y; p,q=x,y; z=0
    for j in range(12):
        z+=ceildiv(2*L*p,(2*j+1)*q); p*=xx; q*=yy
    return z+ceildiv(2*L*p*yy,25*q*(yy-xx))
@lru_cache(None)
def logup(A,B):
    assert A>=B>0
    e=0
    while A>2*B: B*=2; e+=1
    return e*unitlog(2,1)+unitlog(A,B)
def Fmax(n,k,a,b):
    def v(z): return (k-k*k)*D*D+2*k*(n-1)*D*z-n*(n-1)*z*z
    return max(0,v(a),v(b),ceildiv(D*D*k*(n-k),n) if n*a<=k*D<=n*b else 0)
def projection(n,r):
    mx=(n-1)*M+ceildiv(2*(n-1)*r*8*M,D)
    for a in range(1,D//2):
        b=a+1; lq=logup(D,D-b); lr=logup(D-a,a)
        s=sum(comb(n,k)*b**k*(D-a)**(n-k)*Fmax(n,k,a,b)*(r*lq+k*lr) for k in range(n+1))
        mx=max(mx,(n-1)*M+ceildiv(M*s,D**n*a*(D-a)*L))
    return mx
# Prior full-short-basis rank-four A' table and full-short-span rank-five table.
A=[9985922,9940397,9213479,7778887,6688648,5199753,3832210,3369940,2914143,2543866,2194499,2021541]
FULL=[43417289,35436598,30315672,25389397,33357583,28361201,22584099,17516483,13954736]
def B(n,h):
    d=(h-2)**2
    return F(1,2**(h-2))*(F(7,8)*max(F(n,4),F(n-d,2))+F(d,2))
@lru_cache(None)
def C(n,h):
    assert 2<=h<=n
    z=max(B(n,k) for k in range(h,n+1))
    return min(F(U[n,h],M),z) if 4<=n<=25 else z
@lru_cache(None)
def E4(m):
    assert m>=5
    if m<=8:return F(4)
    if m<=11:return F(m)
    if m<=13:return F(11)
    if m<=25:return max(F(4),F(A[m-14],M),3+(22 if m<=21 else 16)*C(m,8))
    if m>=42:return F(4)
    h=(m+6)//4
    assert 3*(h-1)<m and 4*(h-1)-3<m
    return min(F(14),3+16*C(m,h))
def cross(n,m,r,h,cap):
    v=F(0); rem=cap
    for j in range(r):
        z=min(rem,comb(r-1,j)*2**j)
        v+=z*C(n,max(h,n-m+j)); rem-=z
    assert rem==0
    return v
DIR=[z for z in product((-1,0,1),repeat=4) if next((x for x in z if x),0)==1]
MASKS=[m for m in range(1,16) if m.bit_count()>=2]
SIGNS={m:[tuple(0 if not (m>>i&1) else 1 if s>>i&1 else -1 for i in range(4))
          for s in range(16) if s&~m==0 and s&(m&-m)] for m in MASKS}
def cover(n,b):
    assert 3*b<n<=4*b
    profiles=signs=0; worst=F(0); loads=[0]*4; ds=[]
    def visit(a):
        nonlocal profiles,signs,worst
        assert all(x>0 for x in a);profiles+=1
        reach=1
        while True:
            z=reach
            for d in ds:
                if d&reach:reach|=d
            if reach==z:break
        for cols in product(*(SIGNS[d] for d in ds)):
            c=F(0); cs=[F(0)]*4; num=0; ok=True
            for x in DIR:
                z=[sum(u*v for u,v in zip(x,y)) for y in cols]
                if any(abs(v)>1 for v in z):continue
                h=sum(a[i] for i in range(4) if x[i])+sum(v!=0 for v in z)
                if h<2:ok=False;break
                cost=C(n,h);num+=1;c+=cost
                for i in range(4):
                    if x[i]:cs[i]+=cost
            if not ok:continue
            signs+=1
            internal=min(c,*(3+v for v in cs),E4(n) if reach==15 else F(4))
            worst=max(worst,internal+(70-num)*C(n,b+1))
    def axes(i,left,a):
        if i==4:
            if left==0:visit(a)
            return
        for k in range(max(0,2-loads[i]),min(b-loads[i],left)+1):axes(i+1,left-k,a+[k])
    def rec(start,e):
        axes(0,n-len(ds),[])
        for j in range(start,len(MASKS)):
            d=MASKS[j];c=d.bit_count()-1
            if e+c>4*b-n or any(loads[i]==b and d>>i&1 for i in range(4)):continue
            for i in range(4):loads[i]+=d>>i&1
            ds.append(d);rec(j,e+c);ds.pop()
            for i in range(4):loads[i]-=d>>i&1
    rec(0,0)
    return profiles,signs,worst
E5={m:F(5) for m in (6,7)}
pr=[projection(n,5) for n in range(8,13)]
assert pr==[22729256,26973370,31408149,36014420,40776251]
for n,v in zip(range(8,13),pr):E5[n]=F(v,M)
assert all(E4(m)<=13 for m in range(5,65))
expected_cover=[(257,1184),(59,158),(10,16),(1,1),(261,1188),(59,158),(10,16),(1,1),(0,0)]
for n in range(13,22):
    b=4 if n<=16 else 5
    miss=max([3+45*C(n,b+1)]+[E4(m)+cross(n,m,5,b+1,45) for m in range(5,n)])
    cv=cover(n,b) if n<=4*b else (0,0,F(0))
    assert cv[:2]==expected_cover[n-13]
    E5[n]=max(miss,F(FULL[n-13],M),cv[2],F(14))
    print('rank5 small',n,'missing',str(miss),'cover',cv,'bound',str(E5[n]))
for n in range(22,65):
    h=(n+8)//5
    assert 4*(h-1)<n and 5*(h-1)-4<n
    v=max([3+45*C(n,h)]+[E4(m)+cross(n,m,5,h,45) for m in range(5,n)])
    E5[n]=max(F(14),v)
    if n>=23:E5[n]=min(F(n),E5[n])
assert max(E5.values())==F(2448649,50000)
print('maximum rank5 finite envelope',max(E5.values()),'at',max(E5,key=E5.get))
for n in range(44,65):
    h=(n+10)//6
    assert 5*(h-1)<n and 6*(h-1)-5<n
    indecomp=max([13+135*C(n,h)]+[E5[m]+cross(n,m,6,h,135) for m in range(6,n)])
    decomp=max([F(15)]+[E5[m]+1 for m in range(6,n-1)])
    v=max(indecomp,decomp)
    print('rank6',n,'combined ceil',ceildiv(v.numerator*M,v.denominator),'decomp ceil',ceildiv(decomp.numerator*M,decomp.denominator),'pass',v<n)
    if n>=50:assert v==F(2498649,50000) and v<n
