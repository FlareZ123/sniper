"""Exact replay of inverse-path identities and small-rank scalar dense criterion."""
from math import comb
from random import Random
from fractions import Fraction as F

def paths(h,j,a=None,i=None):
 if a is None:a=h;i=h
 if a==0:
  if i==j:yield ()
  return
 for l in range(min(1,j-i)+1):
  for t1 in range(j-i-l+1):
   for t2 in range(j-i-l-t1+1):
    z=i+l+t1+t2
    for tail in paths(h,j,a-1,z):yield ((i,l,t1,t2),)+tail

def check(n,h,j,P):
 E=-j*j-2*h*n+comb(h,2);L=[];U=[];events=[]
 for a,(i,l,t1,t2) in zip(range(h,0,-1),P):
  E-=1-a+(0 if l else i)
  if not l:L.append(1-a+i)
  if l:events.append((i,a,'L'))
  z=i+l
  for b,t,stage in [(n-2*a+1,t1,'U1'),(n-2*a+2,t2,'U2')]:
   E+=b+sum(range(z,z+t+1));U.extend(b+x for x in range(z,z+t+1))
   events.extend((x,a,stage) for x in range(z,z+t));z+=t
 u=sum(t=='L' for x,a,t in events)
 assert len(U)==h+j-u and len(L)==h-u and min(U)>=1 and max(U)<=2*n
 assert E>=-j*j,(n,h,j,P,E)
 assert len(set(U))==len(U) and set(U)<=set(range(n-h+1,n+j+1))
 assert len(set(L))==len(L) and set(L)<=set(range(1,j+1))
 S=set(range(n-h+1,n+j+1))-set(U)
 D=set(range(1,j+1))-set(L)
 assert len(S)==u and len(D)==j-h+u
 assert S=={n-2*a+1+x for x,a,t in events if t=='L'}
 mu2=2*E+comb(j,2)+sum(L)-sum(m-1 for m in U)
 expected=-n*(h+j)-j*(j-1)+sum(2*(a-1)+n if t=='L' else 3*a-1 if t=='U1' else 3*(a-1) for x,a,t in events)
 assert mu2==expected,(n,h,j,P,mu2,expected)
 return 1

def dense():
 count=0
 for n in range(1,24):
  for m in range((2*n+2)//3,n):
   k=n-m;jm=k*(2*n-k+1)//2;l=k*k//4
   R=F(8*n,25) if n>=10 else F(n,3) if n>=3 else F(3*n,8)
   A0=F(n*m*(m+1),2)+F(m*(m+1)*(m-1),6)
   for D in range(17,m*k+1):
    U=min(D,jm-D,(jm-l)//2);w=D+2*U-3
    if w<=0:continue
    x=F(D,k)
    g=min(n*n,n*n+n+F(1,6)-(n+F(1,2))*x+x*x/3)
    v=A0+F(n*D,2)-w*(1+R)
    assert v>=0 and v*v>=D*g*w,(n,m,D)
    count+=1
 return count

if __name__=='__main__':
 cnt=0
 for n in range(1,8):
  for h in range(1,n+1):
   for j in range(h,n+1):
    for P in paths(h,j):cnt+=check(n,h,j,P)
 print('exhaustive',cnt)
 rng=Random(34)
 for _ in range(10000):
  n=rng.randrange(1,301);h=rng.randrange(1,n+1);j=rng.randrange(h,n+1);i=h;P=[]
  for a in range(h,0,-1):
   l=rng.randrange(min(1,j-i)+1);u=rng.randrange(j-i-l+1);v=rng.randrange(j-i-l-u+1) if a>1 else j-i-l-u
   P.append((i,l,u,v));i+=l+u+v
  check(n,h,j,P)
 print('random',10000)
 print('dense scalar inequalities',dense())
