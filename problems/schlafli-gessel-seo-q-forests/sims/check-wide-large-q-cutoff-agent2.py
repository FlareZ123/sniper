import sympy as s
from fractions import Fraction as F
from math import comb
from itertools import permutations
p,R=s.symbols('p R')
L=64
A=[s.Poly(0,p,R),s.Poly(1,p,R)]
for n in range(2,8):
 a=s.Poly(1,p,R)
 for j in range(1,n):
  factor=1+(R-p)*p**(j-1)
  factor=L+p**(5-n)*factor if n<=5 else factor+L*p**(n-5)
  a*=s.Poly(factor,p,R)
 A.append(a)
P=s.Poly(p,p,R); P6=P**6
m=[[A[1],A[2],A[3],P6*A[4]],[A[2],A[3],A[4],P6*A[5]],[A[3],A[4],A[5],P*A[6]],[P6*A[4],P6*A[5],P*A[6],A[7]]]
d=s.Poly(0,p,R)
for perm in permutations(range(4)):
 t=s.Poly((-1)**sum(perm[i]>perm[j] for i in range(4) for j in range(i+1,4)),p,R)
 for i in range(4):t*=m[i][perm[i]]
 d+=t
assert all(i>=2 for (i,j),v in d.terms())
d=s.Poly.from_dict({(i-2,j):v for (i,j),v in d.terms()},(p,R))
print('degree',d.degree(p),d.degree(R),'terms',len(d.terms()),flush=True)
a,b=d.degree(p),d.degree(R)
# Convert power basis to Bernstein after affine coordinate change using exact rational arithmetic.
terms=[(i,j,F(int(v))) for (i,j),v in d.terms()]
def bern(lo,hi,rl,rh):
 cp=[[F(0) for _ in range(b+1)] for _ in range(a+1)]
 U=[[F(comb(i,k))*lo**(i-k)*(hi-lo)**k for k in range(i+1)] for i in range(a+1)]
 V=[[F(comb(j,k))*rl**(j-k)*(rh-rl)**k for k in range(j+1)] for j in range(b+1)]
 for i,j,c in terms:
  for k in range(i+1):
   t=c*U[i][k]
   if t:
    for h in range(j+1):cp[k][h]+=t*V[j][h]
 # two-stage triangular conversion
 temp=[[sum(cp[k][j]*F(comb(i,k),comb(a,k)) for k in range(i+1)) for j in range(b+1)] for i in range(a+1)]
 return [[sum(temp[i][k]*F(comb(j,k),comb(b,k)) for k in range(j+1)) for j in range(b+1)] for i in range(a+1)]
B=bern(F(0),F(1,4),F(1),F(2))
# subdivision via exact de Casteljau

def split(B,axis):
 if axis==1:
  x,y=split(list(map(list,zip(*B))),0)
  return list(map(list,zip(*x))),list(map(list,zip(*y)))
 l=[[F(0)]*len(B[0]) for _ in B]; r=[[F(0)]*len(B[0]) for _ in B]
 for j in range(len(B[0])):
  v=[row[j] for row in B];l[0][j]=v[0];r[-1][j]=v[-1]
  for k in range(1,len(B)):
   v=[(u+w)/2 for u,w in zip(v,v[1:])];l[k][j]=v[0];r[-k-1][j]=v[-1]
 return l,r
stack=[(B,0)];nleaf=0;worst=None;depth=0
while stack:
 B,k=stack.pop();m=max(max(row) for row in B)
 if m<0:
  nleaf+=1;worst=m if worst is None else max(worst,m);depth=max(depth,k);continue
 assert k<20,(k,m)
 x,y=split(B,k%2);stack.extend([(x,k+1),(y,k+1)])
print('PASS',nleaf,depth,'max',worst,flush=True)
