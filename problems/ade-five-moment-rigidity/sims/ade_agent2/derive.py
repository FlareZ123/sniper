from fractions import Fraction
from math import factorial, comb, gcd, lcm
from functools import reduce
from itertools import combinations, product
import sympy as sp
K=6

def fall(n,k):
 return 0 if n<k else factorial(n)//factorial(n-k)

def frame_A(r):return [fall(r+1,2*k)//factorial(k) for k in range(K+1)]
def frame_D(r):
 return [sum(fall(r,2*j)//(2**j*factorial(j))*4**j*comb(j,k-j) for j in range((k+1)//2,k+1) if 0<=k-j<=j) for k in range(K+1)]
def roots_E8():
 R=[]
 for i,j in combinations(range(8),2):
  for a,b in product((-2,2),repeat=2):
   x=[0]*8;x[i]=a;x[j]=b;R.append(tuple(x))
 R.extend(x for x in product((-1,1),repeat=8) if x.count(-1)%2==0)
 assert len(R)==240 and len(set(R))==240
 return R

def dot(x,y):return sum(a*b for a,b in zip(x,y))

def frame_E(r):
 # E7: perpendicular to root u; E6: perpendicular to adjacent roots u,v (A2).
 R=roots_E8();u=(0,0,0,0,0,0,2,2);v=(0,0,0,0,0,2,-2,0)
 if r<=7:R=[x for x in R if dot(x,u)==0]
 if r<=6:R=[x for x in R if dot(x,v)==0]
 assert len(R)=={6:72,7:126,8:240}[r]
 assert sp.Matrix(R).rank()==r
 # root lines, sign choice canonical. a_k=2^k times unordered k-cliques of orthogonal lines.
 R=[x for x in R if next(y for y in x if y)!=-abs(next(y for y in x if y))]
 masks=[]
 for i,x in enumerate(R):masks.append(sum(1<<j for j,y in enumerate(R) if j>i and dot(x,y)==0))
 counts=[0]*(K+1)
 def visit(mask,k):
  counts[k]+=1
  if k==K:return
  if k==K-1:
   counts[k+1]+=mask.bit_count();return
  while mask:
   b=mask&-mask;mask-=b;i=b.bit_length()-1
   visit(mask&masks[i],k+1)
 visit((1<<len(R))-1,0)
 return [c*2**k for k,c in enumerate(counts)]

def col(r,F):
 assert F[0]==1
 b=[0]*(K+1)
 for k in range(1,K+1):b[k]=k*F[k]-sum(b[j]*F[k-j] for j in range(1,k))
 return [r]+b[1:]

E={r:frame_E(r) for r in (6,7,8)}
print('exceptional frames',E)

def cols(N):
 return [(r,s,col(r,frame_A(r) if s=='A' else frame_D(r) if s=='D' else E[r])) for r in range(1,N+1) for s in 'ADE' if s=='A' or s=='D' and r>=4 or s=='E' and r in E]

if __name__=='__main__':
 types=cols(85);P=sp.Matrix.hstack(*(sp.Matrix(v[:6]) for r,s,v in types if s=='A' and r<=5));print('P',P)
 inv=P[:5,:].inv()
 def introw(v):
  k=lcm(*(int(t.q) for t in v));z=[int(t*k) for t in v];return z,k
 rows=[introw(list(inv[i,:])) for i in range(5)]
 q,k=introw(list(P.T.nullspace()[0]));g=reduce(gcd,q);q=[v//g for v in q]
 print('q',q)
 print('C',rows)
 for i,(row,den) in enumerate(rows):
  mx=max(abs(sum(a*b for a,b in zip(row,v)))*85//r for r,s,v in types)
  print('coord',i,'scale',den,'max',mx)
 print('q max',max(abs(sum(a*b for a,b in zip(q,v)))*85//r for r,s,v in types))
