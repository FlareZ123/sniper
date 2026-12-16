"""Exact modular certificate for the row-61-resonance run alphabet."""
from functools import lru_cache
from math import factorial,prod
from itertools import combinations
P=1000000007
@lru_cache(None)
def inv(x):return pow(x%P,-1,P)
@lru_cache(None)
def parts(n,m=None):
 if n==0:return ((),)
 if m is None:m=n
 return tuple((a,)+p for a in range(min(n,m),0,-1) for p in parts(n-a,a))
@lru_cache(None)
def hp(p):return inv(prod(p[i]-j+sum(q>j for q in p[i+1:]) for i in range(len(p)) for j in range(p[i])))
@lru_cache(None)
def data(l):
 out=[]
 for p in parts(l):
  d=sum(x>h for h,x in enumerate(p)); uv=tuple((p[h]-h-1,sum(x>h for x in p)-h-1) for h in range(d));out.append((p,hp(p),uv))
 return tuple(out)
@lru_cache(None)
def ri(a,k):return inv(prod(range(a+1,a+k+1)))
@lru_cache(None)
def ab(a,b,k):
 z=0
 for i in range(k+1):
  for j in range(k-i+1):
   l=k-i-j; A=a+i;B=b+j; pre=ri(a,i)*ri(b,j)%P*inv(A+B+1)%P
   sm=0
   for p,h,uv in data(l):
    v=h
    for u,w in uv:v=v*(A-u)*(B-w)%P*inv(A+w+1)%P*inv(B+u+1)%P
    sm+=v
   z+=pre*(sm%P)
 return z%P
@lru_cache(None)
def aa(a,k):
 z=0
 for i in range(k+1):
  A=a+i+1;pre=ri(a,i+1)
  sm=0
  for p,h,uv in data(k-i):
   v=h
   for j,q in enumerate(p,1):v=v*(A+j-q)%P*inv(A+j)%P
   sm+=v
  z+=pre*(sm%P)
 return z%P
@lru_cache(None)
def ii(k,c):return sum((-c)**(k-j)*inv(factorial(k-2*j)*factorial(j)*2**j) for j in range(k//2+1))%P
@lru_cache(None)
def jet(a,b,k):
 if k<0:return 0
 assert k<=min(a,b)
 z=sum(ab(a,b,j)*ii(k-j,1) for j in range(k+1))
 z-=sum(aa(a,i)*aa(b,j)*ii(k-1-i-j,2) for i in range(k) for j in range(k-i))
 return z%P*inv(factorial(a)*factorial(b))%P

def rank(A):
 A=[list(row) for row in A];m=len(A);n=len(A[0]);r=0
 for j in range(n):
  p=next((i for i in range(r,m) if A[i][j]),None)
  if p is None:continue
  A[r],A[p]=A[p],A[r];v=inv(A[r][j]);A[r]=[x*v%P for x in A[r]]
  for i in range(r+1,m):
   v=A[i][j]
   if v:A[i]=[(x-v*y)%P for x,y in zip(A[i],A[r])]
  r+=1
  if r==m:break
 return r

def main():
 V=(25,26,27,28,33,34,35,36);E=list(combinations(V,2));L=min(V)
 A=[]
 for m in range(2*L+1,3*L+1):
  A.append([jet(a,b,m-a-b-1) for a,b in E])
 D=[[int(v in e) for e in E] for v in V]
 print('pair rows',len(A),'pair rank',rank(A),'with degrees',rank(A+D),'columns',len(E),flush=True)
 assert rank(A)==23 and rank(A+D)==28
 # Simultaneously solve every endpoint-incidence difference.
 M=A+D;n=len(E);k=len(V)
 B=[list(row)+([0]*k if i<len(A) else [int(j==i-len(A)) for j in range(k)]) for i,row in enumerate(M)]
 r=0
 for j in range(n):
  p=next(i for i in range(r,len(B)) if B[i][j]);B[r],B[p]=B[p],B[r];iv=inv(B[r][j]);B[r]=[x*iv%P for x in B[r]]
  for i in range(len(B)):
   if i!=r and B[i][j]:
    v=B[i][j];B[i]=[(x-v*y)%P for x,y in zip(B[i],B[r])]
  r+=1
 assert r==n
 bad=[];checked=0;inconsistent=0;not_small=0
 end=list(combinations(range(k),2))
 for i in range(len(end)):
  for j in range(i+1,len(end)):
   v=[int(x in end[i])-int(x in end[j]) for x in range(k)]
   y=[sum(row[n+h]*v[h] for h in range(k))%P for row in B]
   checked+=1
   if any(y[n:]):inconsistent+=1;continue
   if any(x not in (0,1,P-1) for x in y[:n]):not_small+=1;continue
   bad.append((end[i],end[j],y[:n]))
 print('endpoint comparisons',checked,'inconsistent',inconsistent,'nonunit coordinate',not_small,'unresolved',len(bad),flush=True)
 assert checked==378 and inconsistent==378 and not bad

if __name__=='__main__':main()
