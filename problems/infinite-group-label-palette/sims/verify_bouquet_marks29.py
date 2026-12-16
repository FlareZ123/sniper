from itertools import product
from math import gcd

def bare_formula(n, marks):
 u=[i for i in range(n) if not marks>>i&1]
 return n%3==0 or (n%3==1 and bool(u)) or (n%3==2 and any((a-b)%n not in (0,1,n-1) for a in u for b in u))

checks=0
for n in range(3,12):
 masks={sum((e[i]!=e[(i+1)%n])<<i for i in range(n)) for e in product(range(3),repeat=n) if all(e[i]!=e[(i+2)%n] for i in range(n))}
 for m in list(masks):
  s=m
  while True:
   masks.add(s)
   if not s:break
   s=(s-1)&m
 for marks in range(1<<n):
  assert (marks in masks)==bare_formula(n,marks),(n,marks)
  checks+=1
print('bare',checks)

def prof(p,q):
 return gcd(*(a-b for a,b in zip(p,q)))==1

def sig_literal(n, U):
 out=set()
 for inner in product(range(3),repeat=n-2):
  e=(0,)+inner+(1,)
  if any(e[i]==e[i+2] for i in range(n-2)):continue
  if any(e[i-1]==e[i] and i not in U for i in range(1,n)):continue
  out.add((tuple((e[0]==j)+(e[1]==j) for j in range(3)),tuple((e[-2]==j)+(e[-1]==j) for j in range(3))))
 return out

def sig_dp(n,U):
 states={(None,0,None)}
 for i in range(1,n):
  nxt=set()
  for f,c,d in states:
   for e in range(3):
    if e==0 and i not in U:continue
    if d is not None and (d+e)%3==0:continue
    nxt.add((e if f is None else f,(c+e)%3,e))
  states=nxt
 return {(tuple((0==j)+(f==j) for j in range(3)),tuple(((1-d)%3==j)+(1==j) for j in range(3))) for f,c,d in states if c==1}
checks=0
for n in range(3,9):
 for mask in range(1<<(n-1)):
  U={i for i in range(1,n) if mask>>(i-1)&1}
  a,b=sig_literal(n,U),sig_dp(n,U)
  assert a==b,(n,U,a,b)
  checks+=1
print('signature',checks)

checks=0
for n in range(3,13):
 if n%3==0:
  assert sig_dp(n,set())=={((1,0,1),(0,1,1))}
 elif n%3==2:
  assert sig_dp(n,set())=={((1,1,0),(1,1,0))}
 else:
  assert sig_dp(n,set())==set()
  assert sig_dp(n,{1})=={((2,0,0),(0,1,1))}
  assert sig_dp(n,{n-1})=={((1,0,1),(0,2,0))}
  assert sig_dp(n,{1,n-1})=={((2,0,0),(0,1,1)),((1,0,1),(0,2,0)),((2,0,0),(0,2,0))}
 checks+=1
print('canonical',checks)

def divisor(d):
 return [x for x in range(1,d+1,2) if d%x==0]

def prime_factors(N):
 p=2
 while p*p<=N:
  if N%p==0:
   yield p
   while N%p==0:N//=p
  p+=1
 if N>1:yield N

def arithmetic(N,g,h):
 if g%3:return 3
 if g%5 and N>=5:return 5
 if N in (3,15):return None
 for p in prime_factors(N):
  M=N//p
  if M%p==0:return 2+(p-2)*M
  if p>=7:
   for j in (2,4,6 if p==7 else 8):
    s=2+(p-j)*M
    if gcd(g,s)==gcd(g,s-1)==1:return s
 raise AssertionError((N,g,h))
checks=0
for N in range(3,2500,4):
 for g in divisor(N):
  for h in divisor(N+1):
   s=arithmetic(N,g,h)
   if s is None:
    assert (N,g) in ((3,3),(15,15))
    assert not any(gcd(g,s)==gcd(g,s-1)==1 for s in range(1,N+1,2))
   else:
    assert 1<=s<=N and s%2==1 and gcd(g,s)==gcd(g,s-1)==1 and (gcd(h,s-1)==1 or gcd(h,s+1)==1),(N,g,h,s)
   checks+=1
print('arithmetic',checks)

def masks_for(p):
 G=[prof(p,tuple(int(j!=i) for j in range(3))) for i in range(3)]
 H=[prof(p,tuple(2*int(j==i) for j in range(3))) for i in range(3)]
 fs=[lambda i:all(G[j] for j in range(3) if j!=i),lambda i:G[i],lambda i:any(G[j] and H[j] for j in range(3) if j!=i),lambda i:any(G[j] and H[j] for j in range(3) if j!=i) or all(H[j] for j in range(3) if j!=i)]
 return [sum((1<<i) for i in range(3) if f(i)) for f in fs]

def options(m):
 out=[]
 for x in range(m+1):
  for y in range(x,m+1):
   z=2*m-x-y
   if y<=z<=m:
    p=(x,y,z); c=tuple(m-i for i in p); masks=masks_for(p)
    a={}
    for S in range(8):
     inds=tuple(i for i,mask in enumerate(masks) if mask&S==mask)
     cap=sum(c[j] for j in range(3) if S>>j&1)
     a[inds]=min(a.get(inds,m),cap)
    out.append((p,tuple((inds,cap) for inds,cap in a.items() if inds and cap<m)))
 return out

def formula(A,B,t):
 m=A+B+t
 if m==1:return B==0
 if t==0 or m%2 or A==0:return True
 if B==0 and t==1:return False
 return not any(m%(z-1)==1 and (B,t) in ((z-1,1),(z,1),(z-1,2)) for z in (4,16))

checks=0
for m in range(1,27):
 O=options(m)
 for A in range(m+1):
  for B in range(m-A+1):
   t=m-A-B
   for C in range(t+1):
    ns=(A,B,C,t-C)
    actual=any(all(sum(ns[i] for i in inds)<=cap for inds,cap in a) for p,a in O)
    assert actual==formula(A,B,t),(ns,actual,formula(A,B,t))
    checks+=1
print('all canonical bouquet types',checks)
checks=0
for m in range(2,141):
 O=options(m)
 for B in range(m+1):
  for t in (1,2):
   A=m-B-t
   if A<0:continue
   for C in (0,t):
    ns=(A,B,C,t-C)
    actual=any(all(sum(ns[i] for i in inds)<=cap for inds,cap in a) for p,a in O)
    assert actual==formula(A,B,t),(ns,actual,formula(A,B,t))
    checks+=1
print('small exceptional intervals',checks)
