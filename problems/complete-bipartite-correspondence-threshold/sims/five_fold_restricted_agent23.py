#!/usr/bin/env python3
"""Exact replay of five-fold marginal and restricted 280-leaf results.

Python 3 + NumPy (integer arithmetic only) + C++17 compiler. The C++
certificate independently searches all six group masks of size <=27.
"""
from itertools import permutations, combinations, product
from math import gcd, prod
from collections import Counter
from pathlib import Path
import subprocess, tempfile
import numpy as np

P=list(permutations(range(5))); I={p:i for i,p in enumerate(P)}
M=np.array([[I[tuple(a[j] for j in b)] for b in P] for a in P],dtype=np.int64)
Inv=np.array([next(j for j in range(120) if M[i,j]==0) for i in range(120)])
par=[sum(p[i]>p[j] for i in range(5) for j in range(i+1,5))%2 for p in P]

def group(gens):
    seen={0}; todo=[0]
    for x in todo:
        for y in gens:
            z=int(M[x,y])
            if z not in seen: seen.add(z); todo.append(z)
    return sorted(seen)

def perm(*cycles):
    p=list(range(5))
    for c in cycles:
        for i,x in enumerate(c): p[x]=c[(i+1)%len(c)]
    return I[tuple(p)]

B=set()
for T in combinations(range(5),3):
    R=sorted(set(range(5))-set(T)); a=list(range(5)); b=list(range(5))
    for i in range(3): a[T[i]]=T[(i+1)%3]; b[T[i]]=T[(i+2)%3]
    for u,v in product(range(2),repeat=2):
        c=a[:]; d=b[:]
        if u: c[R[0]],c[R[1]]=c[R[1]],c[R[0]]
        if v: d[R[0]],d[R[1]]=d[R[1]],d[R[0]]
        B.add((I[tuple(c)],I[tuple(d)])); B.add((I[tuple(d)],I[tuple(c)]))
assert len(B)==80
B=np.array(sorted(B),dtype=np.int64); BA,BB=B[:,0],B[:,1]
D=sorted(set(BA)); assert len(D)==40
assert Counter(BA)==Counter(BB)==Counter({d:2 for d in D})
assert Counter(int(M[Inv[a],b]) for a,b in B)==Counter({d:2 for d in D})
Dg=[set(M[D,g]) for g in range(120)]
S3=group([perm((0,1)),perm((0,1,2))]); assert len(S3)==6
assert Counter(len(Dg[0]&Dg[g]) for g in range(1,120))==Counter({4:10,10:24,14:40,16:45})
assert all(sum(x in Dg[g] for g in S3)==2 for x in range(120))
mask=[sum(1<<int(x) for x in a) for a in Dg]; full=(1<<120)-1
assert all(mask[0]|mask[i]|mask[j]|mask[k]!=full for i,j,k in combinations(range(1,120),3))
print('D: size 40; min pair overlap 4; no four-cover; S3 double-cover',flush=True)

# A same-parity pair in S3. Constraints in every common first row.
h=perm((0,1,2)); by_a={a:BB[BA==a].tolist() for a in D}
C=set()
for x in Dg[0]&Dg[h]:
    a=int(x); b=int(M[x,Inv[h]])
    for y in range(120):
        C.add(tuple(sorted([int(M[Inv[t],y]) for t in by_a[a]]+
                           [120+int(M[Inv[t],y]) for t in by_a[b]])))
assert len(C)==1500
A=np.zeros((len(C),240),dtype=np.int64)
for i,c in enumerate(sorted(C)):
    assert len(c)==4 and par[c[0]]!=par[c[1]] and par[c[2]-120]!=par[c[3]-120]
    A[i,list(c)]=1
assert np.all(A.sum(axis=0)==25)
Q=A.T@A
assert np.all(Q.sum(axis=1)==100)
# Annihilator: exact by CRT and induced-infinity norm bound.
roots=[0,6,7,9,10,12,15,19,20,21,24,25,29,30,33,35,39,40,44,45,51,54,57,100]
mods=[1000000007,1000000009,1000000021,1000000033,1000000087,1000000093,1000000097]
assert all(gcd(a,b)==1 for a,b in combinations(mods,2))
assert prod(mods)>200**len(roots)
assert 200*max(mods)<2**63
for p in mods:
    R=np.eye(240,dtype=np.int64)
    for v in roots: R=(Q@R-v*R)%p
    assert not R.any()
# The explicit 3-dimensional kernel, with a matching rank lower bound mod 101.
Z=np.array([[1]*120+[-1]*120, [1-2*p for p in par]+[0]*120,
            [0]*120+[1-2*p for p in par]],dtype=np.int64).T
assert not (A@Z).any() and np.all(np.diag(Z.T@Z)>0)
assert np.count_nonzero(Z.T@Z)==3
R=Q%101; rank=0
for c in range(240):
    nz=np.flatnonzero(R[rank:,c])
    if len(nz)==0: continue
    j=rank+nz[0]; R[[rank,j]]=R[[j,rank]]
    R[rank]=R[rank]*pow(int(R[rank,c]),-1,101)%101
    R[rank+1:]=(R[rank+1:]-R[rank+1:,c,None]*R[rank])%101
    rank+=1
assert rank==237
print('same-parity pair: 1500 clauses, degree 25, rank 237, positive Gram spectrum >= 6',flush=True)

# Quotient by a right D10 on the second coordinate.
H=group([perm((0,1,2,3,4)),perm((1,4),(2,3))]); assert len(H)==10
q=np.full(120,-1,dtype=np.int64); reps=[]
for g in range(120):
    if q[g]<0: q[M[g,H]]=len(reps); reps.append(g)
rows=[[] for _ in range(120*len(reps))]
for i,g in enumerate(S3):
    for j,h in enumerate(reps):
        for z in np.unique(M[BA,g]*len(reps)+q[M[BB,h]]): rows[z].append(i*len(reps)+j)
C=sorted(set(tuple(r) for r in rows))
assert len(C)==738 and all(len(c)==4 and len({v//12 for v in c})==2 for c in C)
# Existing explicit 280-leaf witness from Agent 17, full check.
w=[1124,219,1123,510,216,1093,1097,1126,506,513,220,1103,279,571,1120,224,276,574,280,572,1119,223,226,1116,509,1101,505,1098]
centers=[(v//12,int(M[reps[v%12],h])) for v in w for h in H]
assert len(set(centers))==280
assert len(set(int(120*M[a,g]+M[b,h]) for a,b in B for g,h in centers))==14400
print('existing 280-leaf witness: exact full-universe check passed',flush=True)

with tempfile.TemporaryDirectory() as tmp:
    exe=Path(tmp)/'exact'
    src=Path(__file__).with_name('five_fold_restricted_agent23.cpp')
    subprocess.run(['g++','-std=c++17','-O3',str(src),'-o',str(exe)],check=True)
    data=str(len(C))+'\n'+'\n'.join(' '.join(map(str,c)) for c in C)+'\n'
    subprocess.run([str(exe)],input=data,text=True,check=True)
