#!/usr/bin/env python3
"""Exact cycle transfer certificate; no numerical optimizers or dependencies."""
from fractions import Fraction as F
from functools import cmp_to_key
from math import gcd,lcm

def matmul(a,b):
    return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(3)) for j in range(3)) for i in range(3))
def transpose(a):return tuple(zip(*a))
def add(a,b):return tuple(tuple(a[i][j]+b[i][j] for j in range(3)) for i in range(3))
def scale(a,c):return tuple(tuple(c*x for x in r) for r in a)
def sub(a,b):return add(a,scale(b,-1))
def adj(a):
    # Cyclic cofactor indexing supplies the signs.
    return tuple(tuple(a[(j+1)%3][(i+1)%3]*a[(j+2)%3][(i+2)%3]-a[(j+1)%3][(i+2)%3]*a[(j+2)%3][(i+1)%3] for j in range(3)) for i in range(3))
def integerize(a):
    d=lcm(*(F(x).denominator for r in a for x in r))
    return tuple(tuple(int(d*x) for x in r) for r in a),d

I=((1,0,0),(0,1,0),(0,0,1))
UV=((0,0),(F(1,4),0),(F(1,3),F(1,3)),(F(1,3),F(9,20)),(F(1,4),F(9,20)),(F(7,40),F(3,8)))
def transfer(u,v):return ((1,-u,-u),(1,0,0),(0,-u,-v))
M=tuple(integerize(scale(transfer(u,v),120))[0] for u,v in UV)
for (u,v),m in zip(UV,M):assert m==scale(transfer(u,v),120)
S=((20,20,20),(18,46,19),(8,-18,-20))
J=adj(S);det=matmul(J,S)[0][0]
assert det!=0 and matmul(J,S)==scale(I,det) and matmul(S,J)==scale(I,det)
if det<0:J=scale(J,-1);det=-det
def conjugate(m):return matmul(matmul(J,m),S)
N=tuple(conjugate(m) for m in M)
assert min(x for m in N for r in m for x in r)>0
print('positive similarity: det',det,'min entry',min(x for m in N for r in m for x in r),'scale',120*det)
A=((1,0,0),(1,0,0),(0,0,0));W=((0,1,1),(0,0,0),(0,1,0));E=((0,0,0),(0,0,0),(0,0,1))
def linear_tests(u):
    T=sub(A,scale(add(W,E),u))
    return (sub(A,T),sub(scale(T,8),scale(A,5)),sub(scale(T,4),scale(E,5)),add(scale(T,4),scale(E,5)),W,add(scale(W,7),scale(E,15)))
LS=tuple(tuple(integerize(scale(l,4))[0] for l in linear_tests(u)) for u in (0,F(1,4)))
for u,ls in zip((0,F(1,4)),LS):assert ls==tuple(scale(l,4) for l in linear_tests(u))

# Short words: exact sparse multiplication by 120*M.
ps=[tuple(x for r in I for x in r)]
for k in range(1,8):
    new=[]
    for p in ps:
        a,b,c,d,e,f,g,h,i=p
        for u,v in UV:
            U,V=int(120*u),int(120*v)
            new.append((120*a-U*(d+g),120*b-U*(e+h),120*c-U*(f+i),120*a,120*b,120*c,-U*d-V*g,-U*e-V*h,-U*f-V*i))
    ps=new
    if k==1:continue
    mins=[[None]*6 for _ in range(2)]
    for p in ps:
        a,w,e=p[0]+p[1],p[3]+p[5]+p[6],p[8]
        for z in (0,1):
            t4=4*a-z*(w+e)
            vals=(4*a-t4,8*t4-20*a,4*t4-20*e,4*t4+20*e,4*w,28*w+60*e)
            for i,v in enumerate(vals):
                if mins[z][i] is None or v<mins[z][i]:mins[z][i]=v
    assert min(x for row in mins for x in row)>=0
    print('short',k,'words',len(ps),'integer minima u=0 / 1/4:',mins)

# Exact convex hull in normalized homogeneous coordinates.
def norm(v):
    g=gcd(*v);assert g>0
    return tuple(x//g for x in v)
def cmp(v,w):
    sv,sw=sum(v),sum(w)
    for i in (0,1):
        c=v[i]*sw-w[i]*sv
        if c:return 1 if c>0 else -1
    return 0
def orient(a,b,c):
    return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
def hull(vs):
    vs=sorted(set(map(norm,vs)),key=cmp_to_key(cmp))
    lo=[];hi=[]
    for v in vs:
        while len(lo)>=2 and orient(lo[-2],lo[-1],v)<=0:lo.pop()
        lo.append(v)
    for v in reversed(vs):
        while len(hi)>=2 and orient(hi[-2],hi[-1],v)<=0:hi.pop()
        hi.append(v)
    return lo[:-1]+hi[:-1] if len(vs)>1 else vs
def row_times(v,m):return tuple(sum(v[i]*m[i][j] for i in range(3)) for j in range(3))
def genhull(ms,n):
    vs=list(I)
    for k in range(n):vs=hull(row_times(v,m) for v in vs for m in ms)
    return vs
rows=genhull(N,5);cols=genhull(tuple(map(transpose,N)),3)
assert len(rows)==len(cols)==11
print('boundary hulls:',len(rows),'rows',len(cols),'columns')
for u,ls in zip((0,F(1,4)),LS):
    mins=[]
    for l in ls:
        n=conjugate(l)
        mi=min(F(sum(row_times(v,n)[i]*w[i] for i in range(3)),sum(v)*sum(w)*4*det) for v in rows for w in cols)
        assert mi>=0
        mins.append(mi)
    print('long boundary u=',u,'minimum normalized entries',mins)
print('all cycle inequalities proved for every length >=3 and every u in [0,1/4]')
