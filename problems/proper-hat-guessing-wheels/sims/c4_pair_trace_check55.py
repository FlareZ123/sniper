#!/usr/bin/env python3
"""Check the cost-30 paired membership catalogue and its trace projection.
Pass the deterministic text emitted by c4_pair_matrices55.cpp."""
from collections import defaultdict
from itertools import product
from pathlib import Path
import sys
S=defaultdict(set);T=defaultdict(set);M=defaultdict(set)
for line in Path(sys.argv[1]).read_text().splitlines():
 if not line.startswith("MAT "):continue
 t,u,w=map(int,line.split()[1:]);m=u.bit_count()
 assert 0<=t<=2 and 0<=u<1<<49 and 0<=w<1<<49
 assert 14<=m<=16 and m+w.bit_count()==30
 assert (u,w) not in M[t];M[t].add((u,w))
 sizes=[3+t,2-t,2-t,t];z=0;i=0;U=W=I=O=0
 for c,n in enumerate(sizes):
  for _ in range(n):
   x=u>>(8*i)&1;y=w>>(8*i)&1;z+=1<<(3*(4*c+2*x+y));U+=x;W+=y;O+=x*y;I+=(c!=0)*(x|y);i+=1
 assert U>=2 and W>=2 and U+W==3+t+O+I
 S[t].add((z,m));T[t].add((m,30-m,U,W,t,O,I))
assert [len(M[t]) for t in range(3)]==[28,568,750]
assert [len(S[t]) for t in range(3)]==[17,44,16]
assert [len(T[t]) for t in range(3)]==[9,23,16]
# Literal repeated-view-only consistency witness. This is NOT a full strategy.
A=[[192,136,34,33,6,12,48,17],[48,136,3,68,36,192,18,72],
   [34,48,129,65,12,72,18,12],[66,160,72,5,9,80,132,48]]
for i,b in product(range(4),range(8)):
 assert A[i][b].bit_count()==2 and not(A[i][b]>>b&1)
for i,a in product(range(4),range(8)):
 assert any(A[i][b]>>a&1 for b in range(8))
for a,b in product(range(8),repeat=2):
 if a!=b:assert (A[0][b]>>a|A[2][b]>>a|A[1][a]>>b|A[3][a]>>b)&1
for a in range(8):
 i,j,l,r=(0,2,1,3) if a<4 else (1,3,0,2)
 t=(A[l][a]&A[r][a]).bit_count();z=0
 for b in range(8):
  if b==a:continue
  c=2*(A[l][a]>>b&1)+(A[r][a]>>b&1)
  x=A[i][b]>>a&1;y=A[j][b]>>a&1
  z+=1<<(3*(4*c+2*x+y))
 assert any(s==z for s,m in S[t])
print("exact catalogue counts and literal repeated-view consistency witness verified")
