#!/usr/bin/env python3
"""Exact unrestricted T(3)>=185 via center/excess cross-correlation.
Standard library only; numerical LP and representation theory are not used.
Permutation indices are lexicographic on range(5), composition p after q.
"""
from itertools import permutations, combinations
from fractions import Fraction
P=list(permutations(range(5)));ix={p:i for i,p in enumerate(P)};N=len(P)
M=[[ix[tuple(p[q[j]] for j in range(5))] for q in P] for p in P];I=[row.index(0) for row in M]
B=set()
for A in combinations(range(5),3):
 C=sorted(set(range(5))-set(A));tau=list(range(5));tau[C[0]],tau[C[1]]=C[1],C[0];tau=ix[tuple(tau)]
 for eps in (1,2):
  u=list(range(5))
  for j in range(3):u[A[j]]=A[(j+eps)%3]
  a=ix[tuple(u)];b=I[a];B.update((x,y) for x in (a,M[a][tau]) for y in (b,M[b][tau]))
assert len(B)==80 and {(b,a) for a,b in B}==B and {(I[a],I[b]) for a,b in B}==B
for h in range(N):assert {(M[M[h][a]][I[h]],M[M[h][b]][I[h]]) for a,b in B}==B
# Independent direct forbidden-pair classification, avoiding Hall-case assumptions.
for a in range(N):
 for b in range(N):
  allowed=[set(range(5))-{i,P[a][i],P[b][i]} for i in range(5)]
  assert ((a,b) in B)==(not any(all(p[i] in allowed[i] for i in range(5)) for p in P))
O=[];oi={}
for a in range(N):
 for b in range(N):
  if (a,b) in oi:continue
  orbit=sorted({(M[M[h][x]][I[h]],M[M[h][y]][I[h]]) for x,y in ((a,b),(b,a),(I[a],I[b]),(I[b],I[a])) for h in range(N)})
  assert all(q not in oi for q in orbit)
  for q in orbit:oi[q]=len(O)
  O.append(orbit)
K=len(O);s=list(map(len,O));assert K==93 and O[0]==[(0,0)] and sum(s)==14400
T=[];L=set()
for o in O:
 a,b=o[0];row=[0]*K
 for x,y in B:
  u=M[I[x]][a];v=M[I[y]][b]
  for z,w in B:row[oi[M[u][z],M[v][w]]]+=1
 assert sum(row)==6400;T.append(row)
 for a,b in ((a,b),(I[a],I[b])):
  row=[0]*K
  for x,y in B:row[oi[M[I[x]][a],M[I[y]][b]]]+=1
  assert sum(row)==80;L.add(tuple(row))
L=sorted(L);assert len(L)==96
assert all(s[j]*T[j][i]==s[i]*T[i][j] for i in range(K) for j in range(K))
# Rows indexed by lexicographically first orbit member (T) and lexicographically
# sorted distinct row vectors (L). Weights are nonnegative integers.
w={1:2646,2:8454,3:148,6:8993,7:866,8:2272,9:6375,12:19946,13:15180,16:2157,17:296,18:3354,19:2436,20:8733,21:11494,23:5022,24:4553,26:6645,27:2134,28:21104,29:29253,30:3239,32:4116,34:5417,37:12035,38:21166,40:8387,41:14164,42:12548,43:8624,44:18152,45:4514,53:2070,54:5454,55:8871,59:1153,61:13742,64:2817,65:11658,67:9722,69:6454,71:23167,72:4829,73:3312,74:7073,75:11542,79:1418,80:2086,81:3190,83:2339,86:5157,87:11310,88:10108,89:1446}
z={0:10304,3:95147,4:42395,6:87750,44:180959,67:173489,85:174293,87:186693}
assert len(w)==54 and len(z)==8 and min(w.values())>0 and min(z.values())>0
assert sum(w.values())==423341 and sum(z.values())==951030
W=[sum(v*T[j][i] for j,v in w.items())+sum(v*L[j][i] for j,v in z.items()) for i in range(K)]
lam=max(Fraction(W[i],s[i]) for i in range(1,K));assert W[0]==62189 and lam==Fraction(1939413,10)
t=184;lower=(160*t-14400)*sum(w.values())+t*sum(z.values());upper=t*W[0]+(t*t-t)*lam
assert lower==6542038160 and upper==Fraction(32709171148,5) and lower-upper==Fraction(1019652,5)
print('orbits',K,'cross rows',len(L),'weights',len(w)+len(z),'lower',lower,'upper',upper,'gap',lower-upper)
print('PASS: exact center-excess cross-correlation excludes 184 leaves, T(3)>=185')
