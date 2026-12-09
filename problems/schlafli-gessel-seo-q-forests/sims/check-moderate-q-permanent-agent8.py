import sympy as sp
from fractions import Fraction as F
import math,itertools,functools
p,R=sp.symbols('p R'); L=12+15*R
A={n:sp.Poly(sp.prod(L+p**(5-n)*(1+(R-p)*p**j) for j in range(n-1)),p,R) for n in range(2,6)}
C={n:sp.Poly(sp.prod(1+(R-p)*p**j+L*p**(n-5) for j in range(n-1)),p,R) for n in (6,7)}
one=sp.Poly(1,p,R); pp=sp.Poly(p,p,R)
B=[[one,A[2],A[3],pp**6*A[4]], [A[2],A[3],A[4],pp**6*A[5]], [A[3],A[4],A[5],pp*C[6]],[pp**6*A[4],pp**6*A[5],pp*C[6],C[7]]]
D=sp.Poly(0,p,R)
for perm in itertools.permutations(range(4)):
 sign=(-1)**sum(perm[i]>perm[j] for i in range(4) for j in range(i+1,4));D+=sign*math.prod(B[i][perm[i]] for i in range(4))
print('degrees',D.degree(p),D.degree(R),'terms',len(D.terms()),flush=True)
# Remove common positive p powers to improve Bernstein coefficient conditioning.
k=min(i for (i,j),c in D.terms());print('factor',k,flush=True)
D=sp.Poly.from_dict({(i-k,j):c for (i,j),c in D.terms()},(p,R)); dp,dr=D.degree(p),D.degree(R)
# exact tensor Bernstein of polynomial on [1/4,1/2]x[0,1]
# x=(p-1/4)*4; shift and scale p, then power->Bernstein
terms=D.as_dict();A=[[F(0) for j in range(dr+1)] for i in range(dp+1)]
for (i,j),c in terms.items():
 for k in range(i+1):A[k][j]+=F(int(c)*math.comb(i,k),4**i)
T=[[sum(A[k][j]*F(math.comb(i,k),math.comb(dp,k)) for k in range(i+1)) for j in range(dr+1)]for i in range(dp+1)]
B=[[sum(T[i][k]*F(math.comb(j,k),math.comb(dr,k)) for k in range(j+1))for j in range(dr+1)]for i in range(dp+1)]
print('initial coefficient sign',min(map(min,B)),max(map(max,B)),flush=True)
# Exact dyadic de Casteljau subdivisions; strict coefficient signs certify full boxes.
def split_curve(v):
 a=[v[0]];b=[v[-1]]
 while len(v)>1:
  v=[(v[i]+v[i+1])/2 for i in range(len(v)-1)];a.append(v[0]);b.append(v[-1])
 return a,b[::-1]
def split(B,axis):
 if axis==0:
  l,r=zip(*(split_curve(list(col)) for col in zip(*B)));return list(map(list,zip(*l))),list(map(list,zip(*r)))
 l,r=zip(*(split_curve(row) for row in B));return list(l),list(r)
stack=[(B,0)];n=0;depth=0
while stack:
 B,k=stack.pop();depth=max(depth,k)
 if max(map(max,B))<0:n+=1;continue
 assert min(map(min,B))<0,('positive box',k)
 assert k<30,('depth',k)
 l,r=split(B,k%2);stack.extend([(l,k+1),(r,k+1)])
print('PASS permanent Bernstein',n,'depth',depth,flush=True)
