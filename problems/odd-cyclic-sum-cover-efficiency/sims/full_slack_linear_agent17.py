from math import gcd,isqrt
from itertools import product

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def order(a,p):
 x=a%p;k=1
 while x!=1:x=x*a%p;k+=1
 return k

def mult(b,p,t,cap):
 A=[0]*(cap+1);A[1]=1
 for _ in range(t):
  B=[b*x%p for x in A]
  for i in range(1,cap+1):
   for j in range(1,cap+1-i):B[i+j]=(B[i+j]+A[i]*A[j])%p
  A=B
 A[1]=(A[1]-1)%p
 return next((i for i in range(1,cap+1) if A[i]),cap+1)

def sizes(p):
 j=(p-3)//4;eps=(-1)**j;g=(p-1)//order(2,p);out=[]
 for s in range(2,p,2):
  lam=s-j-(j%2);mu=s*s+eps*s-p*lam
  for B0 in (0,1):
   I0=lam+mu-eps*B0
   if I0<B0 or I0>s or I0<2*s-p or I0%2!=B0:continue
   for n in range(2,p):
    if (p-1)%n:continue
    t=n//gcd(n,g);b=(-2*eps*s)%p
    if pow(b,t,p)!=1:continue
    if n>2**t:continue
    cap=min(n,64)
    if mult(b,p,t,cap)<n and mult(b,p,t,cap)<=cap:continue
    out.append((s,B0,n,t))
 return out

def generator(p):return next(g for g in range(2,p) if order(g,p)==p-1)
def bits_patterns(p,cap=1000000):
 j=(p-3)//4;eps=(-1)**j;g=generator(p);logs={pow(g,i,p):i for i in range(p-1)}
 out=[];skips=[]
 for s,b0,n,t in sizes(p):
  if 2**n>cap:skips.append((s,b0,n,t));continue
  h=(p-1)//n
  if (s-b0)%h:continue
  for bs in product((0,1),repeat=n):
   if sum(bs)*h+b0!=s:continue
   if bs!=min(bs[i:]+bs[:i] for i in range(n)):continue
   if any(bs==bs[i:]+bs[:i] for i in range(1,n)):continue
   B=[b0]+[bs[logs[x]%n] for x in range(1,p)]
   if all(sum(B[x]*B[(u-x)%p] for x in range(p))+eps*B[u*pow(2,-1,p)%p]==s-j-j%2 for u in range(1,p)):
    out.append(B)
 return out,skips

def gauss(A,ell):
 A=[list(map(lambda x:x%ell,row)) for row in A];n=len(A[0])-1;k=0;cols=[]
 for j in range(n):
  v=next((v for v in range(k,len(A)) if A[v][j]),None)
  if v is None:continue
  A[k],A[v]=A[v],A[k];z=pow(A[k][j],-1,ell);A[k]=[x*z%ell for x in A[k]]
  for i in range(len(A)):
   if i!=k and A[i][j]:z=A[i][j];A[i]=[(a-z*b)%ell for a,b in zip(A[i],A[k])]
  cols.append(j);k+=1
 if any(not any(row[:n]) and row[n] for row in A):return None,k,[]
 return A,k,cols

def linear_system(p,c,B,ell):
 d=c//2;j=d;J=d*(d-1)//2
 A=[[1]*p+[-sum(B)//2]]
 for u in range(1,p):
  mid=u*pow(2,-1,p)%p;rep=(B[mid]+j)%2;target=1-rep
  row=[0]*p;carry=0;num=0
  for x in range(p):
   y=(u-x)%p
   if x<y and (B[x]+B[y])%2==target:
    row[x]=row[y]=1;carry+=B[x]*B[y];num+=1
  assert num==d
  A.append(row+[J-carry])
 return gauss(A,ell)

def lifts(p,c,B,ell):
 A,k,cols=linear_system(p,c,B,ell)
 if A is None:return k,0,[]
 free=[i for i in range(p) if i not in cols]
 if ell**len(free)>1000000:return k,-1,[]
 good=[];cnt=0
 for z in product(range(ell),repeat=len(free)):
  x=[0]*p
  for i,v in zip(free,z):x[i]=v
  for r,i in enumerate(cols):x[i]=(A[r][-1]-sum(A[r][j]*x[j] for j in free))%ell
  # f mod 2ell, and projected counts c/(2ell) plus one repeat
  F=[B[i]+2*x[i] for i in range(p)];d=2*ell
  if sum(F)%d:raise ValueError('total')
  ok=True
  for u in range(1,p):
   hist=[0]*d
   for a in range(p):
    b=(u-a)%p
    if a<b:hist[(F[a]+F[b])%d]+=1
   rep=(-F[u*pow(2,-1,p)%p]-c*(c-1)//2)%d
   if any(h!=c//d+(i==rep) for i,h in enumerate(hist)):ok=False;break
  cnt+=1
  if ok:good.append(F)
 return k,cnt,good
if __name__=='__main__':
 for p in (19,23,31,43,47,59,67,71,79,83,103,107,127):
  c=(p-3)//2
  if gcd(p,c)!=1:continue
  print('p',p,'c',c,'sizes',sizes(p),flush=True)
  Bs,skips=bits_patterns(p);print('binary patterns',len(Bs),'skips',skips,flush=True)
  for B in Bs:
   for ell in range(2,c//2+1):
    if (c//2)%ell==0 and prime(ell):
     k,n,good=lifts(p,c,B,ell);print('lift',ell,'B size',sum(B),'rank',k,'tested',n,'good',len(good),flush=True)
