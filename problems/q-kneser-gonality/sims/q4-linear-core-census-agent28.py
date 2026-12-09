#!/usr/bin/env python3
"""Quaternary rank-five low-core normal form: GL_3(4) relative-pencil census.
F_64 polynomial t^6+t+1, F_4={0,1,58,59}; basis 1,t,t^2.
"""
from itertools import product
from collections import Counter
from math import comb
import time
Q=64
F=(0,1,58,59)

def mul(x,y):
    z=0
    while y:
        if y&1:z^=x
        y>>=1;x<<=1
        if x&64:x^=67
    return z
M=[[mul(a,b) for b in range(64)] for a in range(64)]
I=[0]+[next(b for b in range(1,64) if M[a][b]==1) for a in range(1,64)]
P=[[1]*64 for _ in range(3)]
for j in range(3):
    for a in range(64):
        x=a
        for _ in range(j):x=M[M[x][x]][M[x][x]]
        P[j][a]=x
TR=[a^P[1][a]^P[2][a] for a in range(64)]
assert set(TR)==set(F)
CO=[None]*64
for v in product(F,repeat=3):
    x=v[0]^M[2][v[1]]^M[4][v[2]]
    assert CO[x] is None
    CO[x]=v
BAS=(1,2,4)
V=tuple(range(1,64))
PROJ=tuple(a for a in V if next(x for x in CO[a] if x)==1)
assert len(PROJ)==21

def mat_eval(U,a):
    x,y,z=CO[a]
    return M[U[0]][x]^M[U[1]][y]^M[U[2]][z]

def mats():
    for a in V:
        A={M[a][c] for c in F}
        for b in V:
            if b in A:continue
            AB={x^M[b][c] for x in A for c in F}
            for c in V:
                if c not in AB:yield (a,b,c)

def orbits():
    unseen=set(mats());assert len(unseen)==181440
    G=[tuple(M[s][P[j][b]] for b in BAS) for s in V for j in range(3)]
    assert len(set(G))==189
    reps=[]
    while unseen:
        U=min(unseen)
        orbit=set()
        for G0 in G:
            V0=tuple(mat_eval(U,a) for a in G0)
            for s in V:
                for j in range(3):orbit.add(tuple(M[s][P[j][a]] for a in V0))
        assert orbit<=unseen
        unseen.difference_update(orbit)
        reps.append((U,len(orbit)))
    assert sum(n for _,n in reps)==181440
    return reps

def rref(A):
    A=[list(a) for a in A];n=len(A[0]);r=0;piv=[]
    for j in range(n):
        k=next((k for k in range(r,len(A)) if A[k][j]),None)
        if k is None:continue
        A[r],A[k]=A[k],A[r];v=I[A[r][j]]
        A[r]=[M[v][x] for x in A[r]]
        for k in range(len(A)):
            if k!=r and A[k][j]:
                v=A[k][j];A[k]=[x^M[v][y] for x,y in zip(A[k],A[r])]
        piv.append(j);r+=1
        if r==len(A):break
    return A[:r],piv

def nullspace(A):
    R,piv=rref(A);n=len(A[0]);ans=[]
    for j in range(n):
        if j in piv:continue
        v=[0]*n;v[j]=1
        for row,k in zip(R,piv):v[k]=row[j]
        ans.append(v)
    return ans

def eval_rows(U):
    A=[]
    for a in PROJ:
        w=I[mat_eval(U,a)];row=[]
        for ai in CO[a]:
            for wi in CO[w]:
                for b in BAS:
                    row.append(TR[M[M[M[ai][wi]][b]][I[a]]])
        A.append(row)
    return A

def count_full_support(R):
    # MacWilliams: evaluate weight enumerator of dual at (3,-1), divide by |dual|.
    D=nullspace(R);n=len(R[0]);d=len(D)
    # packed two-bit field vector, addition XOR
    num={a:i for i,a in enumerate(F)}
    vecs=[[sum(num[M[c][x]]<<(2*j) for j,x in enumerate(v)) for c in F] for v in D]
    mask=sum(1<<(2*j) for j in range(n))
    hist=Counter()
    def dfs(i,z):
        if i==d:
            w=((z|(z>>1))&mask).bit_count();hist[w]+=1;return
        for v in vecs[i]:dfs(i+1,z^v)
    if d>12:return None,d
    dfs(0,0)
    total=sum(c*3**(n-w)*(-1)**w for w,c in hist.items());assert total%4**d==0
    return total//4**d,d

if __name__=='__main__':
    start=time.monotonic()
    for U,size in orbits():
        rows=eval_rows(U);R,piv=rref(list(zip(*rows)))
        full,dualdim=count_full_support(R)
        print(U,size,'rank',len(R),'dual',dualdim,'full_support',full,'gauge_classes',None if full is None else full*4**(15-len(R)),flush=True)
    print('elapsed',time.monotonic()-start)
