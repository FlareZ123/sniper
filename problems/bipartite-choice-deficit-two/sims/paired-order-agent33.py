from fractions import Fraction as F
from functools import lru_cache
P=F(632121,10**6); q=[F(1),F(3,4),F(19,27),F(175,256)]; C=q[1]*q[3]/q[2]**2
def B(n,a,m,t,j):r=n-a;return q[2]**r*(q[3]/q[2])**(m-t-2*r)*C**j
def approx(n,a,m):return B(n,a,m,(2*max(0,m-3*a)+4)//5,(max(0,2*n-5*a)+2)//3)
assert (q[3]/q[2])**4/q[2]/C**2>1
def maxm(n,g):
 m=(3*n-1)//2
 while m>=n:
  d=F(2*m,n)
  if (1+d*sum((d-1)**i for i in range((g-1)//2)) if g%2 else 2*sum((d-1)**i for i in range(g//2)))<=n:return m
  m-=1
 return None
for g in (5,6):
 fail=[]
 for n in range(5,41,2):
  a=(3*n+7)//8
  if g==5 and n in (11,19):a=(3*n+5)//8
  m=maxm(n,g)
  if m is not None and approx(n,a,m)<P**((n-1)//2):fail.append(n)
 assert fail==([5,7,11,13,15,19,21] if g==5 else [7,13,15,21])
for n,a,m,t,j in [(15,6,22,2,1),(15,6,22,4,0),(21,8,31,4,1),(21,8,31,3,2)]:assert B(n,a,m,t,j)>=P**((n-1)//2)
for n,a,m in [(15,6,21),(15,7,22),(21,8,30),(21,9,31),(13,5,16),(13,6,18),(7,4,8)]:assert approx(n,a,m)>=P**((n-1)//2)
@lru_cache(None)
def path(b):
 if not b:return F(1)
 n=len(b)
 return max([q[x+(i>0)+(i<n-1)]*path(b[:i])*path(b[i+1:]) for i,x in enumerate(b)]+[q[b[i]+(i>0)]*q[b[i+1]+(i+2<n)]*path(b[:i])*path(b[i+2:]) for i in range(n-1)])
def types(R,g):
 L=[(1,2,0,0,q[2]),(1,3,0,0,q[3])]
 for n in range(2,R+1):
  for x,y in [(1,1),(1,2),(2,2)]:
   b=(x,)+(1,)*(n-2)+(y,);L.append((n,sum(b),n-1,b.count(1),path(b)))
  if n>=g:L.append((n,n,n,n,max(q[3]*path((1,)*(n-1)),q[2]**2*path((1,)*(n-2)))))
 return L
@lru_cache(None)
def worst(R,B,E,Smin,g):
 if R==0:return F(1) if B==E==0 and Smin<=0 else None
 if not R<=B<=3*R or not 0<=E<=R or Smin>R:return None
 vals=[]
 for n,b,e,s,v in types(R,g):
  if n<=R and b<=B and e<=E:
   f=worst(R-n,B-b,E-e,max(0,Smin-s),g)
   if f is not None:vals.append(v*f)
 return min(vals) if vals else None
for n,a,m,g,smin in [(7,3,7,5,0),(7,3,8,5,0),(13,5,17,6,3),(13,5,18,6,3)]:
 count=0
 for B_ in range(2*a,min(3*a,m-1)+1):
  z=worst(n-a,B_,m-B_,smin,g)
  if z is not None:
   count+=1;assert z>=P**((n-1)//2),(n,a,m,B_,z)
 assert count>0
print('PASS: all girth >=6 without published census; girth 5 residual core orders 11,13,19.')
