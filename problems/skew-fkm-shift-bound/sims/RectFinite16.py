#!/usr/bin/env python3
"""Finite/symbolic sharp-cap closure for min(r,h)<=M."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from math import comb,factorial,prod
from RectCore16 import quot,bern,unscaled,direct_carry,constant_carry,verify_words,ev,mul,macden
from RectLong16 import longquot,divlin

def poly_add(p,q,c=1):
 r=p.copy()
 for e,a in q.items():
  r[e]=r.get(e,0)+c*a
  if not r[e]:del r[e]
 return r

def poly_scale(p,c):return {e:c*a for e,a in p.items() if c*a}

def poly_mul(p,q):
 r=defaultdict(int)
 for (i,j),a in p.items():
  for (k,l),b in q.items():r[i+k,j+l]+=a*b
 return {e:a for e,a in r.items() if a}
ONE={(0,0):1};B={(1,0):1};S={(0,1):1}
def poly_const(n):return {(0,0):n} if n else {}
def poly_shift(p,n):return poly_add(p,poly_const(n))
def poly_rising(p,r):
 q=ONE
 for i in range(r):q=poly_mul(q,poly_shift(p,i))
 return q

def poly_power(p,r):
 q=ONE
 for i in range(r):q=poly_mul(q,p)
 return q

def poly_linmul(p,k):
 q=[0]*(len(p)+1)
 for i,a in enumerate(p):q[i]+=k*a;q[i+1]+=a
 return q

def short_polys(r,B,S):
 D=poly_rising(poly_add(B,S),r);p=[{} for _ in range(r+1)];L=[1]
 for k in range(1,r+1):
  w=poly_scale(poly_mul(poly_rising(S,k),poly_rising(B,r-k)),comb(r,k)*prod(range(k,r)))
  for i,a in enumerate(L):p[i]=poly_add(p[i],w,a);p[i+1]=poly_add(p[i+1],w,-a)
  L=poly_linmul(L,k-1)
 for i,a in enumerate(L):p[i]=poly_add(p[i],D,a)
 return p

def bern_polys(p,K):
 r=len(p)-1;Kp=[ONE]
 for j in range(1,r+1):Kp.append(poly_mul(Kp[-1],K))
 Z=[]
 for j in range(r+1):
  q={}
  for i in range(j+1):q=poly_add(q,poly_mul(p[i],Kp[i]),(-1)**(j-i)*comb(r-i,j-i))
  Z.append(q)
 return Z

def poly_positive(p):return all(a>=0 for a in p.values())

def check_short(r):
 m=r+2
 for b,s in ((m,2),(2,m)):
  bb=poly_shift(B,b);ss=poly_shift(S,s);p=short_polys(r,bb,ss);K=poly_shift(poly_add(bb,ss),-2);v=bern_polys(p,K)
  rhs=poly_mul(poly_shift(K,-1),poly_power(K,r));assert all(poly_positive(poly_add(poly_scale(v[j],2),rhs,-1)) for j in range(1,r+1)),(r,b,s)
 for m in (r+2,2*r+2,4*r+2,8*r+2,16*r+2,32*r+2,64*r+2,16*r*r+2):
  bb=poly_shift(B,m);ss=ONE;p=short_polys(r,bb,ss);K=poly_shift(bb,-1);v=bern_polys(p,K)
  rhs=poly_scale(poly_mul(poly_shift(poly_scale(K,r-1),1),poly_power(K,r)),factorial(r))
  if poly_positive(poly_add(p[1],p[0],-r)) and all(poly_positive(poly_add(v[j],rhs,-1)) for j in range(2,r+1)):
   return m
 raise Exception(('no chain short threshold',r))

def long_polys(b,s,R):
 h=b+s-1;U=poly_rising(poly_shift(R,1),h);L=[1]
 for k in range(h):L=poly_linmul(L,k)
 p=[poly_scale(U,a) for a in L]
 for l in range(1,h+1):
  neg=[1]
  for i in range(1,l+1):neg=poly_linmul(neg,-i)
  for m in range(max(0,b-l),min(b-1,h-l)+1):
   n=h-l-m;Z=neg[:]
   for i in range(n):Z=poly_linmul(Z,i)
   c=(-1)**(l+b-1-m)*comb(l-1,b-1-m)*comb(l+m-1,m)*factorial(h)//factorial(n)
   w=poly_scale(poly_rising(poly_shift(R,1+l),h-l),c)
   for i,a in enumerate(Z):p[i]=poly_add(p[i],w,a)
 return p

def check_long(h,b):
 s=h-b+1
 for m in (h+1,2*h+1,4*h+1,8*h+1,16*h+1,32*h+1,64*h+1,16*h*h+1):
  R=poly_shift(B,m);K=poly_shift(R,-1);p=long_polys(b,s,R);v=bern_polys(p,K)
  if s==1:
   rhs=poly_scale(poly_mul(poly_shift(poly_scale(K,h-1),1),poly_power(K,h)),factorial(h))
   if poly_positive(poly_add(p[1],p[0],-h)) and all(poly_positive(poly_add(v[j],rhs,-1)) for j in range(2,h+1)):
    return m
  else:
   rhs=poly_scale(poly_mul(poly_shift(K,-1),poly_power(K,h)),(h+1)*factorial(h)*h)
   f=factorial(b*s)//prod(i+j-1 for i in range(1,b+1) for j in range(1,s+1))
   if all(poly_positive(poly_add(poly_scale(poly_mul(poly_shift(R,h+1),v[j]),f),rhs,-1)) for j in range(1,h+1)):
    return m
 raise Exception(('no long threshold',h,b))

def digits(N,D,K):
    W=Counter();u,v=divmod(N,K**D)
    if u:W[(K,)*D]=u
    for i in range(D):
        v,d=divmod(v,K)
        if d:W[tuple(sorted((K,)*i+(d,)+(1,)*(D-i-1)))]+=1
    assert v==0
    return W

def subtract(p,W):
    q=p[:]
    for sh,m in W.items():
        L=[1]
        for a in sh:L=mul(L,[a,1])
        q=[a-m*b for a,b in zip(q,L)]
    return q

def both_carry(p,K):
    D=len(p)-1
    if D<2:return direct_carry(p,K)
    X=p[0];Z=(-1)**D*ev(p,-K);a=D//2;b=D-a
    x=(K-1)**a;z=(K-1)**b;v=(X*(-1)**a)%K
    if X<v*x or Z<v*z:return None
    assert (X-v*x)%K==(Z-v*z)%K==0
    W=Counter()
    if v:W[(1,)*b+(K-1,)*a]=v
    for sh,m in digits((X-v*x)//K,D-1,K).items():W[sh+(K,)]+=m
    for sh,m in digits((Z-v*z)//K,D-1,K).items():W[(0,)+tuple(K-u for u in reversed(sh))]+=m
    q=subtract(p,W);assert q[0]==0 and ev(q,-K)==0
    q=divlin(q[1:],K)
    W2=direct_carry(q,K)
    if W2 is None:return None
    for sh,m in W2.items():W[(0,)+sh+(K,)]+=m
    verify_words(p,K,W);return W

def greedy(p,K):
    """Spend ordinary coefficients successively with positive base-K digit words."""
    D=len(p)-1;q=p[:];W=Counter()
    for j in range(D+1):
        if q[j]<0:return None
        w=Counter({(0,)*j+sh:m for sh,m in digits(q[j],D-j,K).items()})
        q=subtract(q,w);assert q[j]==0;W.update(w)
    assert not any(q);verify_words(p,K,W);return W

def scalar(p,K,scale,full=False):
    D=len(p)-1;v=bern(p,K);den=K**D
    assert min(v)>=0,('negative real',K,p,v)
    n,d=scale.numerator,scale.denominator
    if all(n*z>=d*D*(K-1)*den for z in v[1:]):return 'direct'
    if p[1]>=D*p[0] and all(n*z>=d*(D+(D-1)*(K-1))*den for z in v[2:]):return 'constant'
    if min(v[0],v[-1])*n>=d*(K-1)**((D+1)//2+1) and all(n*z>=d*(D-1)*(K+1)*den for z in v[1:-1]):return 'both'
    return None

def exact(p,K):
    D=len(p)-1
    for F0 in (direct_carry,constant_carry,both_carry,greedy):
        W=F0(p,K)
        if W is not None:return F0.__name__,len(W)
    return None,0

def short_case(r,b,s):
    h=b+s-1;K=h-1+int(r==h and b%2==1);p,D=quot(r,b,s);m=max(b,s)
    F0=1 if s==1 else comb(2*m,m)//(m+1)
    q=scalar(p,K,F(F0,factorial(r)))
    if q:return 'lower-'+q,0
    a=unscaled(r,b,s);q=scalar(a,K,F(1))
    if q:return 'exact-'+q,0
    return exact(a,K)

def long_case(r,b,s):
    h=b+s-1;K=r-1;p,D=longquot(r,b,s)
    scale=F(factorial(r+b*s),macden(b,s)*factorial(r+h));q=scalar(p,K,scale)
    if q:return 'long-'+q,0
    a=[scale*z for z in p];assert all(z.denominator==1 for z in a)
    return exact(list(map(int,a)),K)

def main(M=20,start=2):
    C=Counter();failed=[];words=0;total=0;symshort=0;symlong=0
    for m in range(start,M+1):
        cases=[]
        if m>=3:
            cutoff=max(m+2,(2*m*factorial(m)).bit_length()+1);shortchain=check_short(m);symshort+=2*m+(m-1)+1
            cases += [('short',m,b,s) for b in range(2,cutoff) for s in range(2,cutoff) if b+s-1>=m]
            cases += [('short',m,b,1) for b in range(m,shortchain)]
        for b in range(2,m+1):
            s=m-b+1;longcut=check_long(m,b);symlong+=m
            cases += [('long',r,b,s) for r in range(m+1,longcut)]
        for side,r,b,s in cases:
            name,W=(short_case if side=='short' else long_case)(r,b,s)
            if name is None:failed.append((side,r,b,s))
            else:C[name]+=1;words+=W
        total+=len(cases)
        print('min',m,'finite',len(cases),'total',total,'failure',len(failed),'new',failed[-5:],'counts',dict(C),flush=True)
    print('TOTAL',total,'counts',dict(C),'words',words,'failures',failed,'symbolic inequalities',symshort+symlong,flush=True)
    assert not failed
    return failed
if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 20,int(sys.argv[2]) if len(sys.argv)>2 else 2)
