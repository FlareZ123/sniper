#!/usr/bin/env python3
"""Exact r=18 certificate; Python 3 standard library only. See companion proof."""
from fractions import Fraction as F
from itertools import product
from math import comb,isqrt
R=18; U=72
C=lambda n,k:comb(n,k) if 0<=k<=n else 0
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
P=[p for p in range(2,914) if prime(p)]
def smooth(m):
 h=m
 for p in P:
  if p>R:break
  while h%p==0:h//=p
 return m//h
def beta(m,k):
 return F(4*k,m)+sum(F(4**d*C(m,2*d-R)*C(m-2*d,k-d),C(2*d,2*d-R)*C(m,k)) for d in range(R//2+1,k+1))
def roots2(m):
 out=[]
 for b in range(m//2+1):
  x=m-2*b;a,c=1,x
  for k in range(1,R):a,c=c,x*c-k*(m-k+1)*a
  if c==0:out.append(b)
 return out
def order(g,p):
 return next(k for k in range(1,p) if pow(g,k,p)==1)
def resonance(m):
 for p in P:
  if p>m:break
  if p<=R or m%p!=1:continue
  c=m//p
  if not 1<=c<=min(p-2,R//2):continue
  L=order(R*pow(R-1,-1,p)%p,p);d=(p-1)//L
  if L>=3 and (d==1 or (L>=d>=2 and 2*(d-1)*m<d*L*(L-d+1))):return p

def roots3(m):
 p=31;w=5;assert prime(p) and pow(w,3,p)==1 and w!=1
 inv=[0]+[pow(i,-1,p) for i in range(1,R+1)];cache={};out=[]
 def ok(a,b,c):
  key=(a%p,b%p,c%p)
  if key not in cache:
   ps=[m%p,(a+b*w+c*w*w)%p,(a+b*w*w+c*w)%p];yes=True
   for _ in range(2):
    e=[1]
    for k in range(1,R+1):e.append(sum((-1)**(j-1)*ps[j%3]*e[k-j] for j in range(1,k+1))*inv[k]%p)
    if e[R]:yes=False;break
    ps[1],ps[2]=ps[2],ps[1]
   cache[key]=yes
  return cache[key]
 for c in range(m//3+1):
  for b in range(c,(m-c)//2+1):
   a=m-b-c
   if not ok(a,b,c):continue
   res=[0,0,0]
   for l in range(R//3+1):
    for j in range(R-3*l+1):res[j%3]+=C(c,l)*C(a-c,R-3*l-j)*C(b-c,j)
   if len(set(res))==1:out.append((a,b,c))
 return out

def base(ns,m,q,M):
 # P_a * (1+z^q)^((m-sum(a))/q), truncated in z and cyclic in X.
 assert sum(ns)<=m and (m-sum(ns))%q==0
 B=(m-sum(ns))//q
 A=[[0]*q for _ in range(R+1)];A[0][0]=1
 for i,n in enumerate(ns):
  E=[[0]*q for _ in range(R+1)];bs=[C(n,j)%M for j in range(min(n,R)+1)]
  for l,a in enumerate(A):
   if any(a):
    for j,b in enumerate(bs[:R+1-l]):
     if b:
      for x,ax in enumerate(a):E[l+j][(x+i*j)%q]+=ax*b
  A=[[x%M for x in a] for a in E]
 E=[[0]*q for _ in range(R+1)]
 for i in range(R+1):
  for j in range(i//q+1):
   for x in range(q):E[i][x]+=C(B,j)*A[i-j*q][x]
 return [[x%M for x in a] for a in E]
def correction(A,i,q):
 out=[0]*q
 for j in range(1,min(q-1,R)+1):
  b=C(q,j)//q
  for h in range((R-j)//q+1):
   for x,a in enumerate(A[R-j-q*h]):out[(x+i*j)%q]+=(-1)**h*b*a
 return [x%q for x in out]
def canon(ns,q):
 return min(tuple(ns[(a*i+b)%q] for i in range(q)) for a in range(1,q) for b in range(q))
def digits(q,B):
 for a in product(range(q),repeat=q-1):
  v=a+((B-sum(a))%q,)
  if sum(v)<=B:yield v

def marginal(m,q):
 assert prime(q) and q%2 and C(m,R)%q==0
 N=C(m,R);D=q
 cand={a for a in digits(q,m) if a==canon(a,q) and base(a,m,q,q)[R]==[N//q%q]*q}
 sizes=[len(cand)]
 while D<=m and cand:
  M=D*q;new=set()
  for a in cand:
   B=(m-sum(a))//D;assert B>=0 and (m-sum(a))%D==0
   A=base(a,m,q,M);target=N//q%M
   assert all((target-v)%D==0 for v in A[R])
   rhs=[((target-v)//D)%q for v in A[R]]
   corr=[correction(A,i,q) for i in range(q)]
   for b in digits(q,B):
    if all(sum(b[i]*corr[i][x] for i in range(q))%q==rhs[x] for x in range(q)):
     v=tuple(x+D*y for x,y in zip(a,b));new.add(canon(v,q))
  cand=new;D=M;sizes.append(len(cand))
 out=sorted(a for a in cand if sum(a)==m and base(a,m,q,N+1)[R]==[N//q]*q)
 print('digit marginal',m,q,sizes,out)
 return out

def lam(j,k,p):return sum((-1)**l*C(j,l)*pow(R-l,k-1,p) for l in range(j+1))%p
def sparse(m,p,q,support):
 N=C(m,R);c,j=divmod(m,p);K=support+j-1
 assert prime(p) and prime(q) and p>R and q!=p and N%p==N%q==0 and N%p**2!=0
 assert 1<=c<p and 0<j<R and K<p-1
 assert all(lam(j,k,p) for k in range(j+1,K+1))
 return K

def balanced(m,p,q):
 assert m%q==0 and R%q
 K=sparse(m,p,q,m//q)
 assert all(sum((-1)**l*C(m//q,l)*pow(R-l*q,k-1,p) for l in range(R//q+1))%p for k in range(1,p))
 print('balanced sparse',m,p,q,K)

def power_balanced(m,q):
 a=m;k=0
 while a%q==0:a//=q;k+=1
 assert prime(q) and q%2 and k>=2 and R<q**k and R%q and a<q
 N=C(m,R);assert N%q**k==0 and N%q**(k+1)!=0
 # Cross-check prior Agent18 Theorem A's sufficient condition.
 assert C(m//q-1,R//q)%q!=0
 print('prime-power balanced',m,q,k,a)

def reflect(m,p,q):
 assert m%q==1 and R%q==(q+1)//2 and q%2
 K=sparse(m,p,q,(m+m//q+1)//2)
 for k in range(1,p):
  A,B=[sum((-1)**(h-1)*C(m//q,(R-b-h)//q)*pow(h,k-1,p) for h in range(1,R-b+1) if (R-b-h)%q==0) for b in range(2)]
  assert (A-B)%p
 print('reflection sparse',m,p,q,K)

def rank(T,q):
 T=[row[:] for row in T];n=len(T);rk=0
 for j in range(len(T[0])):
  pivot=next((i for i in range(rk,n) if T[i][j]%q),None)
  if pivot is None:continue
  T[rk],T[pivot]=T[pivot],T[rk];iv=pow(T[rk][j],-1,q);T[rk]=[x*iv%q for x in T[rk]]
  for i in range(rk+1,n):
   t=T[i][j]%q
   if t:T[i]=[(x-t*y)%q for x,y in zip(T[i],T[rk])]
  rk+=1
 return rk

def incidence55():
 m,p,q=55,53,7;N=C(m,R);j=m-p
 assert prime(p) and prime(q) and N%p==N%q==0 and N%p**2!=0 and 1+j<p
 assert all(lam(j,k,p) for k in range(j+1,p)) and 2*j*m<p*(p-j)
 for es in ((0,0),(0,1)):
  e=len(set(es));T=[[0]*p for _ in range(p)]
  for U in range(1<<j):
   k=U.bit_count();s=sum(es[i] for i in range(j) if U>>i&1)
   for x in range(p):T[((R-k)*x+s)%p][x]+=(-1)**k
  assert q*C(p-e,R)>N and rank(T,q)==p-e-1
  print('incidence',m,p,q,es,p-e-1)

def main():
 a=[1,U]
 for n in range(1,R):a.append((U+n)*a[-1]-2*U*n*a[-2])
 assert min(a)>0
 ms=[m for m in range(2*R,U*U+3) if all((1-beta(m,k))*C(m,k)<=C(U+k-1,k)**2 for k in range(1,R) if m>=4*k)]
 assert (len(ms),max(ms))==(878,913)
 ms=[m for m in ms if smooth(m)==m or smooth(m)>R//2 and all(smooth(m-i)==m-i for i in range(1,R))];assert len(ms)==243
 ms=[m for m in ms if C(m,R)%2 or roots2(m)];assert len(ms)==48
 res=[(m,resonance(m)) for m in ms if resonance(m)];assert len(res)==27;print('resonance',res)
 ms=[m for m in ms if not resonance(m)]
 assert ms==[36,50,51,55,91,126,154,210,243,255,286,343,351,375,378,442,507,595,630,726,891]
 rem=[]
 for m in ms:
  if C(m,R)%3==0:
   hits=roots3(m);assert hits==([(19,19,17)] if m==55 else []);print('C3',m,hits)
   if not hits:continue
  rem.append(m)
 assert rem==[50,51,55,126,154,210,343,375,507,726]
 for m,q in ((50,5),(343,7),(375,5),(507,13),(726,11)):power_balanced(m,q)
 # Agent18 cyclic uniformization Theorem A, prime q so no proper marginal obligation.
 assert 126%7==0 and C(126,R)%7==0 and R%7 and C(126//7-1,R//7)%7!=0
 assert marginal(154,5)==[]
 assert marginal(210,5)==[(42,)*5]
 assert marginal(51,5)==[(10,10,10,10,11)]
 for m,p,q in ((50,23,5),(126,61,7),(210,97,5),(343,337,7),(375,373,5),(507,491,13),(726,181,11)):balanced(m,p,q)
 reflect(51,47,5);incidence55()
 print('PASS: all m>=36 excluded for r=18')
if __name__=='__main__':main()
