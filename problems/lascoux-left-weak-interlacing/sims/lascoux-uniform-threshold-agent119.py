#!/usr/bin/env python3
"""Uniform S5 Bruhat-cover interlacing certificate. Requires SymPy only."""
import itertools as it
import math,time
from sympy.polys.rings import ring
from sympy import QQ
from functools import lru_cache
N=5
R,*G=ring('A,B,C,D',QQ)
PERMS=list(it.permutations(range(N)))
@lru_cache(None)
def word(w):
    p=[w.index(i) for i in range(N)];out=[]
    while True:
        i=next((i for i in range(N-1) if p[i]>p[i+1]),None)
        if i is None:return tuple(out)
        out.append(i);p[i],p[i+1]=p[i+1],p[i]

def terms(w):
    D={tuple(range(N)):[QQ(1)]}
    for i in word(w):
        E={}
        for p,co in D.items():
            a,b=p[i],p[i+1];q=list(p);q[i],q[i+1]=q[i+1],q[i];q=tuple(q)
            for r,sg,z in [(p,1,a),(q,-1,b)]:
                f=QQ(sg,a-b);arr=[QQ(0)]*(len(co)+1)
                for j,v in enumerate(co):arr[j]+=f*v;arr[j+1]+=f*z*v
                E[r]=[u+v for u,v in zip(E.get(r,[QQ(0)]*len(arr)),arr)]
        D=E
    return D

def dimensions(dmax=10):
    lam=[sum(G[i:],R.zero) for i in range(N)]
    def mul(x,y):
        z=[R.zero for _ in range(dmax+1)]
        for i,u in enumerate(x):
            if not u:continue
            for j,v in enumerate(y):
                if i+j<=dmax and v:z[i+j]+=u*v
        return z
    BINC={}
    for i,l in enumerate(lam):
        b=[R.one]
        for j in range(1,dmax+1):b.append(b[-1]*(l-(j-1))/j)
        for k in range(N):BINC[i,k]=[v*k**j for j,v in enumerate(b)]
    @lru_cache(None)
    def pre(p):
        if not p:return [R.one]+[R.zero]*dmax
        return mul(pre(p[:-1]),BINC[len(p)-1,p[-1]])
    P={};start=time.monotonic()
    for w in PERMS:
        L=len(word(w))
        if L>dmax:continue
        D=terms(w)
        # Last lambda is zero: need only prefix of length N-1.
        P[w]=sum((co[j]*pre(r[:-1])[L-j] for r,co in D.items() for j in range(L+1) if co[j]),R.zero)
        assert max(map(sum,P[w]))==L and P[w].get((0,)*len(G),0)==1
        if len(P)%20==0:print('computed',len(P),'sec',round(time.monotonic()-start,2),flush=True)
    return P

def left_edges(ps):
    for w in ps:
        for i in range(N-1):
            if w.index(i)<w.index(i+1):
                v=tuple(i+1 if j==i else i if j==i+1 else j for j in w)
                if v in ps:yield w,v


import sympy as s
from fractions import Fraction

def deg(p):return max(map(sum,p),default=-1)
def tpower(d):
 return [sum((-1)**(j-i)*math.comb(j,i)*i**d for i in range(j+1)) for j in range(d+1)]
def val(f,x):return sum(c*x**j for j,c in enumerate(f))
def dabs(f,x):return sum(j*abs(c)*x**(j-1) for j,c in enumerate(f) if j)

def bruhat_edges(P):
 for w in P:
  L=len(word(w))
  for i in range(N):
   for j in range(i+1,N):
    z=list(w);z[i],z[j]=z[j],z[i];v=tuple(z)
    if len(word(v))==L+1:yield w,v

def intervals(D):
 x=s.symbols('x');F=[tpower(d) for d in range(D+1)];roots={0:[]}
 for d in range(1,D+1):
  p=s.Poly(sum(c*x**j for j,c in enumerate(F[d])),x)
  iv=p.intervals(eps=s.Rational(1,10000000))
  assert len(iv)==d and all(m==1 for ab,m in iv) and iv[-1][0]==(0,0)
  roots[d]=[(Fraction(a),Fraction(b)) for (a,b),m in iv[:-1]]
 # A common interval for the zero root, with derivative control.
 delta={}
 for d in range(1,D+1):
  delta[d]=Fraction(1,2)
  while dabs([0,0]+F[d][2:],delta[d])>Fraction(1,4) or any(b>=-delta[d] for j in (d-1,d,d+1) for a,b in roots.get(j,[])):delta[d]/=2
 boxes={0:[],1:[]}
 for d in range(2,D+1):
  boxes[d]=[]
  for a,b in roots[d]:
   others=[z for z in roots[d] if z!=(a,b)]+roots.get(d-1,[])+roots.get(d+1,[])
   assert all(v<a or u>b for u,v in others)
   l=max((v for u,v in others if v<a),default=Fraction(-1));r=min([u for u,v in others if u>b]+[-max(delta[j] for j in (d-1,d,d+1) if j in delta)])
   lo=(l+a)/2;hi=(b+r)/2
   assert val(F[d],lo)*val(F[d],hi)<0
   boxes[d].append((lo,hi))
 for d in range(1,D+1):
  for a,b in boxes[d]:
   assert all(b < -delta[j] for j in (d-1,d,d+1) if j in delta)
 for d in range(1,D):
  for a,b in boxes[d]:
   for c,e in boxes[d+1]:assert b<=c or e<=a,(d,a,b,c,e)
 return F,delta,boxes


def shifted_parts(p):
 d=deg(p);res={}
 for a,c0 in p.items():
  c=Fraction(c0.numerator,c0.denominator);j=sum(a)
  for b in it.product(*(range(e+1) for e in a)):
   v=c*math.prod(math.comb(e,f) for e,f in zip(a,b))
   if b not in res:res[b]=[Fraction(0)]*(d+1)
   res[b][j]+=v
 return res

def certify_sharp(P):
 D=max(map(deg,P.values()));F,delta,boxes=intervals(D)
 parts={w:shifted_parts(p) for w,p in P.items()};edge=list(bruhat_edges(P));assert len(edge)==444
 # Coefficientwise comparison of the two top homogeneous parts,
 # after shifting all gaps by K.  K > 4*ratio implies V_v >4 V_w.
 maxratio=Fraction(0);witness=None
 for w,v in edge:
  d=deg(P[w]);p=parts[w];q=parts[v]
  for a,vec in p.items():
   if vec[d]:
    z=q[a][d+1];assert z>0
    r=4*vec[d]/z
    if r>maxratio:maxratio=r;witness=(w,v,a)
 print('near-zero growth bound',maxratio,'witness',witness,flush=True)
 # Each inequality is a linear combination of homogeneous parts of P.
 # Its coefficient at a^m after shifting by K is K^(-|m|) sum_j c_j C_{jm} K^j.
 # For a fixed K, all coefficients nonnegative (constant strictly positive)
 # proves the inequality throughout the entire orthant of weights >=K.
 tests={}
 for d in range(1,D+1):
  arr=[]
  for lo,hi in boxes[d]:
   for q in (lo,hi):
    z=val(F[d],q);sgn=1 if z>0 else -1
    arr.append([sgn*val(F[j],q) for j in range(d+1)])
  arr.append([-dabs(F[j],delta[d]) for j in range(d)]+[Fraction(1,4)])
  tests[d]=arr
 def passes(K,verbose=False):
  if K<=maxratio:return False
  kp=[K**j for j in range(D+1)]
  for w,p in P.items():
   d=deg(p)
   if not d:continue
   M=parts[w];v0=M[(0,)*len(G)][d]*K**d
   if 2/v0>=delta[d]:return False
   # Make each coefficient vector primitive integer for faster exact dot products.
   for r in tests[d]:
    rk=[r[j]*kp[j] for j in range(d+1)]
    for a,vec in M.items():
     q=sum(c*z for c,z in zip(vec,rk))
     if q<0 or (not any(a) and q==0):
      if verbose:print('fail',K,w,d,a,'test',tests[d].index(r),'value',q,flush=True)
      return False
  return True
 K=47;assert passes(K)
 print('sharp shifted sufficient threshold',K,'PASS',flush=True)
 return K

if __name__=="__main__":
 P=dimensions(10)
 assert len(P)==120 and all(c>=0 for p in P.values() for c in p.values())
 assert len(list(left_edges(P)))==240
 assert certify_sharp(P)==47
 print("PASS: all 120 permutations and 444 Bruhat covers for every integer gap >=47")
