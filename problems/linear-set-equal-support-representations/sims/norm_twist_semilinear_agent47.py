"""Exact arithmetic semilinear orbit formulas and small-field diagnostics."""
from math import gcd,lcm
from collections import Counter
from itertools import product

def divisors(n):return [d for d in range(1,n+1) if n%d==0]
def phi(n):return sum(gcd(i,n)==1 for i in range(1,n+1))
def pref(q,r,s):return [sum(q**((s*j)%r) for j in range(k)) for k in range(2,r)]
def Pg(d,Q):return (Q**d-1)//(Q-1)
def norm_counts(p,e,r,n):
 q=p**e;Q=q**r;h=Pg(r,q);M=q**n-1;L=M//h
 Ss=[s for s in range(1,r) if gcd(s,r)==1 and s<r-s]
 Z=0;N=0
 for i in range(e*n):
  a=p**i; A=gcd(L,a-1);B=gcd(q-1,a-1)
  Z+=A-B+gcd(L,a+1)-gcd(q-1,a+1)
  g=gcd(e*r,i);R=p**g;ell=e*r//g
  D=A//gcd(A,(pow(p,i*ell)-1)//h)
  for s in Ss:
   ex=pref(q,r,s)
   N+=(A//D)*sum(phi(d)*sum(Pg(b,R) for b in Counter(x%d for x in ex).values()) for d in divisors(D))-B*Pg(r-2,R)
 assert Z%(2*e*n)==N%(e*n)==0
 return Z//(2*e*n),N//(e*n)

def orbit_count(items,actions):
 seen=set();count=0
 for x in items:
  if x in seen:continue
  count+=1;todo=[x];seen.add(x)
  while todo:
   z=todo.pop()
   for f in actions:
    w=f(z)
    if w not in seen:seen.add(w);todo.append(w)
 return count,len(seen)
def norm_check(p,e,r,n):
 q=p**e;Q=q**r;h=Pg(r,q);M=q**n-1;L=M//h;B=M//(Q-1)
 js=[j for j in range(L) if j%B];Ss=[s for s in range(1,r) if gcd(s,r)==1 and s<r-s]
 z,zn=orbit_count(js,[lambda j:p*j%L,lambda j:-j%L]);assert zn==len(js)
 m=r-2
 tags=[]
 for k in range(m):
  tags.extend(((-1,)*k+(0,)+tail) for tail in product(range(-1,Q-1),repeat=m-k-1))
 def action(item):
  j,s,c=item; j1=p*j%L;assert (p*j-j1)%B==0
  a=(p*j-j1)//B; ex=pref(q,r,s)
  v=[-1 if x==-1 else (p*x-a*f)%(Q-1) for x,f in zip(c,ex)]
  first=next(x for x in v if x!=-1)
  return j1,s,tuple(-1 if x==-1 else (x-first)%(Q-1) for x in v)
 nn,nt=orbit_count(((j,s,c) for j in js for s in Ss for c in tags),[action]);assert nt==len(js)*len(Ss)*len(tags)
 assert (z,nn)==norm_counts(p,e,r,n)
 print('norm',p,e,r,n,'marked parameter count',len(js),'nonzero tags',nt,'semilinear zero/nonzero',z,nn,flush=True)

def congr(a,b,m):
 g=gcd(a,m)
 if b%g:return None
 m//=g
 return (0,1) if m==1 else ((b//g)*pow(a//g,-1,m)%m,m)
def count_crt(L,cs):
 a=0;m=1
 for c in cs:
  if c is None:return 0
  b,n=c;g=gcd(m,n)
  if (b-a)%g:return 0
  k=0 if n//g==1 else ((b-a)//g)*pow(m//g,-1,n//g)%(n//g)
  a=(a+m*k)%lcm(m,n);m=lcm(m,n)
 assert L%m==0
 return L//m

def twist_fixed(q,n,a,C=1):
 Q=q**3;h=Pg(3,q);M=q**n-1;L=M//h;m=q-1;B=L//m
 g=M//(q**6-1) if n%6==0 else None
 total=0
 for t in range(1,m):
  tag=congr(q+1,-q*B*t,C)
  for rhs,cond in [(0,(a-1)*t%m==0),(B*t,(a+1)*t%m==0)]:
   if not cond:continue
   cs=[congr(a-1,rhs,L),tag];E=(0,B)
   count=count_crt(L,cs)-count_crt(L,cs+[E])
   if g is not None:
    X=((-g*t)%(g*m),g*m)
    count-=count_crt(L,cs+[X])-count_crt(L,cs+[X,E])
   total+=count
 assert total%2==0
 return total//2

def twist_counts(p,e,n):
 q=p**e;M=q**n-1;h=Pg(3,q);L=M//h
 Z=N=0
 for i in range(e*n):
  a=p**i;Z+=twist_fixed(q,n,a)
  if n==6:Z+=twist_fixed(q,n,-a)
  C=gcd(L,M//gcd(M,a-1));d=gcd(h,a-1)
  N+=d*twist_fixed(q,n,a,C)
 assert Z%(e*n*(2 if n==6 else 1))==N%(e*n)==0
 return Z//(e*n*(2 if n==6 else 1)),N//(e*n)

def twist_pairs(q,n):
 h=Pg(3,q);M=q**n-1;L=M//h;m=q-1;B=L//m;g=M//(q**6-1) if n%6==0 else None
 pairs=[]
 for j0 in range(1,B):
  for a in range(m):
   for b in range(a+1,m):
    j=j0+B*a;k=j0+B*b
    if g is not None and j%g==0 and ((k-j)//B+j//g)%m==0:continue
    pairs.append((j,k))
 return pairs

def twist_check(p,e,n):
 q=p**e;M=q**n-1;h=Pg(3,q);L=M//h;Q=q**3
 pairs=twist_pairs(q,n)
 def action(a):return lambda pair:tuple(sorted((a*pair[0]%L,a*pair[1]%L)))
 acts=[action(p)]+([action(-Q)] if n==6 else [])
 z,c=orbit_count(pairs,acts);assert c==len(pairs)
 def tags(item):
  j,k,l=item;j1,k1=action(p)((j,k));return j1,k1,p*l%M
 items=((j,k,(-j-q*k)%L+L*t) for j,k in pairs for t in range(h))
 v,ct=orbit_count(items,[tags]);assert ct==len(pairs)*h
 assert (z,v)==twist_counts(p,e,n)
 for i in range(e*n):
  a=p**i
  for b in [a,-a] if n==6 else [a]:
   assert twist_fixed(q,n,b)==sum(action(b)(x)==x for x in pairs)
  C=gcd(L,M//gcd(M,a-1));d=gcd(h,a-1)
  actual=sum(sum((a-1)*((-j-q*k)%L+L*t)%M==0 for t in range(h)) for j,k in pairs if action(a)((j,k))==(j,k))
  assert actual==d*twist_fixed(q,n,a,C)
 if n==6:
  fixed=sum(action(-Q)(x)==x for x in pairs)
  assert fixed==((Q-1)//2 if q%2 else 0)
  unmarked=(len(pairs)+fixed)//2
 else:fixed=0;unmarked=len(pairs)
 print('twist',p,e,n,'marked zero/nonzero',len(pairs),len(pairs)*h,'PGL zero fixed/unmarked',fixed,unmarked,'semilinear zero/nonzero',z,v,flush=True)

if __name__=='__main__':
 for x in [(2,1,3,6),(3,1,3,6),(2,2,3,6),(2,1,3,9),(2,1,4,8),(3,1,4,8),(2,1,5,10),(2,1,4,12)]:norm_check(*x)
 for x in [(2,1,6),(3,1,6),(2,2,6),(5,1,6),(3,1,9),(3,1,12)]:twist_check(*x)
