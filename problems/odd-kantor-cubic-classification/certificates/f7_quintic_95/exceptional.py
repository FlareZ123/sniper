"""Lower affine coefficient constraints for the Dickson-like ternary leading orbit."""
from lower import *
from itertools import product

def affine_solution(A,b):
 A=np.asarray(A,dtype=np.int64)%7;b=np.asarray(b,dtype=np.int64)%7
 X=np.hstack((A,b[:,None]));R,piv=rref(X)
 n=A.shape[1]
 if n in piv:return None
 particular=np.zeros(n,dtype=np.int64)
 for i,j in enumerate(piv):particular[j]=R[i,n]
 return particular,kernel(A)

T0=[tuple(map(int,l.split())) for l in open(base/'binary_orbit_reps.txt')];T=top(T0[3]);V=M[5]@T%7
for d in range(57):
 _,E,D,C,B,H=V[d].T;h=int(H[0]);assert all(H==h)
 if h:
  v=INV[h];bb=B*v%7;cc=C*v%7;dd=D*v%7
  a=(cc+bb**2)%7;b=(dd+5*bb*cc+bb**3)%7
  assert any(a) and not any(b)
 else:assert not any(B) and not any(C) and not any(D) and not any(E)
assert sum(V[:,0,5]==0)==1
C4=p4constraints(T);K4=kernel(C4);Trans=translations(T)
assert len(K4)==3 and len(rref(Trans)[1])==2 and not np.any(C4@Trans.T%7)
q=next(b for b in K4 if len(rref(np.vstack([Trans,b]))[1])==3)
print('exceptional representative P4',q.tolist())

def solve_p3(W):
 rows=[];rhs=[]
 for d in range(57):
  _,E,D,C,B,H=V[d].T;h=int(H[0]);_,E3,D2,C1,B0=W[d].T;_,e,dd,c=M[3][d].transpose(1,0,2)
  rows.extend(h*e+B[:,None]*dd-6*C[:,None]*c);rhs.extend(3*C1*C1-B0*D2)
  if h:
   v=INV[h];rows.extend(dd*v+5*(B*v*v)[:,None]*c);rhs.extend(-5*B0*C1*v*v-3*B*B0*B0*v**3)
  else:
   assert not any(B) and not any(B0) and not any(C1) and not any(D2)
   rows.extend(c);rhs.extend([0]*8);rows.extend(dd);rhs.extend([0]*8)
 return affine_solution(rows,rhs)

def solve_p2(W,U):
 rows=[];rhs=[]
 for d in range(57):
  _,E,D,C,B,H=V[d].T;h=int(H[0]);_,E3,D2,C1,B0=W[d].T;_,E2,D1,C0=U[d].T;_,e,dd=M[2][d].transpose(1,0,2)
  rows.extend(h*e+B[:,None]*dd);rhs.extend(6*C1*C0-B0*D1)
  if h:
   v=INV[h];rows.extend(v*dd);rhs.extend(-5*B0*C0*v*v-B0**3*v**3)
  else:rows.extend(dd);rhs.extend([0]*8)
 return affine_solution(rows,rhs)

# P1 symmetric quadratic coefficients: x²,y²,z²,xy,xz,yz.
Q=np.array([[x*x,y*y,z*z,x*y,x*z,y*z] for x,y,z in D3],dtype=np.int64)%7

for lam in range(7):
 P4=lam*q%7;W=M[4]@P4%7;sol3=solve_p3(W)
 if lam:
  assert sol3 is None;print('lam',lam,'P3 inconsistent');continue
 assert sol3 is not None
 p3,K3=sol3;print('lam',lam,'P3 dim',len(K3),end=' ');ct=Counter()
 for a in product(range(7),repeat=len(K3)):
  P3=(p3+np.array(a,dtype=np.int64)@K3)%7;U=M[3]@P3%7;sol2=solve_p2(W,U)
  if sol2 is None:ct['P2 inconsistent']+=1;continue
  p2,K2=sol2;assert len(K2)==0;P2=p2;S=M[2]@P2%7
  H=V[:,0,5];B0=W[:,0,4];C0=U[:,0,3];D0=S[:,0,2]
  sol1=affine_solution(H[:,None]*Q,3*C0*C0-B0*D0)
  if sol1 is None:ct['P1 inconsistent']+=1;continue
  p1,K1=sol1
  for a1 in product(range(7),repeat=len(K1)):
   P1=(p1+np.array(a1,dtype=np.int64)@K1)%7;E0=Q@P1%7
   if not all(E0[H==0]):ct['zero radical slope']+=1;continue
   ct['remaining']+=1;print('\nremaining',lam,a,a1,'P3',P3,'P2',P2,'P1',P1)
 assert ct==Counter({'zero radical slope':7})
 print(ct)
