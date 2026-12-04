#!/usr/bin/env python3
"""Independent exact terminal-color witness: K4(10,11,11,11,11,11) edge-sum K4."""
from fractions import Fraction as F
from itertools import combinations

def partitions(n):
    if n==0:
        yield ()
        return
    for p in partitions(n-1):
        for k in range(max(p,default=-1)+2):
            yield p+(k,)

def val(x,lens):
    # Path color-count A_l(x) for prescribed distinct end colors; B=A+(-1)^l
    A=[((x-1)**l-(-1)**l)/x for l in lens]
    B=[a+(-1)**l for a,l in zip(A,lens)]
    ans=0
    for p in partitions(4):
        k=max(p)+1
        v=F(1)
        for j in range(k):v*=x-j
        for i,(a,b) in enumerate(combinations(range(4),2)):
            v*=B[i] if p[a]==p[b] else A[i]
        ans+=v
    return ans
# Instead of finite difference, compute exact jets (value, derivative, second derivative)
# by ordinary polynomial arithmetic for the 15 equality partitions.
def add(a,b):
    return tuple(x+y for x,y in zip(a,b))
def mul(a,b):
    return (a[0]*b[0],a[1]*b[0]+a[0]*b[1],a[2]*b[0]+2*a[1]*b[1]+a[0]*b[2])
def inv(a):
    return (1/a[0],-a[1]/a[0]**2,2*a[1]**2/a[0]**3-a[2]/a[0]**2)
def power(a,k):
    r=(F(1),F(0),F(0))
    for _ in range(k):r=mul(r,a)
    return r
def jet(x,lens):
    X=(x,F(1),F(0)); Y=(x-1,F(1),F(0))
    A=[mul(add(power(Y,l),(F(-(-1)**l),F(0),F(0))),inv(X)) for l in lens]
    B=[add(a,(F((-1)**l),F(0),F(0))) for a,l in zip(A,lens)]
    ans=(F(0),F(0),F(0))
    for p in partitions(4):
        k=max(p)+1
        v=(F(1),F(0),F(0))
        for j in range(k):v=mul(v,(x-j,F(1),F(0)))
        for i,(a,b) in enumerate(combinations(range(4),2)):
            v=mul(v,B[i] if p[a]==p[b] else A[i])
        ans=add(ans,v)
    assert ans[0]==val(x,lens)
    return ans
z=F(347,400);x=1-1/z
p,p1,p2=jet(x,(10,11,11,11,11,11));assert p!=0
# Edge-sum with K4 contributes log|(x-2)(x-3)|.
curv=p2/p-(p1/p)**2-1/(x-2)**2-1/(x-3)**2
assert curv/z**2>F(7,100)
assert curv>F(1,20)
print('PASS: order 65, rank 6; x=',x,'scaled curvature > 7/100; curvature > 1/20')
