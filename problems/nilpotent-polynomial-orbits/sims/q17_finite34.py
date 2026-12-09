#!/usr/bin/env python3
"""Quotient-17 finite branches, using the generic exact split-repunit basis.
All short polynomial certificates are verified as integer combinations and
by strict integer norms. LLL is an untrusted proposal. This script checks
individual signed bases; completeness of a list is a separate obligation.
"""
import json,sys,time
from math import gcd,isqrt,log2
from fractions import Fraction as F
import repunit_q15_agent106 as num
from repunit_finite13 import R,coprime_part,bounds,check,search,primitive,evalmod
from sympy import integer_nthroot,jacobi_symbol

# Closed form of the adjacent-factor determinant contribution, valid
# for u+v<=d; the planning scores need not be exact for soundness.
def parameters(a,t,Y,X,dmax=64):
 q=abs(a-1);n1=R(a,t);n2=abs(R(a,t-1));x=abs(a);N1=coprime_part(n1,q)
 B=x*q*Y-1;K=Y;C=x*Y-1
 assert gcd(n1,n2)==1 and gcd(a,N1)==1 and gcd(a,n2)==1
 lx,lb,lk,lc,l1=map(log2,(X,B,K,C,N1));groups=[]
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

def exclude(ps,a,Y,X):
 ps=[primitive(p) for p in ps]
 # k is a 3-adic unit: R16=k(ak-1)L is 1 mod3.
 for m in (3,2,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131):
  if not any(all(evalmod(p,k,m)==0 for p in ps) for k in range(m) if m!=3 or k):return m
 for k in num.integer_roots(ps,Y,X)+num.integer_roots(ps,-X,-Y):
  assert not(Y<=abs(k)<=X and check(a,17,k)),('COUNTEREXAMPLE',a,k)
 return 0

def solve(s,sg,step=12):
 st=time.monotonic();a=sg*3**s;q=abs(a-1)
 if q%25==0 or q%169==0 or jacobi_symbol(65,coprime_part(q,130))==-1:return ('disc',0,0)
 lo,hi=bounds(a,17);Y=lo;ct=dim=0
 if q<=100000 and hi//q<=1000000:
  for r in range(q):
   if (r*r-r-16)%q:continue
   for sign in (-1,1):
    y0=(sign*r-lo)%q+lo
    assert all(not check(a,17,sign*y) for y in range(y0,hi+1,q))
  return ('brute',0,0)
 while Y<=hi:
  if hi-Y<=5000:assert not search(a,17,Y,hi);break
  X=min(hi,Y*max(2,int(integer_nthroot(abs(a),step)[0])))
  chosen=None
  while X>=Y:
   for p in parameters(a,17,Y,X):
    ps=num.exact_short(num.basis_split(a,17,X,p),X,p[3])
    if ps:chosen=(p,ps);break
   if chosen:break
   if X==Y:break
   X=(X+Y)//2
  assert chosen is not None,('no exact certificate',s,sg,Y,X)
  p,ps=chosen;mod=exclude(ps,a,Y,X)
  ct+=1;dim=max(dim,p[0]);Y=X+1
  print('interval',s,sg,ct,p[0],mod,round(time.monotonic()-st,3),flush=True)
 return ('lattice',ct,dim,round(time.monotonic()-st,3))

if __name__=='__main__':
 cases=json.loads(sys.argv[1]);shard=int(sys.argv[2]);n=int(sys.argv[3])
 assert isinstance(cases,list) and all(type(z)==int and 1<=abs(z)<=5000 for z in cases)
 assert len(cases)==len(set(cases)) and 0<=shard<n<=16
 mine=cases[shard::n];print('SHARD',shard,mine,flush=True)
 fail=[];passed=[]
 for z in mine:
  try:
   ans=solve(abs(z),1 if z>0 else -1);passed.append(z);print('Q17 FINITE PASS',z,ans,flush=True)
  except Exception as e:
   fail.append(z);print('Q17 FINITE FAIL',z,repr(e),flush=True)
 print('SHARD RESULT',passed,fail,flush=True);assert not fail
