#!/usr/bin/env python3
"""Exact r=25 arithmetic using the cited author-level analytic lemmas.
Adapted from Agent70 r26 finite sieve with exact special marginal gates.
"""
from math import comb,isqrt,gcd
R=25
P=[p for p in range(2,71*R) if all(p%d for d in range(2,isqrt(p)+1))]
def smooth(m):
 h=m
 for p in P:
  if p>R:break
  while h%p==0:h//=p
 return m//h
def parity_roots(m):
 out=[]
 for b in range(m//2+1):
  x=m-2*b;a,u=1,x
  for k in range(1,R):a,u=u,x*u-k*(m-k+1)*a
  if u==0:out.append(b)
 return out
def parity(m):return bool(parity_roots(m))
def valuation(n,p):
 v=0
 while n%p==0:n//=p;v+=1
 return v
def aug(m,N):
 for p in P:
  if p>m:break
  if N%p:continue
  v=valuation(N,p)
  j=next(j for j in range(R+1) if comb(m-j,R-j)%p)
  if j>=p**v:return False
 return True
def order(g,p):
 x=g;n=1
 while x!=1:x=x*g%p;n+=1
 return n
def resonance(m):
 for p in P:
  if p>m:break
  if p<=R or m%p!=1:continue
  c=m//p
  if not 1<=c<=min(p-2,R//2):continue
  L=order(R*pow(R-1,-1,p)%p,p);d=(p-1)//L
  if L>=3 and (d==1 or (L>=d>=2 and 2*(d-1)*m<d*L*(L-d+1))):return False
 return True
def common(m,N):
 for p in P:
  if m%p or R%p or N%p:continue
  s=min(valuation(m,p),valuation(R,p));e=valuation(N,p)
  if p**e>2 and p**e-1<=p**s:return False
 return True
def first(m,p,d):
 return next((k for k in range(1,p) if sum((-1)**l*comb(m//d,l)*pow(R-l*d,k-1,p) for l in range(R//d+1))%p==0),p)
def scalar(m,p):
 j=m%p
 return next((k for k in range(j+1,p-1) if sum((-1)**l*comb(j,l)*pow(R-l,k-1,p) for l in range(j+1))%p==0),p-1)
def witnesses(m,extra_t=()):
 N=comb(m,R);ts=[t for t in range(2,gcd(m,N)+1) if m%t==N%t==0 and gcd(R,t)==1];ts.reverse()
 for t in ts:
  M=m//t;ds=[d for d in range(2,t+1) if t%d==0]
  if t not in extra_t and not all(any(d%l==0 and comb(m//d-1,R//d)%l for l in P if l<=d) for d in ds):continue
  for p in P:
   if p>m:break
   if p<=R or N%p or N%(p*p)==0 or t%p==0:continue
   c,j=divmod(m,p)
   if not (1<=c<p and 1<=j<R):continue
   A=scalar(m,p); B=min(first(m,p,d) for d in ds)
   if B!=p and not (M<p and B>M):continue
   K=M+j-1
   if M<p and K<p-1 and A>K:return (p,t,'sparse',A,B)
   if A==p-1 and c+j<p and (j==1 or 2*j*m<t*p*(p-j)) and t*(p-j)*(c*pow(t,-1,p)%p)>m:return(p,t,'weighted',A,B)
 return None
def c3_balance():
 m=63; N=comb(m,R); assert N%3==0
 C=[[comb(n,k) if k<=n else 0 for k in range(R+1)] for n in range(m+1)]
 count=0;sol=[]
 for a in range(m+1):
  for b in range(a,m-a+1):
   c=m-a-b
   if c<b:continue
   count+=1; E=[0]*3
   for i in range(min(a,R)+1):
    for j in range(max(0,R-i-c),min(b,R-i)+1):
     k=R-i-j;E[(j+2*k)%3]+=C[a][i]*C[b][j]*C[c][k]
   if E==[N//3]*3:sol.append((a,b,c))
 assert count==363 and sol==[(21,21,21)]
 print('C3 exact balance',count,sol)
def main():
 counts=[0]*6;can=[];common_out=[]
 for m in range(2*R,71*R):
  counts[0]+=1;N=comb(m,R);d=smooth(m)
  if d<m and (d<=R//2 or any(smooth(m-j)!=m-j for j in range(1,R))):continue
  counts[1]+=1
  if N%2==0 and not parity(m):continue
  counts[2]+=1
  if not aug(m,N):continue
  counts[3]+=1
  if not resonance(m):continue
  counts[4]+=1
  if not common(m,N):common_out.append(m);continue
  counts[5]+=1;can.append(m)
 assert counts==[1725,482,360,160,67,66] and common_out==[1625]
 print('arithmetic',counts,'common-prime exclusion',common_out)
 special=[]
 for m in can:
  w=witnesses(m)
  if w is None:
   special.append(m)
   if m==63:
    c3_balance();w=witnesses(m,[3])
    assert w==(47,3,'sparse',40,38)
   else:
    assert m in (56,100,120,1680) and comb(m,R)%2==0
    assert parity_roots(m)==[m//2]
    w=witnesses(m,[2]);assert w and w[1]==2
  assert w is not None
  print('mixed exclusion',m,*w,flush=True)
 assert special==[56,63,100,120,1680]
 print('PASS: all effective radius 25 sizes excluded')
if __name__=='__main__':main()
