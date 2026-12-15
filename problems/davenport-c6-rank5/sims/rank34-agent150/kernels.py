#!/usr/bin/env python3
"""Exhaustive six-term GL normalization, literal holes, polar-radical full fibers.
All arithmetic is in F3; no numerical rank or external libraries."""
import itertools as it
import sys
P=(1,3,9,27)
F=[tuple(v//p%3 for p in P) for v in range(81)]
def code(x): return sum((a%3)*p for a,p in zip(x,P))
A=[[code(a+b for a,b in zip(x,y)) for y in F] for x in F]
neg=[A[x][x] for x in range(81)]
def dot(x,y): return sum(a*b for a,b in zip(x,y))%3
def subs(B):
    S={0}
    q=[1]+[0]*80
    for b in B:
        if neg[b] in S: return None,None
        S|={A[b][t] for t in S}
        q=[(q[t]-q[A[neg[b]][t]])%3 for t in range(81)]
    return S,q
def orbit(B):
    for I in it.combinations(range(6),4):
        bs=[F[B[i]] for i in I]
        im=[code(sum(a*b[j] for a,b in zip(x,bs)) for j in range(4)) for x in F]
        if len(set(im))!=81: continue
        inv=[0]*81
        for x,y in enumerate(im): inv[y]=x
        rem=[F[inv[B[i]]] for i in range(6) if i not in I]
        for perm in it.permutations(range(4)):
            yield tuple(sorted(code(v[j] for j in perm) for v in rem))
def full(B,I,proj,d):
    S={0}
    for i,b in enumerate(B):
        if i not in I: S|={A[b][t] for t in S}
    return sum(1<<j for j in range(3**d) if all(t in S for t in range(81) if proj[t]==j))
def project(B,S,q):
    T=0
    for x in B:T=A[T][x]
    Z=neg[T]; c=q[Z]
    Q=[(q[A[Z][x]]-c)%3 for x in range(81)]
    M=[[(Q[A[i][j]]-Q[i]-Q[j])%3 for j in P] for i in P]
    assert all(Q[x]==2*sum(F[x][i]*M[i][j]*F[x][j] for i in range(4) for j in range(4))%3 for x in range(81))
    cols=[]
    for j in range(4):
        cand=cols+[j]
        if len({tuple(sum(x[i]*M[i][k] for i in range(4))%3 for k in cand) for x in F})==3**len(cand):cols=cand
    d=len(cols)
    proj=[code(sum(x[i]*M[i][k] for i in range(4))%3 for k in cols) for x in F]
    assert all(len({Q[x] for x in range(81) if proj[x]==j})==1 for j in range(3**d))
    D=sorted({proj[neg[h]] for h in range(81) if h not in S})
    W=sorted({proj[x] for x in range(81) if Q[x]==2})
    assert all((q[h]==0) for h in range(81) if h not in S)
    assert {proj[A[Z][x]] for x in range(81) if proj[x] in D}=={proj[neg[x]] for x in range(81) if proj[x] in D}
    return d,proj,Z,D,W
I=(2,3,5)
seen=set(); counts={}; kernels={}; groups={}
for x,y in it.combinations_with_replacement(range(1,81),2):
    if (x,y) in seen:continue
    B=P+(x,y)
    S,q=subs(B)
    if S is None:continue
    seen.update(orbit(B))
    d,p,Z,D,W=project(B,S,q)
    kid=sum(counts.values())+1
    counts[d]=counts.get(d,0)+1
    if d<3:continue
    # Full fibers of literal subset sums after omitting a distinguished pair.
    # Negative fibers are used for two-pair compatibility.
    negproj={p[t]:p[neg[t]] for t in range(81)}
    singles=[full(B,{j},p,d) for j in I]
    doubles=[sum(1<<negproj[j] for j in range(3**d) if full(B,{a,b},p,d)>>j&1) for a,b in it.combinations(I,2)]
    signature=(d,p[Z],tuple(D),tuple(W),tuple(p[B[j]] for j in I),tuple(singles),tuple(doubles))
    owner=next((k for k,s in kernels.items() if s==signature),kid)
    kernels[kid]=signature
    groups.setdefault(owner,[]).append((kid,x,y))
assert len(seen)==1705 and counts=={2:10,3:10,4:6},(len(seen),counts)
assert groups[6]==[(6,1,39),(7,1,40),(8,1,41),(15,4,37),(19,4,44)],groups
assert groups[9]==[(9,1,42),(10,1,43),(16,4,38),(17,4,40)],groups
assert groups[20]==[(20,4,73)],groups
assert sorted(k for k in groups if kernels[k][0]==4)==[21,22,23,24,25,26]
with open(sys.argv[1],"w") as out:
    for k in sorted(groups):
        d,z,D,W,B,S,T=kernels[k]
        print(k,d,z,len(D),*D,len(W),*W,*B,*S,*T,file=out)
        print("class",k,"covers",groups[k],"rank",d,"literal projected holes",len(D),"shift sphere",len(W))
print("normalized",len(seen),"rank distribution",counts)
