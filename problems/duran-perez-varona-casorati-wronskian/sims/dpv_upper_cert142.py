#!/usr/bin/env python3
"""Exact rational certificate of all seven geometric Wronskian counts for F={1,3,5}.
No external dependencies. Coefficients are in ascending order.
"""
from fractions import Fraction as R
from math import gcd,lcm
from functools import reduce

# a0=0, P0=1, P1=x, P_{i+1}=(x-a_i)P_i-b_i P_{i-1}.
# Double is None for square-free W, and the designated rational root otherwise.
ROWS = [
 (('-472/125','833/1000','-461/250','-429/500'),('109/500','1/200','173/1000','21/100'),None),
 (('3/2','1/2','-5/8','13/8'),('1/2','27/4','2','1'),'0'),
 (('-39/20','-61/25','74/25','-63/50'),('1/50','1/100','12/5','13/50'),None),
 (('-8/3','1/3','-311/81','217/162'),('3','751/9','27','1'),'0'),
 (('-113/50','8/25','6/5','3/20'),('53/100','11/20','57/100','1/50'),None),
 (('-837/200','589/200','-12939502367/1634000000','6452522367/1634000000'),('3/500','5155041/344000','76','1'),'-3/10'),
 (('-837/200','589/200','-32149/500','60333/1000'),('3/500','8137/1000','1','1'),None),
]

def trim(p):
 p=list(p)
 while p and not p[-1]:p.pop()
 return p

def add(p,q):
 return trim([(p[i] if i<len(p) else R(0))+(q[i] if i<len(q) else R(0)) for i in range(max(len(p),len(q)))])

def scale(c,p):return trim([c*x for x in p])
def sub(p,q):return add(p,scale(-1,q))
def mul(p,q):
 out=[R(0)]*max(0,len(p)+len(q)-1)
 for i,a in enumerate(p):
  for j,b in enumerate(q):out[i+j]+=a*b
 return trim(out)
def deriv(p):return trim([i*p[i] for i in range(1,len(p))])
def ev(p,z):
 out=R(0)
 for a in reversed(p):out=z*out+a
 return out
def divrem(p,q):
 p=trim(p);q=trim(q);assert q
 quotient=[]
 while p and len(p)>=len(q):
  term=[R(0)]*(len(p)-len(q))+[p[-1]/q[-1]]
  quotient=add(quotient,term);p=sub(p,mul(term,q))
 return quotient,p

def primitive(p):
 """Return a positive scaling of p to a primitive integer polynomial."""
 assert p
 den=reduce(lcm,(x.denominator for x in p),1)
 ints=[int(x*den) for x in p]; g=reduce(gcd,(abs(x) for x in ints),0);assert g
 fac=R(den,g)
 return scale(fac,p),fac

def signs(p):
 assert p
 sp=1 if p[-1]>0 else -1
 return sp*(-1)**(len(p)-1),sp

def variation(s):return sum(x!=y for x,y in zip(s,s[1:]))

def certify(index,row):
 aa,bb,double=row;a=list(map(R,aa));b=list(map(R,bb));assert all(t>0 for t in b)
 P=[[R(1)],[R(0),R(1)]]
 for A,B in zip(a,b):P.append(sub(mul([-A,R(1)],P[-1]),scale(B,P[-2])))
 X=[R(0),R(1)];g3=sub(mul(X,deriv(P[3])),P[3]);g5=sub(mul(X,deriv(P[5])),P[5]);W=sub(mul(g3,deriv(deriv(P[5]))),mul(g5,deriv(deriv(P[3]))));assert len(W)==7 and W[-1]==16
 W=scale(R(1,16),W);Q=W;minor=None
 if double is not None:
  z=R(double);Q,rem=divrem(W,[z*z,-2*z,R(1)]);assert not rem
  assert ev(Q,z)!=0
  minor=ev(g3,z);assert minor!=0
 S0,fac=primitive(Q);S1,dfac=primitive(deriv(S0));chain=[S0,S1];links=[]
 while len(chain[-1])>1:
  q,r=divrem(chain[-2],chain[-1]);assert r
  S,rfac=primitive(scale(-1,r));lam=1/rfac
  assert sub(mul(q,chain[-1]),scale(lam,S))==chain[-2]
  assert len(S)<len(chain[-1]) and lam>0
  links.append((q,lam));chain.append(S)
 assert len(chain[-1])==1 and chain[-1][0]!=0
 neg,pos=zip(*(signs(p) for p in chain));vneg=variation(neg);vpos=variation(pos)
 count=vneg-vpos+(double is not None);assert count==index
 return dict(index=index,a=a,b=b,double=None if double is None else R(double),W=W,Q=Q,fac=fac,dfac=dfac,chain=chain,links=links,minor=minor,neg=neg,pos=pos,vneg=vneg,vpos=vpos,count=count)

if __name__=='__main__':
 for i,row in enumerate(ROWS):
  c=certify(i,row)
  print('count',i,'primitive residual',list(map(str,c['chain'][0])), 'double',c['double'],'minor',c['minor'],'signs',c['neg'],c['pos'],'variations',c['vneg'],c['vpos'])
 print('PASS: all seven counts certified by exact signed Euclidean chains.')
