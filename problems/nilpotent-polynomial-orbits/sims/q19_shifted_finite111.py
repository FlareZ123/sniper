#!/usr/bin/env python3
"""Exact shifted-root CRT finite checker for quotient 19; LLL is an untrusted generator."""
import sys,time
from math import gcd,isqrt,log2,prod
from fractions import Fraction as F
from functools import lru_cache
import repunit_q15_agent106 as num
from repunit_finite13 import R,coprime_part,bounds,check,primitive,evalmod,poly_pow
from sympy import integer_nthroot,jacobi_symbol,factorint,sqrt_mod,Poly,Symbol,QQ
if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(0)
@lru_cache(None)
def prime(p):
 if p==2:return True
 if p<2 or p%2==0:return False
 fs=factorint(p-1)
 if prod(int(q)**e for q,e in fs.items())!=p-1:return False
 if not all(prime(int(q)) for q in fs):return False
 for q in fs:
  if not any(pow(a,p-1,p)==1 and gcd(pow(a,(p-1)//int(q),p)-1,p)==1 for a in range(2,min(p,1000))):return False
 return True

def roots_q(a,lim=10000,cap=32):
 q=abs(a-1);M=abs(R(a,18));Q=1;roots=[0];rem=q
 fs={int(p):int(e) for p,e in factorint(q,limit=lim).items() if p<2**64 and p>2 and prime(int(p))}
 for p,e in sorted(fs.items(),key=lambda pe:pe[0]**pe[1],reverse=True):
  if M%p==0:continue
  pe=p**e
  if rem%pe or rem//pe%p==0:continue
  if p==73:
   if e>1:return 1,[]
   rr=[37]
  else:
   z=sqrt_mod(73,p)
   if z is None:
    assert pow(73,(p-1)//2,p)==p-1
    return 1,[]
   z=int(z);assert z*z%p==73%p and z%p
   rr=[(1+z)*pow(2,-1,p)%p,(1-z)*pow(2,-1,p)%p]
   mm=p
   for _ in range(1,e):
    rr=[r+mm*((-(r*r-r-18)//mm)*pow(2*r-1,-1,p)%p) for r in rr];mm*=p
   assert mm==pe and len(set(rr))==2
  assert all((r*r-r-18)%pe==0 for r in rr)
  if len(roots)*len(rr)>cap:continue
  roots=[r+Q*((t-r)*pow(Q,-1,pe)%pe) for r in roots for t in rr]
  Q*=pe;rem//=pe
 assert q%Q==0 and gcd(Q,q//Q)==1 and gcd(Q,M)==1
 assert all((r*r-r-18)%Q==0 for r in roots)
 return Q,[r if 2*r<=Q else r-Q for r in roots]

def mul(p,q):
 out=[0]*(len(p)+len(q)-1)
 for i,a in enumerate(p):
  for j,b in enumerate(q):out[i+j]+=a*b
 return out

def parameters(a,t,Y,X,Z,shift,dmax=64):
 q=abs(a-1);n1=R(a,t);n2=abs(R(a,t-1));x=abs(a);N1=coprime_part(n1,q)
 B=x*q*Y-1;K=Y;C=x*Y-1
 assert q%shift==0 and gcd(shift,q//shift*n2*N1)==1
 q//=shift
 assert gcd(n1,n2)==1 and gcd(a,N1)==1 and gcd(a,n2)==1
 lx,lb,lk,lc,l1=map(log2,(Z,B,K,C,N1));groups=[]
 for strip in (True,False):
  Q=coprime_part(q,n2) if strip else q;M2=n2 if strip else coprime_part(n2,q);loss=n2//M2
  assert gcd(Q,N1)==gcd(Q,M2)==gcd(N1,M2)==1
  groups.append((Q,M2,loss,log2(Q),log2(M2),log2(loss)))
 for d in range(3,dmax+1):
  thresh=lx*(d-1)/2+log2(d)/2+(d-1)/4;options=[]
  for Q,M2,loss,lq,l2,ll in groups:
   hs,h=max((h*lq-lq*num.esimple(d,2,h)/d,h) for h in range((d+1)//2+1)) if Q>1 else (0,0)
   ms,m=max((m*lb-l1*num.esimple(d,1,m)/d,m) for m in range(d+1)) if N1>1 else (0,0)
   us,u,v=max((u*lk+v*lc-max(u,v)*ll-l2*(u*(u+1)+v*(v+1))/(2*d),u,v) for u in range(d+1) for v in range(d+1-u)) if M2>1 else (0,0,0)
   score=hs+ms+us-thresh
   if score>0:
    T=F(Q**h*B**m*K**u*C**v,loss**max(u,v));T=(T.numerator+T.denominator-1)//T.denominator
    options.append((score,(d,(Q,N1,M2),(h,m,u,v),T)))
  for _,plan in sorted(options,reverse=True):yield plan


def basis_shift(a,t,X,shift,r,plan):
 d,(Q,N1,M2),(h,m,u,v),T=plan
 fs=([(r*r-r-(t-1))*pow(shift*shift,-1,Q**h)%(Q**h),(2*r-1)*pow(shift,-1,Q**h)%(Q**h),1] if h else [0,0,1],[(1+a*(a-1)*r)*pow(a*(a-1)*shift,-1,N1**m)%(N1**m),1] if m else [0,1],[(a*r-1)*pow(a*shift,-1,M2**max(u,v))%(M2**max(u,v)),1] if max(u,v) else [0,1]);f2=[r*pow(shift,-1,M2**max(u,v))%(M2**max(u,v)),1] if max(u,v) else [0,1];groups=[(Q,h),(N1,m),(M2,max(u,v))]
 active=[(i,M,e,M**e) for i,(M,e) in enumerate(groups) if e];P=prod(Mh for _,_,_,Mh in active);crt=[(P//Mh)*pow(P//Mh,-1,Mh) for _,_,_,Mh in active]
 rows=[]
 for i in range(d):
  j=num.jmin(i,u,v);lc=Q**max(h-i//2,0)*N1**max(m-i,0)*M2**j
  coeff=[0]*i+[lc]+[0]*(d-i-1);res=[]
  for g,M,e,Mh in active:
   if g<2:
    deg=2 if g==0 else 1;r=min(e,i//deg);pp=[0]*(i-deg*r)+poly_pow(fs[g],r)
   else:
    U,V=max(u-j,0),max(v-j,0);pp=mul(poly_pow(f2,i-V),poly_pow(fs[2],V))
    assert i>=U+V
   assert len(pp)==i+1 and pp[-1]==1
   res.append([x*lc for x in pp])
  for k in range(i):coeff[k]=sum(p[k]*C for p,C in zip(res,crt))%P
  for k in range(i-1,-1,-1):
   z=(coeff[k]+rows[k][k]//2)//rows[k][k]
   if z:
    for l in range(k+1):coeff[l]-=z*rows[k][l]
  rows.append(coeff)
 return [[v*X**i for i,v in enumerate(row)] for row in rows]


def exclude(ps,a,Q,r,Y,X,Z):
 ps=[primitive(p) for p in ps]
 for m in (3,2,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131):
  if not any(all(evalmod(p,z,m)==0 for p in ps) for z in range(m) if m!=3 or (r+Q*z)%3):return m
 # Exact rational polynomial gcd and full rational-root enumeration.
 z=Symbol('z');g=Poly(0,z,domain=QQ)
 for p in ps:
  g=g.gcd(Poly.from_list(list(reversed(p)),z,domain=QQ))
  if g.degree()==0:return 0
 for zz in g.ground_roots():
  if zz.is_Integer and -Z<=zz<=Z:
   k=r+Q*int(zz)
   assert not(Y<=abs(k)<=X and check(a,19,k)),('COUNTEREXAMPLE',a,k)
 return 0

def run(s,sg,step=12,cap=32,lim=10000,dmax=64):
 start=time.monotonic();a=sg*3**s;q=abs(a-1);lo,hi=bounds(a,19)
 if hi<lo:return ('height',s,sg,0,0,0,0)
 if q%(73**2)==0 or jacobi_symbol(73,coprime_part(q,146))==-1:return ('disc',s,sg,0,0,0,0)
 Q,roots=roots_q(a,lim,cap)
 if not roots:return ('nonresidue',s,sg,0,0,0,0)
 print('start',s,sg,'Qbits',Q.bit_length(),'qbits',q.bit_length(),'roots',len(roots),flush=True)
 n=dim=brute=0
 for r in roots:
  Y=lo
  while Y<=hi:
   X=min(hi,Y*max(2,int(integer_nthroot(abs(a),step)[0])))
   while True:
    Z=(X+abs(r))//Q+1
    if Z<=1000:
     for z in range(-Z,Z+1):
      k=r+Q*z
      assert not (Y<=abs(k)<=X and check(a,19,k)),('solution',a,k)
     brute+=1;break
    chosen=None
    for plan in parameters(a,19,Y,X,Z,Q,dmax):
     ps=num.exact_short(basis_shift(a,19,Z,Q,r,plan),Z,plan[3])
     if ps:chosen=(plan,ps);break
    if chosen:
     plan,ps=chosen;exclude(ps,a,Q,r,Y,X,Z)
     n+=1;dim=max(dim,plan[0]);break
    if X==Y:raise RuntimeError(('no cert',s,sg,Q,r,Y,X))
    X=(X+Y)//2
   Y=X+1
  print('rootpass',s,sg,r,'n',n,'dim',dim,'brute',brute,'seconds',round(time.monotonic()-start,2),flush=True)
 return ('lattice',s,sg,Q.bit_length(),len(roots),n,dim)
if __name__=='__main__':
 s,sg=map(int,sys.argv[1:3])
 step=int(sys.argv[3]) if len(sys.argv)>3 else 12;cap=int(sys.argv[4]) if len(sys.argv)>4 else 32;lim=int(sys.argv[5]) if len(sys.argv)>5 else 10000
 print('PASS',run(s,sg,step,cap,lim),flush=True)
