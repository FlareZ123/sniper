"""Exact diagnostics for periodic-gaps-agent20.md; Python 3 standard library."""
from itertools import product
from math import gcd,isqrt

def data(g):
 p=len(g);D=sum(g);b=[0]
 for x in g[:-1]:b.append(b[-1]+x)
 e=[p*x-D*i for i,x in enumerate(b)]
 return p,D,b,e

def esum(e,i,r):
 q,t=divmod(r,len(e));return q*sum(e)+sum(e[(i+j)%len(e)] for j in range(t))

def admissible(g,a,h):
 p,D,b,e=data(g)
 for i,j,r in product(range(p),repeat=3):
  num=h*p*a+esum(e,j,r+h)-esum(e,i,r)+D*(h*(h-1)//2+h*j)
  if num%D:continue
  C=num//D;k=(i-j-h)%p
  for R in range(r,h*p,p):
   z=C-R*k
   if z%p==0 and z//p%gcd(R,h)==0:
    for K in range(k,h*p,p):
     if (R*K-C)%(h*p)==0:return i,j,r,R,K,C
    raise AssertionError('linear congruence check')
 return None

def hmin(g,a):
 p,D,*_=data(g)
 for h in range(1,p*D+1):
  w=admissible(g,a,h)
  if w:return h,w
 raise AssertionError('termination')

def collision(g,a):
 p,D,*_=data(g);h,(i,j,r0,R,K,C)=hmin(g,a);m=h*p
 if C<=0:return None
 L=2*isqrt(C)+2+2*m
 L+=(R+K-L)%m
 r=R or m
 while r<=L//2 and r*(L-r)<C:r+=m
 assert r<=L//2
 k=L-r;y=(r*k-C)//m
 assert y>=0 and r*k-C==m*y
 u=p*y+j;t=u+h+k
 def term(n):q,z=divmod(n,p);return a+q*D+sum(g[:z])
 assert sum(term(n) for n in range(u,u+r+h))==sum(term(n) for n in range(t,t+r))
 return t+r,h,u,t,r

def direct(g,a,limit):
 p=len(g);x=a;pref=[0];seen={}
 for n in range(limit):
  pref.append(pref[-1]+x)
  for i in range(n+1):
   s=pref[-1]-pref[i]
   if s in seen:return n+1,seen[s],(i,n+1)
   seen[s]=(i,n+1)
  x+=g[n%p]
 return None

def expected_k2(g,a):
 if all(x==1 for x in g):return 1
 if all(x==2 for x in g):return 2 if a%2 else 1
 if len(g)%2==0 and all(g[i]!=g[(i+1)%len(g)] for i in range(len(g))) and ((a%3,g[0]) in [(1,1),(2,2)]):return 2
 return 1

def periodic_check():
 tests=0;directs=0;witnesses=0
 for p in range(1,9):
  for g in product((1,2),repeat=p):
   for a in range(1,sum(g)+1):
    h,w=hmin(g,a);assert h==expected_k2(g,a),(g,a,h,w);tests+=1
    if p<=5:
     A=a+1000*sum(g)
     upper=collision(g,A);assert upper and upper[1]==h;witnesses+=1
     if p<=3:
      z=direct(g,A,upper[0]);assert z and z[0]<=upper[0];directs+=1
 print('K2 residue classes',tests,'constructive witnesses',witnesses,'direct first collisions',directs)
 tests=0
 for p in range(1,5):
  for g in product((1,2,3),repeat=p):
   for a in range(1,sum(g)+1):
    h,w=hmin(g,a);A=a+100*sum(g);v=collision(g,A)
    assert v and v[1]==h;tests+=1
 print('K3 constructive witnesses',tests)

def prefix_terms(a,m,N):
 L=m+2
 return [a+2*i-3+(3 if i==0 else 2 if i<L-1 else 1 if i==L-1 else 0) for i in range(N)]

def largest_prime(n):
 q=1;d=2
 while d*d<=n:
  while n%d==0:n//=d;q=d
  d+=1
 return max(q,n)

def prefix_check():
 count=0
 for a in range(2,42,2):
  for m in range(1,11):
   L=m+2;N=60;x=prefix_terms(a,m,N);P=[0]
   for z in x:P.append(P[-1]+z)
   assert all(y-x in (1,2) for x,y in zip(x,x[1:]))
   for u in range(L+2):
    E=0 if u>=L else 2*L if u==0 else 2*(L-1-u)+1
    for h in range(1,5):
     for r in range(max(1,L-u-h),max(1,L-u-h)+4):
      for t in range(L,L+5):
       if max(u+r+h,t+r)>N:continue
       lhs=P[t+r]-P[t]-(P[u+r+h]-P[u])
       rhs=2*r*(t-u-h)-h*(a-3)-2*h*u-h*(h-1)-E
       assert lhs==rhs;count+=1
       if h==1:assert (lhs%2==0)==(1<=u<L)
 cases=0
 for a in list(range(200,1000,2))+list(range(1000,10001,100)):
  n=a//2;N=2+isqrt(4*(a-3))
  for m in range(1,50):
   L=m+2
   if 2*N*L>=a:break
   if largest_prime(n+m)<=N:continue
   x=prefix_terms(a,m,N-1);s=set();P=[0]
   for z in x:
    P.append(P[-1]+z)
    for t in range(len(P)-1):
     v=P[-1]-P[t];assert v not in s,(a,m,v);s.add(v)
   cases+=1;break
 print('prefix identity checks',count,'explicit certified prefixes',cases)

if __name__=='__main__':
 periodic_check()
 prefix_check()
