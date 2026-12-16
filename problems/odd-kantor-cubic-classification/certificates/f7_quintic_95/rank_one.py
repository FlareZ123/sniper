"""Exact lower completion of binary F7 degree-five leading maps."""
from ternary_top import *
from lower import rref,kernel
from collections import Counter

D=D2
m={k:k+1 for k in range(1,6)}
# M[k][direction, line power, variable] coefficients of d.P_k(w+t*d),
# where w=(0,1) unless d=(0,1), in which case w=(1,0).
M={}
for k in range(1,6):
 Q=[]
 for x,y in D:
  w,z=(0,1) if x else (1,0)
  V=np.array([[(w+t*x)**(k-j)*(z+t*y)**j%7 for j in range(k+1)] for t in range(k+1)])
  C=I[k]@V%7
  Q.append(np.hstack((x*C,y*C))%7)
 M[k]=np.array(Q)


def p4kernel(T):
 rows=[];V=M[5]@T%7
 for d in range(8):
  _,E,D,C,B,H=map(int,V[d]);_,e,dd,c,b=M[4][d]
  rows.append(H*e+B*dd+D*b-6*C*c)
  if H:
   v=INV[H];B=B*v%7;C=C*v%7;D=D*v%7
   a=(C+B*B)%7;q=(D+5*B*C+B**3)%7
   b0=b*v%7;c1=c*v%7;d2=dd*v%7
   a1=(c1+2*B*b0)%7;b2=(d2+5*(B*c1+C*b0)+3*B**2*b0)%7
   if not q:rows.append(b2)
   elif a:rows.append(2*a*b2-3*q*a1)
   else:rows.append(a1)
  elif B:
   L=C*INV[B]%7;sig=(E-4*B*L**3)*INV[B]**4%7
   assert sig in (1,6)
   l0=(c-L*b)*INV[B]%7
   rows.extend([dd-3*L**2*b-6*B*L*l0,e-4*L**3*b-12*B*L**2*l0-4*sig*B**3*b])
 return kernel(np.array(rows)%7)

def translations(T):
 # derivatives of P5 with respect to x and y, in degree-4 basis
 A=np.array(T).reshape(2,6)
 return np.array([((A[:,:5]*np.arange(5,0,-1)).reshape(-1))%7,
                  ((A[:,1:]*np.arange(1,6)).reshape(-1))%7])

def quotient(B,S):
 # Choose complement to rowspace S in rowspace B; returns independent complement rows.
 _,piv=rref(S);rank=len(piv);rows=[b for b in S];out=[]
 for b in B:
  _,p=rref(np.array(rows+[b]));r=len(p)
  if r>rank:rows.append(b);out.append(b);rank=r
 assert rank==len(B)
 return np.array(out,dtype=np.int64).reshape(-1,B.shape[1])

# All options for a direction as lower coefficients (C0,D1,E2,D0,E1,E0).
def allowed(a):return {0,2,5} if a==0 else {0} if a in (1,2,4) else {0,1,6}
def polynomial_coeffs(values):return tuple(map(int,I[len(values)-1]@np.array(values)%7))

def options(V,W):
 _,e4,d3,c2,b1,H=map(int,V);_,e3,d2,c1,b0=map(int,W)
 if H:
  v=INV[H];b=B=np.array([b0,b1],dtype=np.int64)%7;c=np.array([0,c1,c2],dtype=np.int64)%7
  a2=(c2*v+b1*b1*v*v)%7;a1=(c1*v+2*b1*b0*v*v)%7
  q3=(d3*v+5*b1*c2*v*v+b1**3*v**3)%7;q2=(d2*v+5*(b1*c1+b0*c2)*v*v+3*b1*b1*b0*v**3)%7
  out=[]
  for a0 in range(7):
   c0=(H*a0-b0*b0*v)%7
   for q0,q1 in product(range(7),repeat=2):
    if not all((q0+q1*s+q2*s*s+q3*s**3)%7 in allowed((a0+a1*s+a2*s*s)%7) for s in range(7)):continue
    D1=(H*q1-5*(b1*c0+b0*c1)*v-3*b1*b0*b0*v*v)%7
    D0=(H*q0-5*b0*c0*v-b0**3*v*v)%7
    C=np.array([c0,c1,c2]);D=np.array([D0,D1,d2,d3]);E=(3*np.convolve(C,C)-np.convolve([b0,b1],D))*v%7
    assert len(E)==5
    if E[4]!=e4 or E[3]!=e3:continue
    out.append((c0,D1,int(E[2]),D0,int(E[1]),int(E[0])))
  return tuple(out)
 if b1:
  L1=c2*INV[b1]%7;L0=(c1-b0*L1)*INV[b1]%7
  C=np.convolve([b0,b1],[L0,L1])%7;D=3*np.convolve(C,[L0,L1])%7
  if C[2]!=c2 or C[1]!=c1 or D[3]!=d3 or D[2]!=d2:return ()
  out=[]
  for c in range(1,7):
   B=np.array([b0,b1]);L=np.array([L0,L1]);BL3=np.convolve(np.convolve(np.convolve(B,L),L),L);B2=np.convolve(B,B);B4=np.convolve(B2,B2)
   E=(4*BL3-c**3*B4+np.array([c,0,0,0,0])+4*INV[c]*np.pad(B2,(0,2)))%7
   if E[4]==e4 and E[3]==e3:out.append((int(C[0]),int(D[1]),int(E[2]),int(D[0]),int(E[1]),int(E[0])))
  return tuple(out)
 if b0:
  if c2 or d3 or e4:return ()
  out=[]
  for c0 in range(7):
   C=np.array([c0,c1]);D=3*INV[b0]*np.convolve(C,C)%7
   if D[2]!=d2:continue
   E=4*INV[b0]**2*np.convolve(np.convolve(C,C),C)%7
   if E[3]!=e3:continue
   for s in (3,4):out.append((c0,int(D[1]),int(E[2]),int(D[0]),int(E[1]),int(E[0]+s*b0)%7))
  return tuple(out)
 if c2 or c1 or d3 or d2:return ()
 return tuple((0,0,e2,0,e1,e0) for e2,e1,e0 in product(range(7),repeat=3)
              if all((e0+e1*s+e2*s*s+e3*s**3+e4*s**4)%7 for s in range(7)))

# Unknown vector P3 (8), P2 (6), P1 symmetric (3); skew/constant irrelevant.
# P1 representation F1=a*x+b*y, F2=c*y (off-diagonal coefficient b is combined).
rows=[]
for j,(x,y) in enumerate(D):
 Q=np.zeros((6,17),dtype=np.int64)
 Q[:3,:8]=M[3][j,[3,2,1]];Q[3:5,8:14]=M[2][j,[2,1]];Q[5,14:]=[x*x,x*y,y*y]
 rows.append(Q%7)

# Incremental echelon. Reduce coefficient rows once per recursion depth (direction order
# may change with P4), then branch RHS only. Use precomputed elimination mapping from
# all previous RHS; equivalently each candidate tuple is checked by exact linear algebra.
class Solver:
 def __init__(self,dirs):
  self.dirs=dirs
  self.M=np.vstack([rows[d] for d in dirs])
  # For each prefix, determine linear consistency equations on RHS via row reduction.
  self.check=[]
  for k in range(1,9):
   X=self.M[:6*k];N=kernel(X.T);self.check.append(N)
  X=np.hstack([self.M,np.eye(48,dtype=np.int64)]);R,p=rref(X);assert p[:17]==list(range(17));self.inv=R[:17,17:]
 def solve(self,opts,limit=None):
  ans=[];calls=[0]*9
  def visit(k,v):
   calls[k]+=1
   if limit is not None and len(ans)>=limit:return
   if k==8:
    ans.append(tuple(map(int,self.inv@v%7)));return
   for o in opts[self.dirs[k]]:
    z=np.concatenate((v,np.array(o,dtype=np.int64)))
    if not np.any(self.check[k]@z%7):visit(k+1,z)
  visit(0,np.array([],dtype=np.int64));return ans,calls

@lru_cache(None)
def solver(dirs):return Solver(dirs)

if __name__=='__main__':
 T0=[tuple(map(int,l.split())) for l in open(base/'binary_orbit_reps.txt')]
 for i,t in enumerate(T0[:2]):
  T=np.array(t);B=p4kernel(T);S=translations(T);Q=quotient(B,S);assert len(B)==4 and len(Q)==3 and len(rref(S)[1])==1;print('rep',i,'P4dim',len(B),'normalized dim',len(Q),flush=True)
  ct=Counter();out=[];V=M[5]@T%7
  for alpha in product(range(7),repeat=len(Q)):
   P4=np.array(alpha,dtype=np.int64)@Q%7;W=M[4]@P4%7;opts=[options(v,w) for v,w in zip(V,W)]
   if any(not q for q in opts):ct['empty']+=1;continue
   ct['nonempty']+=1;dirs=tuple(sorted(range(8),key=lambda d:len(opts[d])))
   ans,calls=solver(dirs).solve(opts)
   ct['nodes']+=sum(calls);ct['solutions']+=len(ans)
   for s in ans:out.append((tuple(P4),s))
  print('rep',i,'counts',ct,'first',out[:2],flush=True)
  if i==0:
   assert len(out)==42
   # In normalized rank-one orbit P4=0 and the second component has
   # nonzero coefficient of x^3 in P3. (P3 order: x^3,x^2y,xy^2,y^3.)
   assert all(not any(p4) and s[4]!=0 for p4,s in out)
  else:assert not out
