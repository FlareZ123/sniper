"""Exact rational certificate and integer residual realization for unequal shared core."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb, prod

def require(c, label):
    if not c: raise RuntimeError(label)

def fl(q): return q.numerator // q.denominator

def root_floor(n,k):
    assert n>=0
    lo,hi=0,1 << ((n.bit_length()+k-1)//k)
    while lo<hi:
        m=(lo+hi+1)//2
        if m**k<=n: lo=m
        else: hi=m-1
    return lo

def elementary(w,k):
    return sum(prod(v) for v in combinations(w,k))

a,b,L,h=Q(37,36),Q(35,36),Q(9461,25),Q(1,1000)
y=Q(207027264599447,50000000000000)
S={k:elementary([a]*3+[b]*3,k) for k in range(2,7)}
B6=S[6]+h**6; B5=S[5]+7*h**5; B4=S[4]+21*h**4
B3=(B4-B5/L)*B5/B6
A1,A2,U=B3/L,B5/L,B6*L/B5
r3=B3-(S[3]-a**3+y**3)-34*h**3
q=Q(1001,10**6)
require(y>a and h**3<r3<q**3,'rank three slack')
Dlo=A1+U-(S[2]-3*a*a+3*y*y)-31*h*h-3*q*q
require(Dlo>Q(1,1000),'rank two lower bound')
Dhi=A1+U-(S[2]-3*a*a+3*y*y)-31*h*h
require(Dhi<1 and 3*b+3*y+15*h+3*q+2<L,'mass budget')
require(B5/L**5>Q(8785,10**10)**2,'improved ratio')
s=Q(3789,10); v=71-36/s
vroot=Q(root_floor(fl(v*10**30),3),10**10)
require(vroot**3<=v,'old root lower interval')
require(s/6+(90-36/s)/s-12-3*vroot*vroot<0,'old slice s > 378.9')
require(B5/L**5>6/s**5,'strictly beats slice upper')
print('rank-three residual',float(r3),'rank-two lower slack',float(Dlo))
print('rational leading ratio squared > (8.785e-7)^2; exceeds entire saturated slice')

def construct(n):
    z=fl(Q(n)/L); A=fl(a*z); B=fl(b*z); Y=fl(y*z)
    a1=fl(A1*z*z); a2=fl(A2*z**4); u=fl(U*z*z)
    f=[1,0,a1,0,a2,0,1]; g=[1,n,u,1]
    target=[0]*10
    for i,fi in enumerate(f):
        for j,gj in enumerate(g):target[i+j]+=fi*gj
    actual=[0]*10; actual[0]=1
    for k in range(1,7):
        actual[k]=elementary([A]*3+[B]*3,k)+elementary([Y]*3,k)-elementary([A]*3,k)
    block_count=0
    for k in range(9,1,-1):
        r=target[k]-actual[k]
        require(r>=0,('negative residual',k,r))
        while r:
            part=root_floor(r,k)
            require(part>=1,('root_floor',k,r))
            for j in range(1,k+1):actual[j]+=comb(k,j)*part**j
            r-=part**k;block_count+=1
    require(actual[1]<=n,'mass exceeded')
    actual[1]=n
    require(actual==target,'coefficient equality')
    ff=lambda x: 1+a1*x+a2*x*x+x*x*x
    require(ff(-a2)<0 and ff(-a2+1)>0,'large negative root bracket')
    require(Q(a2-1,n**4)>Q(8785,10**10)**2,'finite root ratio')
    print('n=10^'+str(len(str(n))-1),'exact clique counts and root bracket PASS; blocks',block_count)
for e in [40,60,90]:construct(10**e)
print('ALL EXACT CHECKS PASS')
