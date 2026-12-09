#!/usr/bin/env python3
"""Direct certificate of the formerly missing (5,4,3,10) word."""
from itertools import product
p=5; I=(1,0,0,1)
def mm(a,b):
 return tuple(sum(a[2*i+k]*b[2*k+j] for k in range(2))%p for i in range(2) for j in range(2))
def mv(a,v):return tuple(sum(a[2*i+k]*v[k] for k in range(2))%p for i in range(2))
def mi(a):return a[3],-a[1]%p,-a[2]%p,a[0]
Q={I};todo=[I]
while todo:
 h=todo.pop()
 for g in [(0,1,4,0),(0,2,2,0)]:
  k=mm(h,g)
  if k not in Q:Q.add(k);todo.append(k)
assert len(Q)==8
SL={a for a in product(range(p),repeat=4) if (a[0]*a[3]-a[1]*a[2])%p==1}
H=sorted([h for h in SL if {mm(mm(h,q),mi(h)) for q in Q}==Q],key=lambda h:(h!=I,h))
assert len(H)==24
A=[((0,t),I) for t in range(5)]
B=[((0,0),H[0]),((0,0),H[1]),((3,0),H[2]),((3,0),H[9])]
C=[((0,0),H[0]),((4,4),H[5]),((4,2),H[7])]
ks=[1,2,3,4,9,12,13,14,15,16]
w=[(0,0),(3,0),(1,2),(4,2),(4,0),(4,2),(2,2),(0,2),(2,0),(0,0)]
D=[(mv(mi(H[k]),v),mi(H[k])) for k,v in zip(ks,w)]
def mul(x,y):
 v,h=x;w,k=y;u=mv(h,w)
 return tuple((v[i]+u[i])%p for i in range(2)),mm(h,k)
G={((x,y),h) for x,y in product(range(p),repeat=2) for h in H}
S={((0,0),I)}
for F in (A,B,C,D):
 assert len(F)==len(set(F)) and all(g in G for g in F)
 T={mul(s,f) for s in S for f in F};assert len(T)==len(S)*len(F)
 S=T;print('prefix',len(S))
assert S==G
print('PASS: all 600 distinct products, exactly G')
for name,F in [('B',B),('C',C),('D',D)]:print(name,[(v,H.index(h)) for v,h in F]); print('matrices',F)
# An independent compression of the certificate: BC's first translation coordinates
# and each right factor k^(-1), w give one of the five residues for every h.
P={}
for b,c in product(B,C):
 v,h=mul(b,c);assert h not in P;P[h]=v[0]
for j,h in enumerate(H):
 vals=[(P[mm(h,H[k])]+mv(h,v)[0])%p for k,v in zip(ks,w) if mm(h,H[k]) in P]
 assert sorted(vals)==list(range(5))
 print(j,''.join(map(str,vals)))
# Refine the same witness: B=B1 B2, D=D1 D2, without changing ABCD.
B1=[((0,0),I),((3,0),H[9])]
B2=[((0,0),I),((0,0),H[1])]
D1=[((0,1),H[9]),((0,0),H[7]),((4,2),H[2]),((2,1),H[8]),((0,0),H[4])]
D2=[((0,0),I),((1,3),H[19])]
assert {mul(b,c) for b,c in product(B1,B2)}==set(B)
assert {mul(b,c) for b,c in product(D1,D2)}==set(D)
S={((0,0),I)}
for F in (A,B1,B2,C,D1,D2):
 T={mul(s,f) for s in S for f in F};assert len(T)==len(S)*len(F)
 S=T
assert S==G
print('PASS: refined prime word',tuple(map(len,(A,B1,B2,C,D1,D2))))
