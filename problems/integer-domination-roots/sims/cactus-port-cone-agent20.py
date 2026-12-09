#!/usr/bin/env python3
"""Exact all-length cycle block-port certificate for general cactuses.
Only integer arithmetic; no graph-size cutoff or numerical optimizer.
"""
from fractions import Fraction as F
from functools import cmp_to_key
from math import gcd
I=((1,0,0),(0,1,0),(0,0,1))
UV=((0,0),(30,0),(40,40),(40,54),(30,54),(21,45)) # 120 times K vertices
M=tuple(((120,-u,-u),(120,0,0),(0,-u,-v)) for u,v in UV)
S=((20,20,20),(18,46,19),(8,-18,-20))
def matmul(a,b):return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(3)) for j in range(3)) for i in range(3))
def transpose(a):return tuple(zip(*a))
def row(v,m):return tuple(sum(v[i]*m[i][j] for i in range(3)) for j in range(3))
def col(m,v):return row(v,transpose(m))
def dot(v,w):return sum(x*y for x,y in zip(v,w))
def adj(a):return tuple(tuple(a[(j+1)%3][(i+1)%3]*a[(j+2)%3][(i+2)%3]-a[(j+1)%3][(i+2)%3]*a[(j+2)%3][(i+1)%3] for j in range(3)) for i in range(3))
J=adj(S);det=matmul(J,S)[0][0]
if det<0:J=tuple(tuple(-x for x in r) for r in J);det=-det
assert matmul(J,S)==matmul(S,J)==tuple(tuple(det*x for x in r) for r in I)
def sim(a):return matmul(matmul(J,a),S)
N=tuple(sim(m) for m in M)
assert min(x for m in N for r in m for x in r)>0
def norm(v):
    g=gcd(*v);assert g>0
    return tuple(x//g for x in v)
def cmp(v,w):
    sv,sw=sum(v),sum(w)
    for i in (0,1):
        c=v[i]*sw-w[i]*sv
        if c:return 1 if c>0 else -1
    return 0
def orient(a,b,c):return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
def hull(vs):
    vs=sorted(set(map(norm,vs)),key=cmp_to_key(cmp));lo=[];hi=[]
    for v in vs:
        while len(lo)>=2 and orient(lo[-2],lo[-1],v)<=0:lo.pop()
        lo.append(v)
    for v in reversed(vs):
        while len(hi)>=2 and orient(hi[-2],hi[-1],v)<=0:hi.pop()
        hi.append(v)
    return lo[:-1]+hi[:-1] if len(vs)>1 else vs
def genhulls(ms,n):
    h=[list(I)]
    for _ in range(n):h.append(hull(row(v,m) for v in h[-1] for m in ms))
    return h
rs=genhulls(N,8);cs=genhulls(tuple(map(transpose,N)),4)
# |tr(E P)| <= tr(A P)/2 for length >=9: left six and right three factors.
for sign in (-1,1):
    l=sim(((1,0,0),(1,0,0),(0,0,2*sign)))
    m=min(F(dot(row(v,l),w),sum(v)*sum(w)*det) for v in rs[6] for w in cs[3])
    assert m>0
    print('long cycle A +/- 2E:',sign,'min',m,'hulls',len(rs[6]),len(cs[3]))
# Port boundary inequalities. Alpha and beta below are 3 times true values.
er=row((0,0,1),S);ec=col(J,(0,0,1))
ars=[row((3,-u,-u),S) for u in (0,1)]
bcs=[col(J,(3-u,3,-u)) for u in (0,1)]
assert min(x for a in ars+bcs for x in a)>0
for k,num,den in ((4,1,1),(3,21,20)):
    hi=max(F(3*abs(dot(er,v)),dot(a,v)) for a in ars for v in cs[k])
    assert hi<=F(num,den)
    print('left boundary',k,'ratio',hi,'<=',F(num,den),'hull',len(cs[k]))
for k,num,den in ((8,1,1),(3,37,20)):
    hi=max(F(3*abs(dot(v,ec)),dot(v,b)) for b in bcs for v in rs[k])
    assert hi<=F(num,den)
    print('right boundary',k,'ratio',hi,'<=',F(num,den),'hull',len(rs[k]))
assert F(21,20)*F(37,20)<F(9,4)
# Short words: depth-first traversal, O(depth) memory. P=120^k times product.
cycle_mins=[None]*9;port_mins=[None]*8;counts=[0]*9
def visit(p,k):
    counts[k]+=1
    a,b,c,d,e,f,g,h,i=p
    if k>=2:
        m=a+b-2*abs(i)
        if cycle_mins[k] is None or m<cycle_mins[k]:cycle_mins[k]=m
    if k<=7:
        mi=None
        for v in (0,1):
            X=(3-v)*a+3*b-v*c;Y=(3-v)*d+3*e-v*f;Z=(3-v)*g+3*h-v*i
            for u in (0,1):
                a9=3*X-u*(Y+Z);y=3*c-u*(f+i)
                m=min(a9-3*abs(Z),a9-3*abs(y),a9-4*abs(i))
                if mi is None or m<mi:mi=m
        if port_mins[k] is None or mi<port_mins[k]:port_mins[k]=mi
    if k==8:return
    for u,v in UV:
        visit((120*a-u*(d+g),120*b-u*(e+h),120*c-u*(f+i),120*a,120*b,120*c,-u*d-v*g,-u*e-v*h,-u*f-v*i),k+1)
visit((1,0,0,0,1,0,0,0,1),0)
assert counts==[6**k for k in range(9)]
assert min(cycle_mins[2:])>=0 and min(port_mins)>=0
print('short cycle minima 2..8:',cycle_mins[2:])
print('short port minima 0..7:',port_mins)
print('counts:',counts)
print('all port inequalities proved for every cycle length')
