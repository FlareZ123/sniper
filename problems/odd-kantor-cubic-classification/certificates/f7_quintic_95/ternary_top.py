"""Exact ternary leading-tensor compatibility and normalized binary orbit cover."""
from itertools import product
from collections import defaultdict, Counter
from functools import lru_cache
from pathlib import Path
from math import comb
import numpy as np
P=7
base=Path(__file__).parent
T=[tuple(map(int,l.split())) for l in open(base/'binary_top7.txt')]
F=[tuple(map(int,l.split())) for l in open(base/'fan_top7.txt')]
D2=[(1,s) for s in range(P)]+[(0,1)]
IX={d:i for i,d in enumerate(D2)}
INV=[0,1,4,5,2,3,6]

def canon(v):
 return tuple(x*INV[next(x for x in v if x)]%P for x in v)

def hpattern(t):
 return tuple((x*sum(t[j]*x**(5-j)*y**j for j in range(6))+y*sum(t[6+j]*x**(5-j)*y**j for j in range(6)))%P for x,y in D2)
HS=defaultdict(list)
for t in T:HS[hpattern(t)].append(t)

def matinv(a,b,c,d):
 z=INV[(a*d-b*c)%P];return (d*z%P,-b*z%P,-c*z%P,a*z%P)

@lru_cache(None)
def transform_matrix(a,b,c,d):
 # for P -> A^T P(A v), A=[[a,b],[c,d]]. Return 12x12 integer matrix mod7.
 M=np.zeros((12,12),dtype=np.int64)
 for j in range(6):
  q=[0]*6
  for k in range(6-j):
   for l in range(j+1):
    q[k+l]+=comb(5-j,k)*a**(5-j-k)*b**k*comb(j,l)*c**(j-l)*d**l
  q=np.array(q)%P
  M[:6,j]=a*q;M[6:,j]=b*q;M[:6,6+j]=c*q;M[6:,6+j]=d*q
 return M%P

@lru_cache(None)
def choices(h):
 if not any(h):return ((0,)*12,)
 j=next(j for j,x in enumerate(h) if x);a,c=D2[j];b,d=(0,1) if a else (1,0)
 v=h[j];S=set()
 for k in range(P):
  B=(b+k*a)%P;D=(d+k*c)%P
  hn=tuple(h[IX[canon(((a*x+B*y)%P,(c*x+D*y)%P))]]*INV[v]%P for x,y in D2)
  for t in HS.get(hn,[]):
   q=tuple(map(int,(v*(transform_matrix(*matinv(a,B,c,D))@np.array(t)))%P))
   assert hpattern(q)==h
   S.add(q)
 return tuple(sorted(S))

# Interpolation of polynomial with degree <= k, at nodes 0,...,k.
I=[]
for k in range(7):
 M=np.zeros((k+1,k+1),dtype=np.int64)
 for j in range(k+1):
  pol=[1]
  for l in range(k+1):
   if j==l:continue
   new=[0]*(len(pol)+1)
   for m,v in enumerate(pol):new[m]-=v*l;new[m+1]+=v
   pol=[x*INV[(j-l)%P]%P for x in new]
  M[:,j]=pol
 I.append(M)

M3=[(5-j,j-k,k) for j in range(6) for k in range(j+1)]
idx3={e:i for i,e in enumerate(M3)}
M4=[(4-j,j-k,k) for j in range(5) for k in range(j+1)]
# restrict a ternary homogeneous polynomial of degree n to x=L*y+M*z.
def restmat(deg,L,M):
 mons=M3 if deg==5 else M4
 A=np.zeros((deg+1,len(mons)),dtype=np.int64)
 for j,(x,y,z) in enumerate(mons):
  for k in range(x+1):A[z+k,j]=comb(x,k)*L**(x-k)*M**k%P
 return A
R5={(L,M):restmat(5,L,M) for L,M in product(range(P),repeat=2)}
R4={(L,M):restmat(4,L,M) for L,M in product(range(P),repeat=2)}

def reconstruct(fan):
 # P0 first component and transverse contraction fixed; tangent residual (0,-z,y)R4 free.
 data=np.array([T[i] for i in fan],dtype=np.int64)
 A=np.zeros((3,len(M3)),dtype=np.int64)
 for j in range(6):
  f=I[j]@data[:j+1,j]%P
  g=I[j+1]@data[:j+2,6+j]%P
  for k,c in enumerate(f):A[0,idx3[5-j,j-k,k]]=c
  for k,c in enumerate(g[:-1]):A[1,idx3[5-j,j-k,k]]=c
  A[2,idx3[5-j,0,j]]=g[-1]
 return A

def plane_constraint(A,L,M):
 r=A@R5[L,M].T%P
 t=np.concatenate(((L*r[0]+r[1])%P,(M*r[0]+r[2])%P))
 h=hpattern(t)
 opts=[]
 for q in choices(h):
  diff=(np.array(q)-t)%P
  # basis a=(L,1,0),b=(M,0,1); tangent (0,-z,y)R -> (-zR,yR).
  assert diff[0]==0 and diff[11]==0 and np.array_equal((-diff[1:6])%P,diff[6:11])
  opts.append(tuple(map(int,diff[6:11])))
 return tuple(opts)

# reconstruct R4 from 5 plane restrictions x=Ls*y, with Ls distinct.
# For fixed k=z exponent, coefficients in L have degree <=4-k.
W={}
for L in range(7):
 for d in range(5):W[L,d]=np.array([L**i%P for i in range(d+1)])@I[d]%P

def solve_fan(A):
 constraints={}
 for L in range(P):
  opts=plane_constraint(A,L,0)
  if not opts:return []
  constraints[L,0]=opts
 sols=[]
 def visit(k,selected):
  if k==5:
   R=np.zeros(len(M4),dtype=np.int64)
   for j in range(5):
    q=I[4-j]@np.array([c[j] for c in selected[:5-j]])%P
    for x,c in enumerate(q):R[M4.index((x,4-j-x,j))]=c
   for L in range(5,7):
    if tuple(R4[L,0]@R%P) not in constraints[L,0]:return
   for L,M in product(range(P),range(1,P)):
    if (L,M) not in constraints:constraints[L,M]=plane_constraint(A,L,M)
    if tuple(R4[L,M]@R%P) not in constraints[L,M]:return
   sols.append(tuple(map(int,R)));return
  for o in constraints[k,0]:
   if any(o[j]!=(W[k,4-j]@np.array([c[j] for c in selected[:5-j]]))%P for j in range(5) if 4-j<k):continue
   visit(k+1,selected+[o])
 visit(0,[])
 return sols

def proj(n):
 for i in range(n):
  for v in product(range(P),repeat=n-i-1):yield (0,)*i+(1,)+v

D3=list(proj(3))

def check_radical(A,R):
 P5=A.copy()
 for (a,b,c),v in zip(M4,R):
  P5[1,idx3[a,b,c+1]]-=v;P5[2,idx3[a,b+1,c]]+=v
 P5%=7
 J=np.zeros((3,3,len(M4)),dtype=np.int64)
 ix={e:i for i,e in enumerate(M4)}
 for j,e in enumerate(M3):
  for k in range(3):
   if e[k]:
    z=list(e);z[k]-=1;J[:,k,ix[tuple(z)]]+=e[k]*P5[:,j]
 # w.P5=0 and derivative_w P5=0 as formal polynomials.
 W=[d for d in D3 if not np.any(np.array(d)@P5%7)
    and not np.any(np.einsum('ijk,j->ik',J,d)%7)]
 assert W, P5
 return len(W)

def binary_orbits():
 Tset=set(T);remaining=set(T);sizes=[];reps=[]
 for t in T:
  if t not in remaining:continue
  h=hpattern(t);S=set()
  for d,v in zip(D2,h):
   if not v:continue
   def B(u):
    x,y=d;w,z=u;r=0
    for i in range(6):
     if 5-i:r+=(x*t[i]+y*t[6+i])*(5-i)*x**(4-i)*y**i*w
     if i:r+=(x*t[i]+y*t[6+i])*i*x**(5-i)*y**(i-1)*z
    return r%7
   ws=[u for u in D2 if B(u)==0];assert len(ws)==1
   w=ws[0]
   for l in range(1,7):
    a=(d[0],l*w[0]%7,d[1],l*w[1]%7)
    q=tuple(map(int,INV[v]*(transform_matrix(*a)@np.array(t))%7));assert q in Tset
    S.add(q)
  assert S<=remaining;remaining-=S;sizes.append(len(S));reps.append(min(S))
 assert not remaining and sizes==[1,6,12,6,48,48,12,6,6]
 with open(base/'binary_orbit_reps.txt','w') as f:
  for t in reps:f.write(' '.join(map(str,t))+'\n')
 print('normalized binary orbit sizes',sizes)

if __name__=='__main__':
 hist=Counter();count=0
 for i,fan in enumerate(F):
  A=reconstruct(fan);sols=solve_fan(A);assert len(sols)==1
  for R in sols:hist[check_radical(A,R)]+=1;count+=1
 assert count==1153 and sum(hist.values())==1153
 print('ternary leading candidates',count,'common projective radical sizes',dict(hist))
 binary_orbits()
