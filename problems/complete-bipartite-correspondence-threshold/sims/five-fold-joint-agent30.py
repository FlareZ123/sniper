#!/usr/bin/env python3
"""Exact elementary two-point obstruction: T(3)>=184. Python standard library.
No representation theory, optimization library, or floating point arithmetic.
"""
from itertools import permutations, combinations
from fractions import Fraction
P=list(permutations(range(5)));ix={p:i for i,p in enumerate(P)};N=len(P)
M=[[ix[tuple(p[q[j]] for j in range(5))] for q in P] for p in P];I=[r.index(0) for r in M]
B=set()
for A in combinations(range(5),3):
    C=sorted(set(range(5))-set(A));p=list(range(5));p[C[0]],p[C[1]]=C[1],C[0];tau=ix[tuple(p)]
    for eps in (1,2):
        u=list(range(5))
        for j in range(3):u[A[j]]=A[(j+eps)%3]
        a=ix[tuple(u)];b=I[a];B.update((x,y) for x in (a,M[a][tau]) for y in (b,M[b][tau]))
assert len(B)==80
# Direct all-permutation classification of bad pairs, independent of Hall proof.
for a in range(N):
    for b in range(N):
        allowed=[set(range(5))-{i,P[a][i],P[b][i]} for i in range(5)]
        assert ((a,b) in B)==(not any(all(p[i] in allowed[i] for i in range(5)) for p in P))
# Symmetries of relative differences: conjugation, swap, inversion, anchor.
def alpha(a,b):return I[a],M[I[a]][b]
assert {alpha(a,b) for a,b in B}==B
assert {(b,a) for a,b in B}==B
assert {(I[a],I[b]) for a,b in B}==B
for h in range(N):assert {(M[M[h][a]][I[h]],M[M[h][b]][I[h]]) for a,b in B}==B
O=[];oi={}
for a in range(N):
    for b in range(N):
        if (a,b) in oi:continue
        small={(a,b)};todo=[(a,b)]
        while todo:
            x,y=todo.pop()
            for z in [(y,x),(I[x],I[y]),alpha(x,y)]:
                if z not in small:small.add(z);todo.append(z)
        orbit=sorted({(M[M[h][x]][I[h]],M[M[h][y]][I[h]]) for x,y in small for h in range(N)})
        assert not any(z in oi for z in orbit)
        for z in orbit:oi[z]=len(O)
        O.append(orbit)
assert len(O)==43 and O[0]==[(0,0)] and len(oi)==14400
s=list(map(len,O));K=len(O)
# T[j,i] counts b,c in B^2 with b^-1*d*c in orbit i, for d in orbit j.
# Full exhaustive orbit-consistency check, not an assumption of symmetry.
T=[]
for j,o in enumerate(O):
    row=None
    for a,b in o:
        v=[0]*K
        for x,y in B:
            u=M[I[x]][a];w=M[I[y]][b]
            for r,t in B:v[oi[M[u][r],M[w][t]]]+=1
        if row is None:row=v
        else:assert row==v
    assert sum(row)==6400;T.append(row)
assert all(s[j]*T[j][i]==s[i]*T[i][j] for i in range(K) for j in range(K))
# Nonnegative integer dual weights, indexed by lexicographically least orbit element.
weights={
(0,1):1774,(0,3):6177,(0,7):3287,(0,27):507,(0,33):6429,
(1,2):2760,(1,6):1204,(1,8):12044,(1,16):6519,(1,26):7872,
(1,30):2894,(1,32):7952,(1,40):11276,(3,7):3805,(3,8):3034,
(3,10):56,(3,28):991,(3,30):6583,(3,60):1767,(3,61):320,
(3,64):1327,(3,65):1037,(7,26):714,(7,27):1703,(7,41):2129,
(9,28):2665,(9,40):1789,(27,64):1030,(33,52):353}
w=[weights.get(o[0],0) for o in O];assert all(x>=0 for x in w) and sum(w)==99998
W=[sum(w[j]*T[j][i] for j in range(K)) for i in range(K)]
lam=max(Fraction(W[i],s[i]) for i in range(1,K));assert lam==Fraction(222459,5) and W[0]==32315
t=183;lower=(160*t-14400)*sum(w);upper=t*W[0]+(t*t-t)*lam
assert upper==Fraction(7438787679,5) and lower==1487970240 and upper<lower
print('orbits',K,'weights',len(weights),'weighted lower',lower,'upper',upper,'gap',lower-upper)
print('PASS: exact nonnegative excess autocorrelation excludes 183 leaves, T(3)>=184')
