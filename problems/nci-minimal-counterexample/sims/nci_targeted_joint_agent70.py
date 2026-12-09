"""Targeted two-colour degree-weighted grid certificate (exact integer)."""
from nci_weighted_joint_agent70 import *
P=192;UNIT=1<<P;L=12;T=135

def mt2p(n,den,x,y,row):
 if not n:return 0
 k,j=divmod(sum(a*b for a,b in zip(row,(x,y,x*(x-1),y*(y-1),x*y))),64)
 num=n**m*R[j];d=den**m*factorial(x)*factorial(y)
 shift=k+P-48
 if shift>=0:num<<=shift
 else:d<<=-shift
 return ceildiv(num,d)

def norm(A):
 s=max(0,(sum(map(sum,A))-1).bit_length()-P)
 return [[shceil(a,s) for a in row] for row in A],s

def convp(a,b):
 c=[0]*min(len(a)+len(b)-1,L+1)
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b[:len(c)-i]):
    if y:c[i+j]+=x*y
 return [shceil(x,P) for x in c]

def pw2(A,n):
 p=[[UNIT]]
 while n:
  if n&1:p=conv2rect(p,A)
  n//=2
  if n:A=conv2rect(A,A)
 return p

def conv2rect(A,B):
 # Existing square convolution can be cropped on x without changing coefficients.
 c=conv2(A,B,T,P)
 return c[:L+1]

def weighted_y(A,targets):
 A=[[A[x][d] for x in range(L+1)] for d in range(q+1)]
 @lru_cache(None)
 def ap(d,j):
  if j==0:return [UNIT]
  if j==1:return A[d]
  a=ap(d,j//2);out=convp(a,a)
  return convp(out,A[d]) if j%2 else out
 @lru_cache(None)
 def F(n,k,d):
  if n==0:return ap(0,k)
  if k==0 or d==0 or n>k*d:return [0]
  d=min(d,n)
  if d==1:return [comb(k,n)*a for a in convp(ap(1,n),ap(0,k-n))]
  ans=[0]*(L+1);jmin=max(0,n-k*(d-1));jmax=min(k,n//d);pr=den=1
  for j in range(jmax+1):
   if j>=jmin:
    z=F(n-j*d,k-j,d-1)
    if any(z):
     f=comb(k,j);w=convp(ap(d,j),z)
     for s,a in enumerate(w):ans[s]+=f*ceildiv(a*pr,den)
   if j<jmax:pr*=pc[n-j*d][d];den*=Q
  return ans
 out={t:F(t,q,q) for t in targets}
 print('joint DP states',F.cache_info().currsize,flush=True)
 return out

def targeted(Ds,rows=JROWS[:3]):
 pairs=[(s,t) for t in range(140-L,T+1) for s in range(max(1,140-t),L+1)]
 best={D:[None]*len(pairs) for D in Ds}
 for row in rows:
  A=[[0]*(q+1) for _ in range(L+1)];B=[a[:] for a in A]
  for (x,y),den in JA.items():
   if x>L:continue
   A[x][y]=mt2p(J[x,y],den,x,y,row);B[x][y]=mt2p(den,den,x,y,row)
  A,sa=norm(A);B,sb=norm(B)
  C=pw2(A,q);W=weighted_y(A,range(140-L,T+1))
  for D in Ds:
   Cp=conv2rect(pw2(A,q-D),pw2(B,D));restore=(q*r-D)*sa+D*sb
   for i,(s,t) in enumerate(pairs):
    exp=sum(a*b for a,b in zip(row,(r*s,r*t,s*(s-1),t*(t-1),s*t)))//64
    a=W[t][s]**m*C[s][t]**(m-1)*Cp[s][t];k=(2*P-64)*m+exp-restore
    v=root_ceil(shceil(a*(factorial(s)*factorial(t))**m,k),m)
    v=ceildiv(v*simple(s,q,q),Q)
    if best[D][i] is None or v<best[D][i]:best[D][i]=v
  print('row',row,[(D,sum(v for v in best[D] if v is not None)/SCALE) for D in Ds],flush=True)
 for D in Ds:print('D',D,'targeted sum',sum(best[D]),sum(best[D])/SCALE,'pairs',len(pairs),flush=True)
 return {D:dict(zip(pairs,best[D])) for D in Ds}
if __name__=='__main__':targeted([int(s) for s in sys.argv[1:] if s.isdigit()] or [47,48])
