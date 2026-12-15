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
    assert {proj[A[Z][neg[x]]] for x in range(81) if proj[x] in D}==set(D)
    return d,proj,Z,D,W
seen=set(); counts={}; kernels=[]
with open(sys.argv[1],'w') as out:
    for x,y in it.combinations_with_replacement(range(1,81),2):
        if (x,y) in seen:continue
        B=P+(x,y); S,q=subs(B)
        if S is None:continue
        seen.update(orbit(B)); d,p,Z,D,W=project(B,S,q)
        kid=sum(counts.values())+1; counts[d]=counts.get(d,0)+1
        if d!=4:continue
        inv=[0]*81
        for t,w in enumerate(p):inv[w]=t
        negp=[p[neg[inv[t]]] for t in range(81)]
        vals=[kid,4,p[Z],len(D),*D,len(W),*W]
        for j,b in enumerate(B):vals.extend((p[b],full(B,{j},p,4)))
        for i,j in it.combinations(range(6),2):
            v=full(B,{i,j},p,4); vals.append(sum(1<<negp[t] for t in range(81) if v>>t&1))
        print(*vals,file=out)
        c=q[Z]; Q=[(q[A[Z][v]]-c)%3 for v in range(81)]
        pol=[[(Q[A[inv[u]][inv[v]]]-Q[inv[u]]-Q[inv[v]])%3 for v in range(81)] for u in range(81)]
        with open(f'polar{kid}.txt','w') as f:
            for row in pol:print(*row,file=f)
        syms=set()
        for I in it.permutations(range(6),4):
            bs=[F[B[j]] for j in I]
            im=[code(sum(a*b[j] for a,b in zip(v,bs)) for j in range(4)) for v in F]
            if len(set(im))!=81 or sorted(im[b] for b in B)!=sorted(B):continue
            perm=tuple(p[im[inv[t]]] for t in range(81))
            assert perm[p[Z]]==p[Z] and sorted(perm[t] for t in D)==D and sorted(perm[t] for t in W)==W
            assert all(pol[u][v]==pol[perm[u]][perm[v]] for u in range(81) for v in range(81))
            syms.add(perm)
        with open(f'iso{kid}.txt','w') as f:
            for perm in sorted(syms):print(*perm,file=f)
        kernels.append((kid,x,y,len(syms)))
        print('kernel',kid,'extras',x,y,'automorphisms',len(syms))
assert len(seen)==1705 and counts=={2:10,3:10,4:6}
assert kernels==[(21,13,31,4),(22,13,32,2),(23,13,41,2),(24,13,58,8),(25,14,32,12),(26,14,40,4)],kernels
