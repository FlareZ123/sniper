"""Exact certificate: Ind(K3^5) retracts onto S^14 wedge 3 S^15."""
from itertools import product,combinations
from sympy import Matrix,ZZ
from sympy.matrices.normalforms import smith_normal_form
S='01112 00100 10211 02021 20002 22112 01012 00120 21121 21220 01101 00211 00022 00110 11010 20211 10122 01212 20011 20111'.split()
T='00212 00112 00021 00122 01010 01111 20012 20112 21111 01222 10120 11012 20021 21122 21222 01022 01122 11122 11002'.split()
W=[''.join(x) for x in product('012',repeat=5)]
def edge(x,y):return all(a!=b for a,b in zip(x,y))
assert len(set(S+T))==len(S)+len(T)==39
assert all(not edge(x,y) for A in (S,T) for x,y in combinations(A,2))
N={x:frozenset(i for i,s in enumerate(S) if edge(x,s)) for x in W}
assert all(N[x] for x in W if x not in S)
P=[N[t] for t in T]
assert len(set(P))==len(P)
assert all(not any(q<p for q in P) for p in P)
assert all(any(p<=N[x] for p in P) for x in W if x not in S)
assert set(P)=={N[x] for x in W if N[x] and not any(N[y] and N[y]<N[x] for y in W)}
f={x:x if x in S else next(t for t in T if N[t]<=N[x]) for x in W}
assert all(f[x]==x for x in S+T)
assert all(not edge(f[x],f[y]) or edge(x,y) for x,y in combinations(W,2))
R=sorted(set(range(len(S)))-{next(iter(p)) for p in P if len(p)==1})
E=[p for p in P if len(p)>1]
faces=[[] for _ in range(len(R)+1)]
for k in range(len(R)+1):
 for F in combinations(R,k):
  if not any(p<=set(F) for p in E):faces[k].append(F)
counts=list(map(len,faces));assert counts==[1,11,49,110,125,63,11,0,0,0,0,0]
ranks=[0]*(len(faces)+1)
for k in range(1,len(faces)):
 if not faces[k]:continue
 rows={F:i for i,F in enumerate(faces[k-1])}
 B=Matrix.zeros(len(rows),len(faces[k]))
 for j,F in enumerate(faces[k]):
  for i in range(k):B[rows[F[:i]+F[i+1:]],j]=(-1)**i
 D=smith_normal_form(B,domain=ZZ)
 ds=[abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
 assert all(x==1 for x in ds)
 ranks[k]=len(ds)
 print('boundary',k,'shape',B.shape,'rank',len(ds),'all nonzero Smith entries 1')
assert ranks[1:7]==[1,10,39,71,51,11]
betti={k-1:counts[k]-ranks[k]-ranks[k+1] for k in range(len(counts)) if counts[k]-ranks[k]-ranks[k+1]}
assert betti=={3:3,4:1}
print('L integral reduced homology',betti,'free; target X has H14=Z, H15=Z^3')
print('243 words; 29403 retraction pairs PASS')
