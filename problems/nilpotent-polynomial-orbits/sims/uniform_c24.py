#!/usr/bin/env python3
"""Independent exact replay for the symbolic small-coefficient exclusion.
Input only: integral multipliers, claimed region and claimed resultant gcd.
No lattice basis or reduction output is trusted.
"""
import sys,json,math,itertools,gzip
from fractions import Fraction as F
from functools import lru_cache
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from sympy import integer_nthroot
RA,A,C=ring('A,C',ZZ);RC,c=ring('c',ZZ)
D=(A-1)*(1+C*A*(A-1));E=1+(A-1)*(C-1);L=D+A*E
p3=A*D;p2=A*E-D;p1=-E;p0=-sum(A**i for i in range(14))
SCALE=1<<40

def trunc(p,N):return RA.from_dict({m:t for m,t in p.items() if m[0]<N})
def coeff(p,n):return RC.from_dict({(l,):v for (i,l),v in p.items() if i==n})
def embed(p):return RA.from_dict({(0,l):v for (l,),v in p.items()})

@lru_cache(None)
def series(N):
 # T L + A^2 T^2(L+D)+A^4 D T^3 = R14 (mod A^N).
 # Constant coefficient L(0,C)=-1, hence coefficient recursion is integral.
 T=RA.zero
 for n in range(N):
  res=trunc(T*L+A**2*T*T*(L+D)+A**4*D*T**3+p0,n+1)
  tn=coeff(res,n);assert not tn or tn.degree()<=n//2
  T+=A**n*embed(tn)
 assert trunc(T*L+A**2*T*T*(L+D)+A**4*D*T**3+p0,N)==0
 r=1+A**2*T;f=E+A*D*T;g=T*(L+A**2*D*T)
 for P in [p3-A*D,p2-(A*f-r*D),p1-(A*g-r*f),p0+r*g]:
  assert trunc(P,N)==0
 return tuple(trunc(p,N) for p in (g,f,D))

@lru_cache(None)
def floor_power(bits,e):
 assert e>=0;n=2**(bits*e.numerator);v=int(integer_nthroot(n,e.denominator)[0]);assert v**e.denominator<=n<(v+1)**e.denominator;return v

def bound(ps,N,d,bits):
 # y <= (11/10) x^3 |c|^(-1/3), x>=2^bits, 1<=|c|<=x^d.
 # Endpoint maximum by convexity in log|c|; signed groups bound cancellation.
 for delta in [F(0),d]:
  vals=[[0]*2 for _ in range(8)]
  for j,P in enumerate(ps):
   for (i,l),t in P.items():
    e=F(N-i-3*j)-delta*(l-F(j,3));assert e>=0,(N,i,j,l,delta)
    z=F(11,10)**j*abs(int(t))*SCALE/floor_power(bits,e)
    z=-(-z.numerator//z.denominator)
    for s in range(8):
     sign=(t<0)^((s&1)!=0 and i%2!=0)^((s&2)!=0 and j%2!=0)^((s&4)!=0 and l%2!=0)
     vals[s][sign]+=z
  assert max(max(v) for v in vals)<SCALE
 return True

def eliminate(ps):
 g,f,e=ps
 r1=p3*(f*f-e*g)-p2*e*f+p1*e*e;r0=p3*f*g-p2*e*g+p0*e*e
 P=g*r1*r1-f*r0*r1+e*r0*r0
 assert P
 n=min(i for i,l in P);z=coeff(P,n);assert z
 ct,p=z.primitive();return p,abs(int(ct)),n

def main(path):
 with (gzip.open(path,'rt') if path.endswith('.gz') else open(path)) as stream:
  bits,d,G,rows=json.load(stream)
 d=F(d);assert bits>=8 and d>=0
 g=0;good=[]
 for N,hrows in rows:
  assert N>0 and len(hrows)==len({(i,l) for i,l,t in hrows}) and all(i>=0 and l>=0 and t for i,l,t in hrows)
  h=RA.from_dict({(i,l):v for i,l,v in hrows});assert h
  ps=tuple(trunc(h*P,N) for P in series(N));assert any(ps)
  bound(ps,N,d,bits);p,ct,n=eliminate(ps)
  if p.degree()==0:g=math.gcd(g,ct)
  for q,dt in good:
   if p.degree()+q.degree():g=math.gcd(g,abs(int(p.resultant(q)))*math.lcm(ct,dt))
  good.append((p,ct));print('ROW',N,'terms',sum(map(len,ps)),'A-order',n,'degree',p.degree(),'content',ct,'gcd bits',g.bit_length(),flush=True)
 assert g==G and 0<g<2**bits
 print('PASS: |a| >= 2^%d, 1 <= |c| <= |a|^(%s); gcd %d'%(bits,d,g))
if __name__=='__main__':main(sys.argv[1])
