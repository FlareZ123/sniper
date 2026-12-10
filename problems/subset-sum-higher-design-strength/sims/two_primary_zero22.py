#!/usr/bin/env python3
"""Exact diagnostics for two elementary primary complement zero theorem.
General vector identities, low quotients, convex hinge, scalar finite corner.
"""
from fractions import Fraction
from math import comb,gcd
from random import Random
from itertools import product
from elementary_complement22 import triangle,interval_count
from zero_complement22 import C

def raw(d,N,e,k,X,y,flt=lambda i:True):
 return sum((-1)**j*C(N//e,j)*sum(interval_count(d,k-d*e*j,X,y,i)
            for i in range(1,k-d*e*j+1) if i%d and flt(i))
            for j in range(k//(d*e)+1))
def shape(d,N,e,k):
 K,t=divmod(k,d);J=K//e;M=N//e;U=(-1)**J*C(M-1,J)
 T=K-Fraction(N*J,M-1) if M>1 else K
 return U,T

def vector_tests():
 rng=Random(221210);n=low=0
 for d,p,q,R,S in [(3,5,7,1,1),(11,5,7,1,1),(37,5,7,1,1),(59,5,7,1,1),(7,5,11,1,1),(3,7,11,1,1),(5,7,13,1,1),(3,5,7,2,1),(11,5,7,1,2)]:
  E=p*q;Np=p**R;Nq=q**S;N=Np*Nq
  ce={1:1,p:Np-1,q:Nq-1,E:(Np-1)*(Nq-1)}
  for k in sorted({p,E,d,2*d-1,2*d,3*d-1,*[rng.randint(2,min((d*N-3)//2,220)) for _ in range(12)]}):
   if not 2<=k<=(d*N-3)//2:continue
   K,t=divmod(k,d);J=K//E;M=N//E;k0=k-d*E*J;phi=(p-1)*(q-1)
   U,T=shape(d,N,E,k);theta=Fraction(phi*J,M-1) if M>1 else 0
   for X in sorted({0,1,d-1,(d-1)//2,rng.randrange(d)}):
    ds={e:[] for e in ce};dv=[];lows=[[],[],[]]
    for y in range(d):
     P=triangle(d,t,X,y);Q=triangle(d,d-2-t,d-1-X,y)
     Va={e:raw(d,N,e,k,X,y) for e in ce}
     for e in ce:
      Ue,Te=shape(d,N,e,k);ds[e].append(Va[e]-Ue*((Te+1)*P-Te*Q))
     VE=raw(d,N,E,k,X,y,lambda i:gcd(i,E)==1)
     Vp=raw(d,N,p,k,X,y,lambda i:i%p!=0)+(Nq-1)*raw(d,N,E,k,X,y,lambda i:i%p!=0 and i%q==0)
     Vq=raw(d,N,q,k,X,y,lambda i:i%q!=0)+(Np-1)*raw(d,N,E,k,X,y,lambda i:i%q!=0 and i%p==0)
     V0=Va[1]+(Np-1)*raw(d,N,p,k,X,y,lambda i:i%p==0)+(Nq-1)*raw(d,N,q,k,X,y,lambda i:i%q==0)+ce[E]*raw(d,N,E,k,X,y,lambda i:i%E==0)
     assert V0+ce[p]*Vp+ce[q]*Vq+ce[E]*VE==sum(ce[e]*Va[e] for e in ce)
     Wstar=sum((X-i*y)%d <= (k-i)%d for i in range(1,k0+1) if gcd(i,d*E)==1)
     dv.append(VE-U*(Wstar-theta*(P-Q)))
     if K<=2:
      Wp=raw(d,N,E,k,X,y,lambda i:i%p==0 and i%q!=0)
      Wq=raw(d,N,E,k,X,y,lambda i:i%q==0 and i%p!=0)
      Wpq=raw(d,N,E,k,X,y,lambda i:i%E==0)
      assert Vp-VE==Nq*Wq and Vq-VE==Np*Wp
      lows[0].append(V0-VE-Np*Wp-Nq*Wq-N*Wpq-(Va[1]-Va[E]))
      if K==0:want=0
      elif K==1:want=-N*P
      else:want=-N*(2*P-Q)+C(N,2)*P
      lows[1].append(Va[1]-Va[E]-want)
    assert all(len(set(v))==1 for v in ds.values()) and len(set(dv))==1
    if K<=2:assert all(len(set(v))<=1 for v in lows);low+=1
    n+=1
 return n,low

def hinge(S,u):return sum(max(0,u-i) for i in S)
def hinge_checks():
 primes=[5,7,11,13,17,19,23,29,31,37,41,43,47];count=0
 for i,p in enumerate(primes):
  for q in primes[i+1:]:
   E=p*q;U=[i for i in range(1,E) if gcd(i,E)==1];P=list(range(p,E,p));Q=list(range(q,E,q))
   for u in range(2,E-1):
    a,b=divmod(u,q);hq=a*u-q*a*(a+1)//2
    c,z=divmod(u,p);hp=c*u-p*c*(c+1)//2
    F=u*(u-1)//2;hu=F-hp-hq
    assert F*(p-1)>hq*(E-1) and F*(q-1)>hp*(E-1)
    assert hu*(p-1)>hq*len(U) and hu*(q-1)>hp*len(U)
    assert (p-1)*u*(u-1)-(E-1)*(2*a*u-q*a*(a+1))==(p-1)*b*(b-1)+(q-1)*a*(q*(p-a)-2*b)
    count+=1
 return count

def scalar(n,e,k,S):
 m=n//e;return sum((-1)**q*((s0+1)*C(m-2,q)-e*C(m-3,q-1)) for s in S for q,s0 in [divmod(k-s,e)])
def margins():
 assert 4*C(29,9)>9*11**6
 assert 15*11**6>13**6
 assert 12*C(65,5)>77**3*140
 vals=[]
 for k in range(35,52):
  if k%3==2:
   a=scalar(105,5,k,range(1,5));b=scalar(105,35,k,range(7,35,7));v=a+6*b
   assert v;vals.append(v)
 return vals

def literal():
 d,p,q=3,5,7;n=d*p*q;mod=[d,p,q];pts=list(product(*(range(t) for t in mod)));idx={x:i for i,x in enumerate(pts)};cap=(n-3)//2
 sub=[[idx[tuple((a-b)%m for a,b,m in zip(t,x,mod))] for t in pts] for x in pts]
 holes={idx[(0,0,0)],idx[(1,0,0)]};allowed=[i for i in range(n) if i not in holes];dp=[[0]*n for _ in range(cap+1)];dp[0][0]=1
 for num,x in enumerate(allowed):
  for k in range(min(num+1,cap),0,-1):
   row=dp[k];prev=dp[k-1]
   for t,tx in enumerate(sub[x]):row[t]+=prev[tx]
 profiles=central=0
 for k in range(2,cap+1):
  for X in range(d):
   t=idx[(X,0,0)];vals=[]
   for x in range(n):
    tx=t;val=0
    for i in range(1,k+1):tx=sub[x][tx];val+=(-1)**(i-1)*dp[k-i][tx]
    vals.append(val)
   assert len({vals[x] for x in allowed})>1
   profiles+=1
   if k>=35 and k%d==d-1 and X==1:
    pp=(-1)**(k-1)*sum(vals[idx[(y,0,z)]]-vals[idx[(y,1,z)]] for y in range(d) for z in range(q))
    pe=(-1)**(k-1)*sum(vals[idx[(y,0,0)]]-vals[idx[(y,1,0)]]-vals[idx[(y,0,1)]]+vals[idx[(y,1,1)]] for y in range(d))
    assert pp==scalar(n,p,k,range(1,p))+(q-1)*scalar(n,p*q,k,range(q,p*q,q))
    assert pe==scalar(n,p*q,k,[i for i in range(1,p*q) if gcd(i,p*q)==1])
    central+=1
 return profiles,central

if __name__=='__main__':
 print('vector profiles,low quotients',vector_tests(),flush=True)
 print('hinge comparisons',hinge_checks(),flush=True)
 print('six finite corners',margins(),flush=True)
 print('literal profiles,central Fourier comparisons',literal(),flush=True)
