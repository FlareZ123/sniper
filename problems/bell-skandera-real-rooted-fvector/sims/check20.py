from math import comb, lcm
from functools import lru_cache

@lru_cache(None)
def C(n,k):return comb(n,k)

def pairs(d,i,mintrace):
 B,D=C(d,i),C(d,i+1);BB=B**(i+1);DD=D**i
 amin,bmin=min_coeff(d,i,mintrace),min_coeff(d,i+1,mintrace)
 def f(a,k):return DD*a**(i+1)>=BB*(k+1)**i
 def trace_ok(a,k):return d*a**i*D**(i-1)>=mintrace*B**i*(k+1)**(i-1)
 def emit(a,k):
  if a<amin or not f(a,max(k,bmin-1)) or not trace_ok(a,max(k,bmin-1)):return
  b=max(k+1,bmin)
  while DD*a**(i+1)>=BB*b**i and d*a**i*D**(i-1)>=mintrace*B**i*b**(i-1):
   yield (a,b)
   b+=1
 def branch(a0,k0,j,m):
  a1=a0+C(m+1,j)-1
  if a1<amin or not f(a1,max(k0,bmin-1)) or not trace_ok(a1,max(k0,bmin-1)):return
  yield from emit(a0,k0)
  for n in range(j,m+1):
   x=a0+C(n,j);y=k0+C(n,j+1)
   if j==1:yield from emit(x,y)
   else:yield from branch(x,y,j-1,n-1)
 m=d
 while D**i*C(m+1,i)**(i+1)>B**(i+1)*C(m,i+1)**i:
  yield from branch(C(m,i),C(m,i+1),i-1,m-1)
  m+=1

def upper_prev(d,j,x,y):
 return x*x*j*(d-j)//(y*(j+1)*(d-j+1))
def upper_next(d,j,x,y):
 return y*y*j*(d-j)//(x*(j+1)*(d-j+1))
def min_coeff(d,j,trace_min):
 return (C(d,j)*trace_min+d-1)//d if 1<=j<d else 1

# Strict real roots via Hermite matrix and Bareiss principal pivots.
def strictly_real(coeff):
 n=len(coeff)-1
 if n<=1:return True
 if n==2:return coeff[1]*coeff[1]>4*coeff[0]*coeff[2]
 if n==3:
  a,b,c,d=coeff
  return b*b*c*c-4*a*c**3-4*b**3*d-27*a*a*d*d+18*a*b*c*d>0
 l=coeff[0]; a=[1]+[coeff[j]*l**(j-1) for j in range(1,n+1)]
 s=[n]
 for k in range(1,2*n-1):
  s.append(-sum(a[j]*s[k-j] for j in range(1,min(k,n+1))) -(k*a[k] if k<=n else 0))
 M=[[s[i+j] for j in range(n)] for i in range(n)]
 old=1
 for k in range(n-1):
  p=M[k][k]
  if p<=0:return False
  for i in range(k+1,n):
   for j in range(k+1,n):M[i][j]=(p*M[i][j]-M[i][k]*M[k][j])//old
  old=p
 return M[n-1][n-1]>0

def deriv_tail(d,j,seq):
 return [a*C(k,j) for k,a in reversed(list(enumerate(seq,j)))]

def sign_eval_scaled(coeff,x,S):
 h=coeff[0];den=1
 for c in coeff[1:]:
  den*=S;h=h*x+c*den
 return (h>0)-(h<0)

def interval_eval_scaled(coeff,l,u,S):
 a=b=coeff[0];den=1
 for c in coeff[1:]:
  terms=(a*l,a*u,b*l,b*u);den*=S
  a,b=min(terms)+c*den,max(terms)+c*den
 return a,b,den

# Exact rational root brackets. Failed bracketing disables pruning.
def root_brackets(G,S):
 n=len(G)-1
 if n==1:
  x=(-G[1]*S)//G[0]
  return [(x-1,x+1)]
 D=[(n-k)*c for k,c in enumerate(G[:-1])]
 bs=root_brackets(D,S)
 if bs is None:return None
 M=2+max(G[1:])//G[0]
 points=[-M*S]+[(l+u)//2 for l,u in bs]+[0]
 signs=[sign_eval_scaled(G,x,S) for x in points]
 if any(signs[i]*signs[i+1]!=-1 for i in range(n)):return None
 out=[]
 for l,u,sg in zip(points,points[1:],signs):
  while u-l>2:
   m=(l+u)//2;s=sign_eval_scaled(G,m,S)
   if s==0:
    l,u=m-1,m+1;break
   if s==sg:l=m
   else:u=m
  if out and out[-1][1]>=l:return None
  if sign_eval_scaled(G,l,S)*sign_eval_scaled(G,u,S)!=-1:return None
  out.append((l,u))
 return out

def extension_bounds(d,j,seq,lo,hi):
 if hi<lo:return lo,hi
 Q=deriv_tail(d,j-1,(0,)+seq)
 deg=len(Q)-1;G=[(deg-k)*c for k,c in enumerate(Q[:-1])]
 S=1<<24
 intervals=root_brackets(G,S)
 if intervals is None:return lo,hi
 for k,(l,u) in enumerate(intervals,1):
  a,b,den=interval_eval_scaled(Q,l,u,S)
  if (deg-k)%2:hi=min(hi,(-a-1)//den)
  else:lo=max(lo,(-b)//den+1)
 return lo,hi

@lru_cache(None)
def scales(d,j,k):
 den=lcm(*(C(d,j+l) for l in range(k+1)))
 return [C(k,l)*(den//C(d,j+l)) for l in range(k+1)]
def window(d,j,seq):
 k=len(seq)-1
 return [x*y for x,y in reversed(list(zip(seq,scales(d,j,k))))]

def squaretrace(d,sum1,sum2):
 k=(2*sum1+d)//(2*d)
 T=(17719*d)//10000+1 if d>=9 else d
 return sum2-2*k*sum1+d*k*k>=T

def verify(d):
 T=(17719*d)//10000+1 if d>=5 else d
 stats=[0,0,0,0,0]
 los=[min_coeff(d,j,T) if d>=5 else C(d,j) for j in range(d+1)]
 def lo(j):return los[j]
 def back(j,seq):
  stats[2]+=1
  if j==0:
   if not squaretrace(d,seq[1],seq[1]**2-2*seq[2]):return None
   stats[3]+=1;return seq
  u=upper_prev(d,j,*seq[:2]);l=lo(j-1) if j>=2 else 1
  if j==1:u=min(u,1)
  l,u=extension_bounds(d,j,seq,l,u)
  for v in range(l,u+1):
   if j>1:
    A,B=C(d,j-1),C(d,j)
    if d*v**(j-1)*B**(j-2)<T*A**(j-1)*seq[0]**(j-2):continue
   arr=(v,)+seq
   if strictly_real(deriv_tail(d,j-1,arr)):
    r=back(j-1,arr)
    if r:return r
  return None
 def forward(j,i,seq):
  if j==d:
   if len(seq)>=3 and not squaretrace(d,seq[-2],seq[-2]**2-2*seq[-1]*seq[-3]):return None
   if seq[-1]==1 and seq[-2]<T:return None
   if not strictly_real(deriv_tail(d,i,seq)):return None
   stats[1]+=1
   return back(i,seq)
  u=upper_next(d,j,*seq[-2:]);l=lo(j+1)
  for v in range(l,u+1):
   A,B=C(d,j),C(d,j+1)
   if v**(d-j)*A**(d-j-1)<seq[-1]**(d-j-1)*B**(d-j):continue
   arr=seq+(v,)
   if len(arr)>=4 and not strictly_real(window(d,j-2,arr[-4:])):continue
   if len(arr)>=5 and not strictly_real(window(d,j-3,arr[-5:])):continue
   r=forward(j+1,i,arr)
   if r:return r
  return None
 for i in range(2,d):
  for a,b in pairs(d,i,T):
   if a<lo(i) or b<lo(i+1):continue
   stats[0]+=1
   r=forward(i+1,i,(a,b))
   if r:return (i,r,stats)
 return stats

if __name__=='__main__':
 import sys,time
 for d in range(int(sys.argv[1]),int(sys.argv[2])+1):
  t=time.time();result=verify(d);print(d,result,time.time()-t,flush=True)
  if isinstance(result,tuple):raise SystemExit(1)
