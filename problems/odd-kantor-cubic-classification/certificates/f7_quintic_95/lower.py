"""Linear lower-degree restrictions for F7 ternary graph maps."""
from ternary_top import *
from collections import Counter

def proj(n):
 for i in range(n):
  for v in product(range(P),repeat=n-i-1):yield (0,)*i+(1,)+v
D3=list(proj(3));D2A=np.array(D2,dtype=np.int64)
mons={k:[(k-j,j-l,l) for j in range(k+1) for l in range(j+1)] for k in range(1,6)}
idx={k:{m:i for i,m in enumerate(mm)} for k,mm in mons.items()}

def coeff_matrix(k):
 mats=[]
 for d in D3:
  i=next(i for i,v in enumerate(d) if v);comp=[j for j in range(3) if j!=i]
  U=np.zeros((8,3),dtype=np.int64);U[:,comp]=D2A;d=np.array(d,dtype=np.int64)
  V=(U[:,None,:]+np.arange(k+1)[None,:,None]*d[None,None,:])%7
  ev=np.stack([V[:,:,0]**a*V[:,:,1]**b*V[:,:,2]**c%7 for a,b,c in mons[k]],axis=2)
  co=np.einsum('ij,ujk->uik',I[k],ev)%7
  mats.append((co[:,:,None,:]*d[None,None,:,None]).reshape(8,k+1,-1)%7)
 return np.array(mats,dtype=np.int64)
M={k:coeff_matrix(k) for k in range(1,6)}

def rref(A,p=7):
 A=np.asarray(A,dtype=np.int64).copy()%p;piv=[];r=0
 for j in range(A.shape[1]):
  q=next((k for k in range(r,len(A)) if A[k,j]),None)
  if q is None:continue
  A[[r,q]]=A[[q,r]];A[r]=A[r]*INV[int(A[r,j])]%p
  factors=A[:,j].copy();factors[r]=0;A=(A-factors[:,None]*A[r])%p
  piv.append(j);r+=1
  if r==len(A):break
 return A,piv

def kernel(A):
 A,piv=rref(A);free=[j for j in range(A.shape[1]) if j not in piv];B=[]
 for j in free:
  b=np.zeros(A.shape[1],dtype=np.int64);b[j]=1
  for i,k in enumerate(piv):b[k]=-A[i,j]%7
  B.append(b)
 return np.array(B,dtype=np.int64).reshape(-1,A.shape[1])

def top(t):
 A=np.zeros((3,len(mons[5])),dtype=np.int64)
 for i in range(6):
  A[0,idx[5][5-i,i,0]]=t[i];A[1,idx[5][5-i,i,0]]=t[6+i]
 return A.reshape(-1)

def p4constraints(T):
 V=M[5]@T%7;rows=[]
 for d in range(57):
  _,E,D,C,B,H=V[d].T;h=int(H[0]);Q=M[4][d];_,e,dd,c,b=Q.transpose(1,0,2)
  # degree-3-in-base component of HE+BD=3C^2
  rows.extend(h*e+B[:,None]*dd+D[:,None]*b-6*C[:,None]*c)
  if h:
   v=INV[h];bb=B*v%7;cc=C*v%7;ddd=D*v%7
   a=(cc+bb**2)%7;q=(ddd+5*bb*cc+bb**3)%7
   b0=b*v%7;c1=c*v%7;d2=dd*v%7
   a1=(c1+2*bb[:,None]*b0)%7
   b2=(d2+5*(bb[:,None]*c1+cc[:,None]*b0)+3*(bb**2)[:,None]*b0)%7
   if not any(q):rows.extend(b2)
   elif any(a):
    rows.extend(a1[a==0]);rows.extend(2*a[:,None]*b2-3*q[:,None]*a1)
   else:
    rows.extend(a1);k=next(j for j,v in enumerate(q) if v)
    # b3 pure cube of linear form; b2 must proportional to its square
    ls=[]
    for l in D2A:
     v=D2A@l%7
     if any(np.array_equal(q,g*v**3%7) for g in (1,2,5,6)):ls.append(v)
    assert len(ls)==1
    l=ls[0];rows.extend(l[k]**2*b2-(l**2)[:,None]*b2[k])
  elif any(B):
   # quartic slope template at H=0,B1!=0
   L=next(D2A@np.array(l)%7 for l in product(range(7),repeat=2) if np.array_equal(C,B*(D2A@np.array(l))%7))
   sig=next(s for s in (1,6) if np.array_equal(E,(4*B*L**3+s*B**4)%7))
   k=next(j for j,v in enumerate(B) if v);l0=(c[k]-L[k]*b[k])*INV[int(B[k])]%7
   rows.extend(c-L[:,None]*b-B[:,None]*l0)
   rows.extend(dd-3*(L**2)[:,None]*b-6*(B*L)[:,None]*l0)
   rows.extend(e-4*(L**3)[:,None]*b-12*(B*L**2)[:,None]*l0-4*sig*(B**3)[:,None]*b)
 return np.array(rows,dtype=np.int64)%7

def p3constraints_zero_p4(T):
 V=M[5]@T%7;rows=[]
 for d in range(57):
  _,E,D,C,B,H=V[d].T;h=int(H[0]);Q=M[3][d];_,e,dd,c=Q.transpose(1,0,2)
  rows.extend(h*e+B[:,None]*dd-6*C[:,None]*c)
  if h:
   v=INV[h];bb=B*v%7;cc=C*v%7;ddd=D*v%7
   a=(cc+bb**2)%7;q=(ddd+5*bb*cc+bb**3)%7
   a0=c*v%7;b1=(dd*v+5*bb[:,None]*a0)%7
   if not any(q):rows.extend(b1)
   elif any(a):
    rows.extend(a[:,None]*b1-2*q[:,None]*a0)
    # nonsquare rank-one top implies a0=0
    if next(int(x) for x in a if x) not in (1,2,4):rows.extend(a0)
   else:rows.extend(b1)
  elif any(B):
   rows.extend(c);rows.extend(dd)
   k=next(j for j,v in enumerate(B) if v)
   rows.extend(B[k]**2*e-(B**2)[:,None]*e[k])
  else:
   rows.extend(c);rows.extend(dd)
 return np.array(rows,dtype=np.int64)%7

def p2constraints_zero_p4(T):
 V=M[5]@T%7;rows=[]
 for d in range(57):
  _,E,D,C,B,H=V[d].T;h=int(H[0]);Q=M[2][d];_,e,dd=Q.transpose(1,0,2)
  rows.extend(h*e+B[:,None]*dd)
  if h:
   v=INV[h];bb=B*v%7;cc=C*v%7;ddd=D*v%7
   a=(cc+bb**2)%7;q=(ddd+5*bb*cc+bb**3)%7
   if any(a) or any(q):rows.extend(dd)
  else:
   rows.extend(dd)
   if any(B):rows.extend(e)
 return np.array(rows,dtype=np.int64)%7


def translations(T):
 v=T.reshape(3,-1);Q=np.zeros((3,3,len(mons[4])),dtype=np.int64)
 for j,e in enumerate(mons[5]):
  for k in range(3):
   if e[k]:
    z=list(e);z[k]-=1;Q[k,:,idx[4][tuple(z)]]+=e[k]*v[:,j]
 return Q.reshape(3,-1)%7

if __name__=='__main__':
 T0=[tuple(map(int,l.split())) for l in open(base/'binary_orbit_reps.txt')]
 for i in (2,4,5,6,7,8):
  T=top(T0[i]);C=p4constraints(T);S=translations(T)
  assert not np.any(C@S.T%7) and len(rref(S)[1])==2 and len(kernel(C))==2
  d3=len(kernel(p3constraints_zero_p4(T)));d2=len(kernel(p2constraints_zero_p4(T)))
  assert d3==d2==0
  print('orbit',i,'dimensions P4,P3,P2 = 2,0,0; P4 is translation removable')
