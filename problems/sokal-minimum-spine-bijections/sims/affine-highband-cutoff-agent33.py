"""Construct the uniform total-index cutoff for any fixed rank and high-band depth.
Exact and finite; not intended to be efficient for large rank/depth.
"""
from functools import lru_cache
from math import factorial,comb,ceil,isqrt
import argparse
import sympy as S
a,z,u,v,m=S.symbols('a z u v m'); L=a+z
def polybin(x,j):
 return S.sympify(S.prod(x-i for i in range(j)))/factorial(j)
def construct(rank,depth):
 d=depth; D=2*d
 phi=[S.S(0),S.S(1)]
 for n in range(2,D+3):
  p=sum(phi[j]*u**j for j in range(1,len(phi)))
  q=sum(sum(z**j/factorial(j)*a**(k-j) for j in range(k+1))*S.Poly(p**k,u).nth(n-1) for k in range(n))
  phi.append(S.expand(q/n))
 p=sum(phi[j]*u**j for j in range(1,len(phi)))
 logs=[0]+[S.expand(sum(a**k/k*S.Poly(p**k,u).nth(j) for k in range(1,j+1))) for j in range(1,D+1)]
 Es=[S.S(1)]
 for n in range(1,D+1):
  Es.append(S.expand(sum(j*(logs[j]*u**j+phi[j+2]*u**(j+2))*Es[n-j] for j in range(1,n+1))/n))
 @lru_cache(None)
 def amom(n,q):
  P=S.Poly(Es[q],u)
  return S.expand(factorial(n)*sum(P.nth(n-2*j)*L**j/(2**j*factorial(j)) for j in range(n//2+1)))
 U=[S.S(1)]+[S.expand(factorial(n)*sum(a**k*S.Poly(p**k,u).nth(n) for k in range(1,n+1))) for n in range(1,d+1)]
 beta=[S.S(1)]
 for n in range(1,d+1):beta.append(-S.expand(sum(U[j]*beta[n-j] for j in range(1,n+1))))
 @lru_cache(None)
 def kmom(p,q):
  return S.expand(sum(beta[l]*polybin(m-l,h)*amom(p+h,q-2*l-h) for l in range(q//2+1) for h in range(q-2*l+1)))
 def mul(A,B):return [S.expand(sum(A[i]*B[j-i] for i in range(j+1))) for j in range(D+1)]
 CP=S.S(1);polys={}
 for s in range(1,rank+1):
  ys=S.symbols('y:'+str(s));ms=S.symbols('m:'+str(s));b=s*(s-1)//2
  vd=S.Poly(S.prod((ys[j]-ys[i])**2 for i in range(s) for j in range(i+1,s)),*ys)
  out=[S.S(0)]*(D+1)
  for ex,c in vd.terms():
   q=[S.S(1)]+[S.S(0)]*D
   for p,i in zip(ex,range(s)):
    q=mul(q,[kmom(p,j).subs(m,ms[i]) for j in range(D+1)])
   out=[x+c*y for x,y in zip(out,q)]
  for j in range(d+1):
   P=S.expand(out[2*j]/(factorial(s)*S.prod(factorial(i) for i in range(s))))
   polys[s,j]=P
   pol=S.Poly(P,a,z,*ms);assert not P.has(S.Float);assert all(ex[0]+ex[1]==b+j and sum(ex[2:])<=2*j for ex,c in pol.terms())
   if j==0:assert S.expand(P-L**b)==0
   by={}
   for ex,c in pol.terms():by[ex[:2]]=by.get(ex[:2],0)+abs(c)
   CP=max(CP,*by.values())
   print('rank',s,'depth',j,'terms',len(pol.terms()),'CP so far',CP,flush=True)
 hh=sum((z**i/factorial(i)+(a*z**(i-1)/factorial(i-1) if i else 0))/(i+1)*u**i for i in range(d+1))
 CQ=S.S(1)
 for ell in range(d+1):
  for h in range(d-ell+1):
   q=S.expand(S.rf(ell+1,h)*S.Poly(sum(z**i*u**i/factorial(i) for i in range(h+1))*hh**ell,u).nth(h))
   ps=S.Poly(q,a,z);assert all(c>=0 for c in ps.coeffs());CQ=max(CQ,*ps.coeffs())
 B=rank*(rank-1)//2+d
 CA=3*(B+2*d)+rank+1
 CB=comb(d+2*rank,2*rank)*CQ**rank*CA**(2*d)
 CV=(d+1)**(rank*(rank-1));CC=4**rank*(d+1)*CB*CP*CV
 c=S.Rational(1,2**d*factorial(d)*rank**d)
 T=max(1,ceil(2*CP/c),isqrt(ceil(2*CC/c))+1)
 cutoff=B+rank*(rank-1)+T
 print('CP,CQ,CA,CB,CV,CC,c,T,cutoff',CP,CQ,CA,CB,CV,CC,c,T,cutoff,flush=True)
 return polys,cutoff
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--rank',type=int,default=2);p.add_argument('--depth',type=int,default=2);args=p.parse_args()
 assert args.rank>=1 and args.depth>=1
 construct(args.rank,args.depth)
