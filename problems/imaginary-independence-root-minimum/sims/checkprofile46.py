"""Deterministic supplementary regression for actual graphs in all Hall types."""
from random import Random
from collections import defaultdict
from math import comb
from pathlib import Path
R=Random(464646);Q=9;K=13
B={}
for line in Path('hallprofile46.tsv').read_text().splitlines():
 M,T,side,s,j,L,U=map(int,line.split());B[M,T,side,s,j]=L,U

def profile(rows,b):
 a=len(rows);h=[[0]*(b+1) for _ in range(a+1)];unions=[0]*(1<<a)
 for S in range(1,1<<a):
  p=(S&-S).bit_length()-1;unions[S]=unions[S&(S-1)]|rows[p];h[S.bit_count()][b-unions[S].bit_count()]+=1
 return h

def test(rows):
 M=sum(x.bit_count() for x in rows);assert 47<=M<=84
 cols=[sum(1<<p for p,x in enumerate(rows) if x>>j&1) for j in range(K)]
 X=profile(rows,K);Y=profile(cols,Q);T=1+sum(X[s][K-s] for s in range(1,Q+1));assert T>=1
 for side,H,a,b in [(0,X,Q,K),(1,Y,K,Q)]:
  for s in range(1,a+1):
   assert sum(H[s])==comb(a,s)
   for j in range(1,min(b,K-s)+1):
    z=sum(H[s][j:]);L,U=B[M,T,side,s,j];assert L<=z<=U,(M,T,side,s,j,z,L,U)
 return M,T

# Construct actual graphs by generating a random weighted Hall type, minimal
# defining arcs and optional defects. This deliberately samples large T, unlike
# random dense defect graphs, which almost always have T=1.
seen=set();count=0
for _ in range(4000):
 m=R.randrange(0,10);f=9-m;k=R.randrange(1,m+1) if m else 0
 cuts=[0]+sorted(R.sample(range(1,m),k-1))+[m] if m else [0];w=[list(range(cuts[i],cuts[i+1])) for i in range(k)]
 pred=[0]*k
 for i in range(k):
  D=0
  for j in range(i):
   if R.random()<0.5:D|=(1<<j)|pred[j]
  pred[i]=D
 minrows=[1<<p for p in range(9)];maxrows=minrows[:]
 for i in range(k):
  for j,p in enumerate(w[i]):
   if len(w[i])>1:minrows[p]|=1<<w[i][(j+1)%len(w[i])]
   maxrows[p]=sum(1<<v for l in range(k) if l==i or pred[l]>>i&1 for v in w[l])
  for j in range(i+1,k):
   if pred[j]>>i&1 and not any(pred[j]>>l&1 and pred[l]>>i&1 for l in range(i+1,j)):
    p=R.choice(w[i]);v=R.choice(w[j]);minrows[p]|=1<<v
 for p in range(m,9):minrows[p]|=1<<R.randrange(9,13);maxrows[p]=(1<<13)-1
 lo=max(47,sum(x.bit_count() for x in minrows));hi=min(84,sum(x.bit_count() for x in maxrows))
 if lo>hi:continue
 M=R.randrange(lo,hi+1);opt=[(p,j) for p in range(9) for j in range(13) if ((maxrows[p]&~minrows[p])>>j)&1]
 for p,j in R.sample(opt,M-sum(x.bit_count() for x in minrows)):minrows[p]|=1<<j
 seen.add(test(minrows));count+=1
print('PASS',count,'graphs',len(seen),'(M,T) pairs',flush=True)
