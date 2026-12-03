#!/usr/bin/env python3
"""Exact diagnostics for clustered dual-rank weights and multi-factor quotient lemma."""
from functools import lru_cache
from itertools import combinations
from fractions import Fraction as F
from math import comb
import random

def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,v in enumerate(a): c[i]+=v
 for i,v in enumerate(b): c[i]+=v
 while c and not c[-1]: c.pop()
 return tuple(c)
def neg(a): return tuple(-v for v in a)
def mul(a,b):
 if not a or not b: return ()
 c=[0]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  if v:
   for j,w in enumerate(b):
    if w:c[i+j]+=v*w
 return tuple(c)
def shift(a,j):
 assert j>=0
 return (0,)*j+a if a else ()
def prod(xs):
 p=(1,)
 for x in xs:p=mul(p,x)
 return p
@lru_cache(None)
def G(n,k):
 if n<0 or k<0 or k>n:return ()
 if k==0 or k==n:return (1,)
 return add(G(n-1,k-1),shift(G(n-1,k),k))
def Qint(k):return (1,)*k
@lru_cache(None)
def W(t): return shift(prod(Qint(2*i) for i in range(1,t+1)),t*(t-1))
@lru_cache(None)
def H(u,n):
 d=u-n
 if not 0<=d<=n:return ()
 return shift(mul(G(u,2*d),prod(Qint(2*i-1) for i in range(1,d+1))),d*d)
@lru_cache(None)
def DH(a,u,n):
 if u<0:return ()
 if a==0:return H(u,n)
 return add(shift(DH(a-1,u,n),u),shift(mul(Qint(u),DH(a-1,u-1,n)),max(0,u-1)))
@lru_cache(None)
def R(u,n,a):
 if u<n or u>2*n:return ()
 return mul(G(u,a),DH(a,u-a,n-a))

def det(mat):
 m=len(mat);out=()
 def rec(i,left,p,sgn):
  nonlocal out
  if i==m:
   out=add(out,neg(p) if sgn else p);return
  for pos,j in enumerate(left):
   if mat[i][j]:rec(i+1,left[:pos]+left[pos+1:],mul(p,mat[i][j]),sgn^(pos&1))
 rec(0,list(range(m)),(1,),0)
 return out
def markdet(rows,cols):return det([[R(u,n,a) for n,a in cols] for u in rows])
def gaussdet(rows,cols):return det([[G(e-s,j-s) for j in cols] for s,e in rows])
def taylor(p):
 out=[0]*len(p)
 for j,x in enumerate(p):
  if x:
   b=1
   for i in range(j+1):
    out[i]+=x*b;b=b*(j-i)//(i+1)
 return tuple(out)
def quotient_threshold(ks):
 d=sum(k-1 for k in ks);s=len(ks)
 if s<=2:return 0
 if s==3:return (d+1)//2
 m=s-3;L=max(ks);C=F(sum(k*k-1 for k in ks),12)
 base=F(d,2)+m*(1+F(L,4))
 a=(base.numerator+base.denominator-1)//base.denominator
 while (a-base)**2 < 4*C*m:a+=1
 return a
def low_quotient(ks,a):
 D=prod(Qint(k) for k in ks);d=taylor(D);h=max(0,len(ks)-2);f=[]
 for i in range(h+1):
  f.append((F(comb(a,i))-sum(d[j]*f[i-j] for j in range(1,min(i,len(d)-1)+1)))/d[0])
 return f

def main():
 rng=random.Random(351203)
 counts=[0]*4
 for s in range(3,10):
  for _ in range(30):
   ks=tuple(rng.randrange(2,25) for i in range(s));A=quotient_threshold(ks)
   for a in (A,A+1,A+10):
    assert all(x>=0 for x in low_quotient(ks,a)),(ks,a)
    counts[0]+=1
 for m in range(2,6):
  for _ in range(50):
   ends=sorted(rng.sample(range(1,11),m));rows=tuple(zip([0]+[1]*(m-1),ends))
   cols=sorted(rng.sample(range(12),m));assert all(x>=0 for x in gaussdet(rows,cols))
   counts[1]+=1
 assert gaussdet(((0,1),(0,2),(1,3)),(0,1,2))==(-1,1,1)
 for marks in (((3,2),(4,2),(5,2)),((2,1),(3,2),(4,2)),((3,1),(4,2),(5,2)),((3,2),(5,2),(6,2))):
  cols=tuple(sorted(marks+tuple((h,0) for h in range(marks[0][0]+1,marks[-1][0]+1))))
  weights=prod(W(n-a) for n,a in marks)
  for _ in range(35):
   rows=tuple(sorted(rng.sample(range(1,2*marks[-1][0]+1),len(cols))))
   p=markdet(rows,cols);assert all(x>=0 for x in mul(weights,p)),(marks,rows)
   counts[2]+=1
 marks=((4,2),(5,2),(9,1),(10,2));cols=tuple(sorted(marks+((5,0),(10,0))))
 weights=prod(W(n-a) for n,a in cols)
 weights=shift(mul(weights,prod(prod(Qint(h) for h in range(1,a+1)) for n,a in marks)),sum(a*a for n,a in marks))
 extra=prod(W(N) for N in (2,8))
 nonzero=[]
 for rows in combinations(range(4,15),len(cols)):
  if all(n<=u<=2*n for u,(n,a) in zip(rows,cols)):
   p=markdet(rows,cols)
   if p:nonzero.append((rows,p))
  if len(nonzero)>=12:break
 assert len(nonzero)>=2
 for rows,p in nonzero:
  for rows2,p2 in nonzero[:4]:
   T=mul(weights,mul(p,p2))
   assert all(x>=0 for x in mul(extra,T))
   assert all(x>=0 for x in taylor(T)),(rows,rows2)
   counts[3]+=1
 print('PASS quotient low-coefficient tests, shifted Gaussian minors, bridged weighted minors, multi-deficit Gram terms:',counts)
 print('two-cluster example:',cols,'nonzero rows:',nonzero[0][0],nonzero[-1][0], 'denominator threshold',quotient_threshold(tuple(range(2,5,2))+tuple(range(2,17,2))), 'A=',sum(a*a for n,a in marks)+sum((n-a)*(n-a-1) for n,a in cols))
if __name__=='__main__':main()
