"""Compact Farkas proof: 23 equality weights, 18 tail weights, exact local duals.
No external optimizer or floating-point arithmetic is needed for verification."""
from fractions import Fraction as Q
from itertools import product
import sys,time

T=Q(77,250); N=60
RF=[(1,0,0,0),(1,1,0,0),(1,0,1,0),(1,1,1,0),(1,1,1,1)]
M=[
 [49220013,-1238560621,-1139895656,101730502],
 [2288219020,1130462238,-58653431,1281637692],
 [619353441,404263687,619353441,404263687],
 [2288219020,2020910512,1700595666,1584170877],
 [2719710615,2719710615,2719710615,2719710615],
]
W0,W1,W2=-6815218479,45827536,-83022
U=[(0,0,k,w) for k,w in enumerate([32917303,71435574,78184678,77519175,77519175,77519175,77519175,78441751],32)]+[(0,2,k,w) for k,w in enumerate([77581469,77581469,77581469,77581469,77581469,77581469,70000443,34184018])]+[(3,2,8,133341491),(3,2,38,48438688)]
U=[(r,i,k,(N*(1-T)).__ceil__()-k-2,w) for r,i,k,w in U]
assert all(w>=0 and 1<=y0<=N and not RF[r][(i+1)%4] for r,i,k,y0,w in U)
PC=[W0+125*sum(r)*W1+31250*(r[0]*r[2]+r[1]*r[3])*W2-sum(M[j])-sum(w for p,i,k,y0,w in U if p==j) for j,r in enumerate(RF)]
DC=-W0-154*W1-5929*W2
print('P coeff',PC,'D coeff',DC,flush=True)
FLAGS=[f for f in product(range(2),repeat=4) if any(f)]

def cost(x,y,f):
 return min(M[j][i]+sum(w for p,ii,k,y0,w in U if p==j and ((ii==i and x<=k) or ((ii+1)%4==i and y<y0)))
            for j,r in enumerate(RF) for i in range(4) if tuple(r[(i+h)%4] for h in range(4))==f)

def simplex(A,b,c):
 """Untrusted two-phase exact rational simplex. Final dual independently checked.
 All variables nonnegative; all equations equality. Bland anti-cycling."""
 m=len(b); n=len(c); R=[]
 for i in range(m):
  row=[Q(v) for v in A[i]]+[Q(int(i==j)) for j in range(m)]+[Q(b[i])]
  if b[i]<0:row=[-x for x in row];row[n+i]=1
  R.append(row)
 B=list(range(n,n+m));nc=n+m
 def pivot(i,j):
  p=R[i][j];R[i]=[x/p for x in R[i]];v=R[i]
  for k,r in enumerate(R):
   if k==i or not r[j]:continue
   d=r[j];R[k]=[x-d*y for x,y in zip(r,v)]
  B[i]=j
 def run(c,cols):
  while True:
   cb=[c[k] for k in B];bs=set(B);j=None
   for k in range(cols):
    if k in bs:continue
    if c[k]-sum(a*r[k] for a,r in zip(cb,R) if a)<0:j=k;break
   if j is None:return sum(a*r[-1] for a,r in zip(cb,R))
   elig=[(r[-1]/r[j],B[i],i) for i,r in enumerate(R) if r[j]>0]
   if not elig:raise ArithmeticError('unbounded')
   _,_,i=min(elig);pivot(i,j)
 z=run([0]*n+[1]*m,nc)
 if z>0:return None
 assert z==0
 i=0
 while i<len(B):
  if B[i]<n:i+=1;continue
  assert R[i][-1]==0
  j=next((k for k in range(n) if k not in B and R[i][k]),None)
  if j is None:del B[i];del R[i]
  else:pivot(i,j);i+=1
 val=run(list(c)+[0]*m,n)
 # Old artificial columns encode row operations. Verify the final rational dual
 # against the ORIGINAL matrix: this check, not simplex's claims, is the proof.
 u=[sum(Q(c[k])*r[n+j] for k,r in zip(B,R)) for j in range(m)]
 assert all(sum(u[i]*A[i][j] for i in range(m))<=c[j] for j in range(n))
 assert sum(u[i]*b[i] for i in range(m))==val
 return val

def local(x,y):
 C=list(product(range(2),repeat=2));A=[];b=[]
 for a,b0 in product(range(2),repeat=2):
  A.append([int(f[0]==a and f[1]==b0) for f in FLAGS]+[-Q((x+p if a else N-x-p)*(y+q if b0 else N-y-q),N*N) for p,q in C]);b.append(0)
 for a in range(2):
  A.append([int(f[0]==a and f[2]) for f in FLAGS]+[-T*Q(x+p if a else N-x-p,N) for p,q in C]);b.append(0)
 for a in range(2):
  A.append([int(f[1]==a and f[3]) for f in FLAGS]+[-T*Q(y+q if a else N-y-q,N) for p,q in C]);b.append(0)
 A.append([0]*len(FLAGS)+[1]*4);b.append(1)
 c=[4*cost(x,y,f) for f in FLAGS]+[DC]*4
 return simplex(A,b,c)

def verify(lo=0,hi=N):
 m=None;ok=0;arg=None;start=time.time()
 for x in range(lo,hi):
  for y in range(N):
   X,Y=N-x-1,N-y-1
   if T.denominator*X*Y>T.numerator*N*(X+Y):continue
   v=local(x,y)
   assert v is not None,(x,y) # all admissible bins have a checked lower bound
   if m is None or v<m:m=v;arg=(x,y)
   ok+=1
  if x%10==9:print('x',x,'bins',ok,'min',m,'seconds',round(time.time()-start,1),flush=True)
 print('minimum',m,'at',arg,'bins',ok,flush=True)
 assert m is not None and m+min(PC)>0,(m,min(PC))
 if lo==0 and hi==N:assert ok==2803
 return m

if __name__=='__main__':
 m=verify(*map(int,sys.argv[1:]))
 if len(sys.argv)==1:assert m==Q(37500440692,375)
