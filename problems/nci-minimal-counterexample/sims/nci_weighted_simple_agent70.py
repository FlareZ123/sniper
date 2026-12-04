"""Exact degree-weighted single-trace bound.  Agent70, 2026-12-04."""
from functools import lru_cache
from math import comb,factorial
import sys
q=53;r=54;m=27;N=136;H=139;Q=1<<48;SCALE=1<<64
S=[0]*(q+1)
for a in range(28):
 for b in range(14):
  for c in range(14):
   if -1<=3*c-a<=13:S[a+b+c]+=comb(27,a)*comb(13,b)*comb(13,c)
SA=[comb(q,x) for x in range(q+1)]
def ceildiv(a,b):return (a+b-1)//b
def root_ceil(n,k):
 if n<=1:return n
 lo=1<<((n.bit_length()-1)//k);hi=1<<((n.bit_length()+k-1)//k)
 while lo<hi:
  a=(lo+hi)//2
  if a**k>=n:hi=a
  else:lo=a+1
 return lo
R=[root_ceil(1<<(48*64+j),64) for j in range(64)]
def mt(n,den,x,row):
 if not n:return 0
 k,j=divmod(row[0]*x+row[1]*x*(x-1),64)
 num=n**m*R[j];d=den**m*factorial(x)
 if k+16>=0:num<<=k+16
 else:d<<=-(k+16)
 return ceildiv(num,d)
def conv(a,b):
 c=[0]*min(len(a)+len(b)-1,H+1)
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b[:len(c)-i]):
    if y:c[i+j]+=x*y
 return c
def power(a,n):
 p=[1]
 while n:
  if n&1:p=conv(p,a)
  n//=2
  if n:a=conv(a,a)
 return p
def shceil(num,shift):return num<<-shift if shift<0 else ceildiv(num,1<<shift)
pc=[[Q]*(q+1) for _ in range(H+1)]
for n in range(q+1,H+1):
 a,b=divmod(n,q)
 for d in range(2,min(q,n)+1):
  ed=sum(comb(q-b,d-j)*comb(b,j)*a**(d-j)*(a+1)**j for j in range(max(0,d-(q-b)),min(b,d)+1))
  pc[n][d]=ceildiv(ed*Q,comb(n,d))
@lru_cache(None)
def simple(n,k,dmax):
 if n<=q or n<=k:return Q
 if k==0 or dmax*k<n:return 0
 return max(ceildiv(pc[n][d]*simple(n-d,k-1,d),Q) for d in range((n+k-1)//k,min(n,dmax)+1))
def weighted(A,targets):
 @lru_cache(None)
 def F(n,k,d):
  if n==0:return A[0]**k
  if k==0 or d==0 or n>k*d:return 0
  d=min(d,n)
  if d==1:return comb(k,n)*A[1]**n*A[0]**(k-n)
  ans=0;jmin=max(0,n-k*(d-1));jmax=min(k,n//d)
  pr=1;ap=1;den=1
  for j in range(jmax+1):
   if j>=jmin:
    z=F(n-j*d,k-j,d-1)
    if z:ans+=comb(k,j)*ceildiv(ap*pr*z,den)
   if j<jmax:pr*=pc[n-j*d][d];den*=Q;ap*=A[d]
  return ans
 out=[F(t,q,q) for t in targets]
 print('weighted DP states',F.cache_info().currsize,flush=True)
 return out
SROWS=[(870,-131),(872,-130),(866,-127),(854,-123),(836,-118)]
def singles(Ds):
 vals={D:[[] for _ in range(N,H+1)] for D in Ds};old={D:[[] for _ in range(N,H+1)] for D in Ds}
 for row in SROWS:
  A=[mt(S[x],SA[x],x,row) for x in range(q+1)];B=[mt(SA[x],SA[x],x,row) for x in range(q+1)]
  C=power(A,q);Cw=weighted(A,range(N,H+1))
  for D in Ds:
   Cp=conv(power(A,q-D),power(B,D))
   for j,t in enumerate(range(N,H+1)):
    exp=(row[0]*r*t+row[1]*t*(t-1))//64;sh=64*m*(2*q-1)+exp
    cap=(Cw[j]**m)*(C[t]**(m-1))*Cp[t]
    vals[D][j].append(root_ceil(shceil(cap*factorial(t)**m,sh),m))
    cap=C[t]**(r-1)*Cp[t]
    old[D][j].append(ceildiv(root_ceil(shceil(cap*factorial(t)**m,sh),m)*simple(t,q,q),Q))
  print('row',row,'U and weighted ratio',[(t,round(simple(t,q,q)/Q,6),round(Cw[j]/C[t],6)) for j,t in enumerate(range(N,H+1))],flush=True)
 for D in Ds:
  s=sum(map(min,vals[D]));o=sum(map(min,old[D]));print('D',D,'new',s,'old',o,'ratios',s/SCALE,o/SCALE,flush=True)
 if 46 in Ds:assert sum(map(min,vals[46]))==12542537723990106165
 if 44 in Ds:assert sum(map(min,old[44]))==15228927673082804214
 return vals
if __name__=='__main__':singles(list(map(int,sys.argv[1:])) or [44,46])
