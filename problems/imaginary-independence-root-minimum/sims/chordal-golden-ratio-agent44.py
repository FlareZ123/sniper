#!/usr/bin/env python3
"""Exact sharp bound for chordal complements with root i*golden ratio."""
from fractions import Fraction as F
from math import lcm

def mulx(v):
    a,b,c,d=v
    return (-d,a,b-3*d,c)

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def scale(a,k):return tuple(k*x for x in a)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def mul(a,b):
    s=(0,0,0,0)
    for t in b:
        s=add(s,scale(a,t));a=mulx(a)
    return s

# Work in Q[x]/(x^4+3x^2+1). p=1+x is invertible there.
P=(1,1,0,0); inverse=tuple(F(t,5) for t in (4,-4,1,-1));one=(1,0,0,0)
assert mul(P,inverse)==one
V=[one]
for j in range(1,73):V.append(mul(V[-1],inverse))
h=(0,3,0,1)
assert mulx(h)==(-1,0,0,0)
sep=tuple(F(t,4) for t in (9,17,-15,-47))
assert dot(sep,h)==1 and all(dot(sep,V[j])<=0 for j in range(1,10))

# Exact 4x4 inversion, yielding coefficients in support basis.
def inverse_matrix(A):
    M=[list(map(F,row))+[F(i==j) for j in range(4)] for i,row in enumerate(A)]
    for k in range(4):
        i=next(i for i in range(k,4) if M[i][k]);M[k],M[i]=M[i],M[k]
        v=M[k][k];M[k]=[x/v for x in M[k]]
        for i in range(4):
            if i==k:continue
            v=M[i][k];M[i]=[x-v*y for x,y in zip(M[i],M[k])]
    return [row[4:] for row in M]

def check(r,N,indices,dual):
    U=inverse_matrix([[V[j][i] for j in indices] for i in range(4)])
    co=lambda v:tuple(dot(row,v) for row in U)
    b=co(h);d=dot(dual,h);slack=N-r-d
    assert all(dot(dual,V[j])<=1 for j in range(1,r+1))
    assert all(dot(dual,V[j])==1 for j in indices)
    if slack<0:return (0,0)
    weights=[(1-dot(dual,V[j]),j) for j in range(1,r+1) if j not in indices]
    assert all(w>0 for w,j in weights)
    # Scale the slack and support coordinates separately to exact integers.
    D=lcm(slack.denominator,*(w.denominator for w,j in weights));B=int(D*slack)
    wj=sorted([(int(D*w),j) for w,j in weights],reverse=True)
    C={j:co(V[j]) for w,j in wj}
    M=lcm(*(x.denominator for v in [b,*C.values()] for x in v));z=tuple(int(M*x) for x in b)
    C={j:tuple(int(M*x) for x in v) for j,v in C.items()}
    leaves=0;nodes=0;solutions=[]
    def dfs(i,budget,cur,used,arr):
        nonlocal leaves,nodes
        nodes+=1
        if i==len(wj):
            leaves+=1
            if all(x>=0 and x%M==0 for x in cur):
                k=tuple(x//M for x in cur)
                if sum(k)+used<=N-r:
                    e=[0]*(r+1)
                    for j,v in zip(indices,k):e[j]=v
                    for j,v in arr:e[j]=v
                    assert tuple(sum(e[j]*V[j][a] for j in range(1,r+1)) for a in range(4))==h
                    solutions.append(e[1:]);return
            return
        w,j=wj[i];v=C[j]
        for t in range(min(budget//w,N-r-used)+1):
            dfs(i+1,budget-t*w,tuple(a-t*c for a,c in zip(cur,v)),used+t,arr+[(j,t)])
    dfs(0,B,z,0,[])
    print('r',r,'N',N,'nodes',nodes,'leaves',leaves,'solutions',len(solutions),flush=True)
    return (leaves,solutions)

D10=tuple(F(t,24) for t in (3841,4837,-9007,-13111))
D11=tuple(F(t,124) for t in (4898,15830,-11338,-41221))
assert dot(D10,h)==F(175,3) and dot(D11,h)==F(6269,124)
assert all(dot(D11,V[j])<=1 for j in range(1,73))
# r>=21 would give at least 21+ceil(6269/124)=72 vertices.
assert not check(10,71,(1,4,5,10),D10)[1]
L=0
for r in range(11,21):
    n,sol=check(r,71,(4,5,10,11),D11);L+=n;assert not sol
print('PASS: no chordal complement through 71 vertices, leaves r=11..20',L)
# Explicit r=12 chordal witness with n_d as perfect-elimination degree counts.
counts=[6,16,15,12,1,1,2,12,4,1,1,1]
assert sum(counts)==72 and all(t>=1 for t in counts)
E=[0]+[counts[12-j]-1 for j in range(1,13)]
assert tuple(sum(E[j]*V[j][a] for j in range(1,13)) for a in range(4))==h
print('PASS: 72-vertex chordal witness, r=12 degree counts',counts)
# Equality profiles, all possible r <= 21 by the same dual.
expected={12:[[0,0,0,3,11,1,0,0,11,14,15,5]],
          13:[[0,0,0,3,11,0,2,0,0,34,4,0,5]]}
for r in range(10,22):
    z=check(r,72,(1,4,5,10) if r==10 else (4,5,10,11),D10 if r==10 else D11)[1]
    assert sorted(z)==expected.get(r,[])
print('PASS: exactly two elimination-degree profiles at order 72')
