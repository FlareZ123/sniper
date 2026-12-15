"""Exact rank-one transfer certificates for all odd primes.
The proof constructs them for every p>=5. Finite tests are regressions only.
No external dependencies. Matrices use columns as images of basis vectors.
"""
from itertools import product
from math import comb
from unstabilized_fano146 import dot,outer,matvec,mm,transpose,scale

P3_TERMS = (
 (1,(2,1,0,2,2,1,1,1,0)),(-1,(2,1,0,0,1,2,1,1,0)),
 (-1,(2,1,2,1,1,2,1,0,1)),(1,(1,2,2,0,2,2,2,2,1)),
 (-1,(2,1,1,2,2,0,1,1,2)),(1,(1,2,1,2,2,0,2,0,2)),
)
P3_U=(1,0,-1,0,0,0,0,0,0,0,0,0,0)
P3_V=(0,0,-1,1,0,0,0,0,-1,1,0,1,-1)

def normalize(x,p):
 c=pow(next(a for a in x if a),-1,p)
 return tuple(c*a%p for a in x)

def points(p):
 return [x for x in product(range(p),repeat=3) if any(x) and next(a for a in x if a)==1]

def incidence(pts,p):
 return tuple(tuple(int(dot(x,y)%p==0) for x in pts) for y in pts)

def eval_p3(pts):
 idx={x:i for i,x in enumerate(pts)};n=len(pts)
 M=[[0]*n for _ in pts]
 for c,g in P3_TERMS:
  A=[g[i:i+3] for i in range(0,9,3)]
  image=[idx[normalize(tuple(t%3 for t in matvec(A,x)),3)] for x in pts]
  assert sorted(image)==list(range(n))
  for i,j in enumerate(image):M[j][i]+=c
 return tuple(map(tuple,M))

def p3():
 pts=points(3);C=incidence(pts,3);u,v=P3_U,P3_V
 E0=eval_p3(pts);assert E0==outer(u,v)
 assert dot(u,v)==1 and sum(u)==sum(v)==0
 U=matvec(C,u);cv=matvec(C,v);assert all(x%3==0 for x in cv);V=tuple(x//3 for x in cv)
 assert dot(U,V)==1
 E1=transpose(E0);g=[normalize((x,2*y%3,z),3) for x,y,z in pts]
 Pu=tuple(u[g.index(x)] for x in pts);assert dot(u,Pu)==1
 G=tuple(tuple(int(x==y) for y in g) for x in pts)
 assert mm(mm(E1,G),E0)==outer(v,v)
 assert mm(C,E0)==mm(outer(U,V),C)
 assert mm(C,E1)==mm(outer(V,U),C)
 assert mm(C,outer(v,v))==mm(scale(3,outer(V,V)),C)
 print('PASS p=3: six-term projector, transpose, scaled link')

def affine_vectors(p):
 c=(p-1)//2
 u0=[int(x==p-2)-int(x==p-1) for x in range(p)]
 u1=[x-c for x in range(p)]
 K=dot(u1,u1)//p;assert p*K==dot(u1,u1)
 v0=[-x+p*K*(int(i==1)-int(i==0)) for i,x in enumerate(u1)]
 v1=[-x+2*y for x,y in zip(u0,v0)]
 d=(p-1)//2
 us=[comb(x,d) for x in range(p)];us[-1]-=comb(p,d+1)
 S=dot(us,us);a=pow(S,-1,p)
 vs=[a*x+(1-a*S)*(int(i==d)-int(i==0)) for i,x in enumerate(us)]
 assert all(sum(x)==0 for x in [u0,u1,v0,v1,us,vs])
 assert [dot(v,u) for v in (v0,v1) for u in (u0,u1)]==[1,0,0,1]
 assert dot(us,vs)==1
 return u0,u1,v0,v1,us,vs

def chi(a,p):return 1 if pow(a,(p-1)//2,p)==1 else -1

def ring_coeff(u,v,p,d):
 # d=None is the degree-sum <p-1 map; d=(p-1)//2 is the quadratic projector.
 if d is None:r=[0]*(p-1)
 elif d==(p-1)//2:r=[chi(a,p) for a in range(1,p)]
 else:
  r=[pow(a,d,p) for a in range(1,p)]
  for ch in [-1,1]:
   ids=[a-1 for a in range(1,p) if chi(a,p)==ch]
   s=sum(r[i] for i in ids);assert s%p==0;r[ids[0]]-=s
  assert sum(r[a-1]*chi(a,p) for a in range(1,p))==0
 assert sum(r)==0
 coeff=[]
 for a in range(1,p):
  cs=[]
  for b in range(p):
   R=sum(u[(a*x+b)%p]*v[x] for x in range(p));assert (R-r[a-1])%p==0
   cs.append((R-r[a-1])//p)
  assert sum(cs)==-r[a-1];coeff.append(cs)
 assert tuple(tuple(sum(coeff[a-1][(y-a*x)%p] for a in range(1,p)) for x in range(p)) for y in range(p))==outer(u,v)
 return coeff

def act_projective(coeff,pts,p,coord,dual):
 n=len(pts);idx={x:i for i,x in enumerate(pts)};M=[[0]*n for _ in pts]
 for a in range(1,p):
  ai=pow(a,-1,p)
  for b,c in enumerate(coeff[a-1]):
   if not c:continue
   for j,pt in enumerate(pts):
    z=list(pt)
    if dual:z[coord]=ai*z[coord]%p;z[2]=(z[2]-b*z[coord])%p
    else:z[coord]=(a*z[coord]+b*z[2])%p
    M[idx[normalize(z,p)]][j]+=c
 return M

def sparse_mm(A,B):
 n=len(A);out=[[0]*n for _ in A]
 Br=[[(j,v) for j,v in enumerate(r) if v] for r in B]
 for i,row in enumerate(A):
  for k,x in enumerate(row):
   if x:
    for j,y in Br[k]:out[i][j]+=x*y
 return tuple(map(tuple,out))

def lift_affine(u,w,pts,p):
 out=[]
 for x,y,z in pts:
  if z:zi=pow(z,-1,p);out.append(u[x*zi%p]*w[y*zi%p])
  else:out.append(0)
 return tuple(out)

def check_prime(p):
 u0,u1,v0,v1,us,vs=affine_vectors(p)
 coeff=[ring_coeff(u0,v0,p,p-2),ring_coeff(u1,v1,p,1),ring_coeff(u1,v0,p,None)]
 star=ring_coeff(us,vs,p,(p-1)//2)
 pts=points(p);C=incidence(pts,p)
 a0,a1=lift_affine(u0,us,pts,p),lift_affine(u1,us,pts,p)
 b0,b1=lift_affine(v0,vs,pts,p),lift_affine(v1,vs,pts,p)
 ca0,ca1,cb0,cb1=(matvec(C,v) for v in (a0,a1,b0,b1))
 assert all(x%p==0 for x in ca1+cb0)
 A0,A1=ca0,tuple(x//p for x in ca1)
 B0,B1=tuple(x//p for x in cb0),cb1
 assert [dot(v,u) for v in (B0,B1) for u in (A0,A1)]==[1,0,0,1]
 for dual,targets in [(False,[outer(a0,b0),outer(a1,b1),outer(a1,b0)]),(True,[outer(A0,B0),outer(A1,B1),scale(p,outer(A1,B0))])]:
  S=act_projective(star,pts,p,1,dual)
  for c,T in zip(coeff,targets):
   M=act_projective(c,pts,p,0,dual)
   assert sparse_mm(M,S)==T,(p,dual)
 print('PASS p=%d: integral coefficients, every projective point/covector matrix entry, rank-one transfer'%p)

if __name__=='__main__':
 p3()
 for p in (5,7,11,13,17,19):check_prime(p)
