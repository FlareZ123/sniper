"""Integrate the exact first two simple rows of a stub matching."""
from nci_weighted_simple_agent70 import *
from nci_weighted_joint_agent70 import mul_bytes
from math import comb

def conv(a,b):
 c=[0]*min(len(a)+len(b)-1,H+1)
 w=max(1,( (sum(a)*sum(b)).bit_length()+7)//8)
 aa=b''.join(x.to_bytes(w,'little') for x in a);bb=b''.join(x.to_bytes(w,'little') for x in b)
 z=mul_bytes(aa,bb)
 return [int.from_bytes(z[i*w:(i+1)*w],'little') for i in range(len(c))]
def power(a,n):
 p=[1]
 while n:
  if n&1:p=conv(p,a)
  n//=2
  if n:a=conv(a,a)
 return p

def rows2(A,targets):
 @lru_cache(None)
 def F(n,k,d):
  if n==0:return A[0]**k
  if k==0 or d==0 or n>k*d:return 0
  d=min(d,n)
  if d==1:return comb(k,n)*A[1]**n*A[0]**(k-n)
  ans=0;jmin=max(0,n-k*(d-1));jmax=min(k,n//d);pr=ap=den=1
  for j in range(jmax+1):
   if j>=jmin:
    z=F(n-j*d,k-j,d-1)
    if z:ans+=comb(k,j)*ceildiv(ap*pr*z,den)
   if j<jmax:pr*=pc[n-j*d][d];den*=Q;ap*=A[d]
  return ans
 out={}
 for t in targets:
  W={}
  for d in range(1,min(q,t)+1):
   # first two equal largest degrees
   jmin=max(2,t-q*(d-1));jmax=min(q,t//d);pr=den=1;ap=A[d]**2
   for j in range(2,jmax+1):
    if j>=jmin:
     z=F(t-j*d,q-j,d-1)
     if z:W[d,d]=W.get((d,d),0)+comb(q,j)*ceildiv(ap*pr*z,den)
    if j<jmax:pr*=pc[t-j*d][d];den*=Q;ap*=A[d]
   # unique largest d; second largest e
   for e in range(1,d):
    n=t-d;k=q-1;jmin=max(1,n-k*(e-1));jmax=min(k,n//e);pr=den=1;ap=A[e]
    for j in range(1,jmax+1):
     if j>=jmin:
      z=F(n-j*e,k-j,e-1)
      if z:W[d,e]=W.get((d,e),0)+q*comb(k,j)*ceildiv(A[d]*ap*pr*z,den)
     if j<jmax:pr*=pc[n-j*e][e];den*=Q;ap*=A[e]
  out[t]=W
 print('two-row DP states',F.cache_info().currsize,flush=True)
 return out

def cols2(A,B,W,Ds,targets,limit=7):
 A1=[i*a for i,a in enumerate(A)];A2=[i*(i-1)*a for i,a in enumerate(A)]
 B1=[i*b for i,b in enumerate(B)];B2=[i*(i-1)*b for i,b in enumerate(B)]
 @lru_cache(None)
 def poly(n,a,h,side):
  X,Y,Z=(A,A1,A2) if side==0 else (B,B1,B2)
  return conv(conv(power(X,n-a-h),power(Y,a)),power(Z,h))
 @lru_cache(None)
 def col(D,a,h):
  # weighted sum for assignment of h double-selected columns, a single-selected
  c=[0]*(H+1)
  for hi in range(max(0,h-D),min(q-D,h)+1):
   hj=h-hi
   for ai in range(max(0,a-(D-hj)),min(q-D-hi,a)+1):
    aj=a-ai
    f=comb(q-D,hi)*comb(q-D-hi,ai)*comb(D,hj)*comb(D-hj,aj)
    p=conv(poly(q-D,ai,hi,0),poly(D,aj,hj,1))
    for t in targets:c[t]+=f*p[t]
  return c
 G={D:[0]*len(targets) for D in Ds}
 for D in Ds:
  Cp=col(D,0,0)
  for d,e in sorted(set(k for t in targets for k in W[t])):
   if d<=limit:
    c=[0]*(H+1)
    for h in range(max(0,d+e-q),min(d,e)+1):
     a=d+e-2*h;f=comb(a,d-h);p=col(D,a,h)
     for t in targets:c[t]+=f*p[t]
    for j,t in enumerate(targets):
     if not W[t].get((d,e),0):continue
     bound=ceildiv(c[t],comb(t,d)*comb(t-d,e))
     bound=min(bound,ceildiv(Cp[t]*pc[t][d]*pc[t-d][e],Q*Q))
     G[D][j]+=W[t][d,e]*bound
   else:
    # Retain exact first row for moderate d, uniform otherwise.
    for j,t in enumerate(targets):
     if not W[t].get((d,e),0):continue
     bound=ceildiv(Cp[t]*pc[t][d]*pc[t-d][e],Q*Q)
     if d<=10:
      c=col(D,d,0)
      bound=min(bound,ceildiv(c[t]*pc[t-d][e],comb(t,d)*Q))
     G[D][j]+=W[t][d,e]*bound
 return G

def run2(Ds,rows,limit=7):
 targets=range(N,H+1);vals={D:[[] for t in targets] for D in Ds}
 for row in rows:
  A=[mt(S[x],SA[x],x,row) for x in range(q+1)];B=[mt(SA[x],SA[x],x,row) for x in range(q+1)]
  W=rows2(A,targets);G=cols2(A,B,W,[0]+Ds,targets,limit)
  for D in Ds:
   for j,t in enumerate(targets):
    exp=(row[0]*r*t+row[1]*t*(t-1))//64;sh=64*m*(2*q-1)+exp
    cap=(G[0][j]**(m-1))*G[D][j]
    vals[D][j].append(root_ceil(shceil(cap*factorial(t)**m,sh),m))
  print('row',row,[(D,sum(v[-1] for v in vals[D])/SCALE) for D in Ds],flush=True)
 for D in Ds:print('D',D,'sum',sum(map(min,vals[D])),sum(map(min,vals[D]))/SCALE,flush=True)
 return vals
if __name__=='__main__':run2(list(map(int,sys.argv[1:])) or [47,48],[(916,-124),(893,-124),(870,-123)])
