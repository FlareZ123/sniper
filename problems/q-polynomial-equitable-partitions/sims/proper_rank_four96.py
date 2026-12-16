#!/usr/bin/env python3
"""Exact (2,2,1) orbit exclusion; mirrors ProperRankFour96.lean.
No external dependencies.  Derive both matrix tables from S5 orbitals.
"""
from itertools import permutations
X=sorted(set(permutations((0,0,1,1,2))))
assert len(X)==30

def key(x,y):
    c=[0]*9
    for a,b in zip(x,y):c[3*a+b]+=1
    return min(tuple(c),tuple(c[3*b+a] for a in range(3) for b in range(3)))

keys=sorted({key(x,y) for x in X for y in X if x!=y})
assert len(keys)==8
orb=[[-1 if x==y else keys.index(key(x,y)) for y in X] for x in X]
rows=[next(i for i,x in enumerate(X) if x[0]==j) for j in range(3)]
B=[(1,0),(0,1),(-2,-2)]

def swap(x,i,j):
    y=list(x);y[i],y[j]=y[j],y[i];return tuple(y)

reps=[];anti=[];seen=set()
for x in X:
    if x[0]==x[1] or x[2]==x[3] or x in seen:continue
    y=swap(x,0,1);z=swap(x,2,3);w=swap(y,2,3)
    seen|={x,y,z,w};reps.append(x)
    anti.append([int(t==x)-int(t==y)-int(t==z)+int(t==w) for t in X])
assert reps==[(0,1,0,1,2),(0,1,0,2,1),(0,1,1,2,0),(0,2,0,1,1),(1,2,0,1,0)]
Ts=[];Cs=[]
for k in range(8):
    q=[[sum(B[X[j][0]][z] for j in range(30) if orb[i][j]==k)
        for z in range(2)] for i in rows]
    assert q[2]==[-2*(q[0][z]+q[1][z]) for z in range(2)]
    Ts.append(q[0]+q[1])
    Cs.append([[sum(v[j] for j in range(30) if orb[X.index(x)][j]==k)
        for v in anti] for x in reps])

def mv(M,v):return [sum(a*b for a,b in zip(row,v)) for row in M]
def sm(l,v):return [l*x for x in v]
ws=[[1,-1,1,0,0],[0,-1,-1,1,1],[0,1,1,0,0]]
survivors=[]
for mask in range(256):
    u,v,w,z=[sum(T[k] for i,T in enumerate(Ts) if mask>>i&1) for k in range(4)]
    M=[[sum(Cs[k][i][j] for k in range(8) if mask>>k&1)
        for j in range(5)] for i in range(5)]
    for l in range(-29,30):
        m=u+z-l
        if l==m or (u-l)*(z-l)!=v*w:continue
        if v:a,b=v,l-u
        elif w:a,b=l-z,w
        elif l==u:a,b=1,0
        else:a,b=0,1
        c=-2*a-2*b
        if len({a,b,c})<3:continue
        g=[(a-b)**2,(a-b)*(a-c),(a-b)*(b-c),(a-b)*(a-c),(a-b)*(b-c)]
        if mv(M,g)!=sm(m,g):continue
        h=next((i for i,h in enumerate(ws) if mv(M,h)==sm(l,h)),None)
        assert h is not None, (mask,l)
        survivors.append((mask,l,h))
print('T =',Ts)
print('C =',Cs)
print('All scalar-quadratic candidates (mask, lambda1, witness index):',survivors)
print('PASS: all 256 masks and all 59 integer eigenvalues excluded.')
