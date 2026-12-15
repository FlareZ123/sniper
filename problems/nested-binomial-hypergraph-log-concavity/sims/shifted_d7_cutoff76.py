#!/usr/bin/env python3
"""Exact moving-edge certificate, d=7, N>=768.
Pinned dyadic primitives: shifted_d5_cutoff15.py (9ea76075...).
New coordinate z=(768+a)/(N+a) in [0,1] removes every per-term
series denominator; exact Bernstein conversion is addition-only.
"""
from fractions import Fraction as Q
from math import comb
import argparse
import shifted_d5_cutoff15 as C
from check_transport76 import node,transport,lower_powers,PI_LO,PI_HI,CLO,CHI
D,N0,J,P,B,TERMS=7,768,72,384,1536,470
C.D,C.N0,C.J,C.P,C.B=D,N0,J,P,B
C.S=1<<B;C.Z=(0,0);C.ONE=(C.S,C.S);C.CZ=(C.Z,C.Z);C.CO=(C.ONE,C.Z)
C.TAIL=1<<(B-70);C.DEN=[comb(P,j) for j in range(P+1)]
C.PI=C.sub(C.mulq(C.atan_inv(5),16),C.mulq(C.atan_inv(239),4))
C.COS,C.SIN=C.trig(C.mulq(C.PI,1,D))
S,Z,ONE=C.S,C.Z,C.ONE
rat,add,sub,mulq,mul,div,sqrt=C.rat,C.add,C.sub,C.mulq,C.mul,C.div,C.sqrt
CZ,CO=C.CZ,C.CO
COEFF=[0,720,-1764,1624,-735,175,-21,1]

def bern_fast(p):
 b=[mulq(t,1,comb(P,j)) for j,t in enumerate(p)]
 for k in range(P):
  for i in range(P,k,-1):b[i]=add(b[i],b[i-1])
 return b
C.bern=bern_fast

def expi(a):
 assert 0<=a[0] and a[1]<600*S
 t=s=ONE
 for n in range(1,2049):t=mulq(mul(t,a),1,n);s=add(s,t)
 return(s[0],s[1]+2*mulq(mul(t,a),1,2049)[1])

def linmul(p,k):
 n,d=k.numerator,k.denominator
 return [p[0]]+[add(p[i],mulq(p[i-1],n,d)) for i in range(1,len(p))]

def lindiv(p,k):
 n,d=k.numerator,k.denominator;q=[p[0]]
 for i in range(1,len(p)):q.append(sub(p[i],mulq(q[-1],n,d)))
 return q

def f_series(v,a,k,derivs):
 # eps=z/(N0+a-a*z); r=V*z/(N0+a); v=V*(1-a*z/(N0+a)).
 # Thus T_n/T_(n-1)=-V^D*z^(D-k)*(1+(n-1-a)z/(N0+a))^k
 #                     / [n^k*(N0+a)^(D-k)].
 sh=D-k;den=N0+a;term=C.scalar(ONE);out=[C.scalar(ONE)]+[C.zero() for _ in range(derivs)]
 for n in range(1,TERMS+1):
  if sh*n>P:break
  term=term[:P+1-sh*n]
  for _ in range(k):term=linmul(term,(n-1-a)/den)
  fac=-v**D/(n**k*den**sh);u,w=fac.numerator,fac.denominator
  term=[mulq(c,u,w) for c in term]
  off=sh*n
  for i,t in enumerate(term):out[0][i+off]=add(out[0][i+off],t)
  m=1
  for l in range(1,derivs+1):
   m*=D*n-l+1
   for i,t in enumerate(term):out[l][i+off]=add(out[l][i+off],mulq(t,m))
 for l in range(1,derivs+1):
  for _ in range(l):out[l]=lindiv(out[l],-a/den)
  fac=(D*v)**(-l);out[l]=[mulq(c,fac) for c in out[l]]
 return out

def modes(v,a,j):
 # Delta = -(D*(N0+a)/z-D*a-(D-1))*log(1-c*z)-D*V*omega
 #         -p*log(1-b*z), where c=V*omega/(N0+a), b=a/(N0+a).
 den=N0+a;om=(C.COS,C.SIN);c=C.cq(om,v/den);b=rat(a/den)
 bc=[ONE];cc=[CO]
 for _ in range(P+1):bc.append(mul(bc[-1],b));cc.append(C.cm(cc[-1],c))
 delta=[CZ]
 for i in range(1,P+1):
  delta.append(C.ca(C.cs(C.cq(cc[i+1],D*den/(i+1)),C.cq(cc[i],(D*a+D-1)/i)),(mulq(bc[i],3,i),Z)))
 phase=sub(mulq(C.SIN,D*v),mulq(C.PI,Q(D-1,2*D)+j));c0=C.trig(phase)
 if j%2:c0=C.cn(c0)
 L=C.exps(delta,c0);amp=C.exps([(q[0],Z) for q in delta],CO)
 return L,[q[0] for q in amp]

def inverse_project(f,v,a,M):
 den=N0+a;b=a/den;y=[[div(t,M) for t in row] for row in f];h=[]
 for m in range(D):
  z=C.zero()
  for l in range(m+1):
   p=m-l
   if p>3:continue
   fac=Q(comb(m,l))*(D*v)**(-p)
   for u in range(p):fac*=3-u
   w=y[l][:]
   for _ in range(p):w=lindiv(w,-b)
   z=[add(s,mulq(t,fac)) for s,t in zip(z,w)]
  for i in range(m):
   z=linmul(z,-b);z=lindiv(z,(Q(i-D+1,D)-a)/den)
  h.append(z)
 pre=[]
 for ell in range(D):
  z=C.zero()
  for i in range(D-ell):
   fac=comb(D-1-ell,i)*(v/den)**i
   w=[Z]*i+[mulq(t,fac) for t in h[ell+i][:P+1-i]]
   z=[add(s,t) for s,t in zip(z,w)]
  pre.append(z)
 om=(C.COS,C.SIN);res=[]
 for j in range(D):
  w=C.cp(om,2*j+1);wi=(w[0],C.neg(w[1]));z=[CZ]*(P+1)
  for ell in range(D):
   fac=C.cp(wi,ell)
   z=[C.ca(s,(mul(t,fac[0]),mul(t,fac[1]))) for s,t in zip(z,pre[ell])]
  c=C.cq(w,-v/den)
  for _ in range(D-1):z=[z[0]]+[C.ca(z[i],C.cm(z[i-1],c)) for i in range(1,P+1)]
  res.append([C.cq(t,1,D) for t in z])
 return res

def check_constants():
 # Complex disk |z|=2: |eps|<=2/(768-a)<1/350, |v|<88, |v-V|<13, |r|<1/5.
 for j in range(1,J+1):
  v,a=node(j);assert Q(147,100)<v<75 and 0<a<67
 assert Q(2,768-67)<Q(1,350)
 assert 75*(1+Q(2*67,768+67))<88
 assert 75*Q(2*67,768+67)<13
 r=Q(150,768)
 assert r<Q(1,5)
 err=7*13+Q(7,2)*88**2/350/(1-r)
 assert err<188
 assert ((1+Q(6,350))/(1-r))**6<5
 assert r<Q(77,100)**6 and r**7<Q(1,6)**6
 assert (6*Q(77,100)/(1-Q(1,6))*(1+Q(2*67,768+67))-7*CLO[0])*75<40
 assert err+6*r/(1-r)+3*Q(2*67,768+67)/(1-Q(2*67,768+67))<191
 assert sqrt(rat(7))[1]*((2*PI_HI*75)**3)<2**29*S
 v,a=node(J);assert v>74
 assert (1+r)**6*sum((1+r)**ell for ell in range(7))/7*(1+3/(7*74*(1-Q(2*67,768+67))))**6/(1-Q(6,7*350))**6<10
 assert 10*5*2**29*Q(expi(rat(188))[1],S)+2*Q(expi(rat(191))[1],S)+5040*2**29*Q(expi(rat(40))[1],S)<2**310
 term=Q(1)
 for n in range(1,TERMS+2):term*=(88*Q(350+n-1,350*n))**7
 assert 2*(7*(TERMS+1))**6*term<Q(1,2**260)
 assert 2*5040*10*Q(1,2**260)<Q(1,2**74)
 assert (88*Q(350+TERMS+1,350*(TERMS+2)))**7*Q(TERMS+2,TERMS+1)**6<Q(1,2)
 assert Q(900969,1000000)>CHI[0]
 assert 7*v*Q(C.SIN[1],S)<(J+1+Q(3,7))*PI_LO
 print('moving-coordinate analytic constants PASS',flush=True)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--first',type=int,default=1);ap.add_argument('--last',type=int,default=J);ap.add_argument('--constants-only',action='store_true');args=ap.parse_args()
 check_constants()
 if args.constants_only:transport();lower_powers();return
 assert 1<=args.first<=args.last<=J
 for j in range(args.first,args.last+1):
  v,a=node(j);f=f_series(v,a,D,D-1 if j==J else 0)
  b=mulq(C.PI,2*v);M=div(expi(mulq(C.COS,7*v)),mul(sqrt(rat(7)),mul(mul(b,b),b)))
  assert M[0]>S
  h=f[0][:]
  for k in range(1,D):h=[add(x,mulq(y,COEFF[k])) for x,y in zip(h,f_series(v,a,k,0)[0])]
  C.positive([mulq(div(x,M),(-1)**j) for x in h],f'edge {j}')
  if j==J:
   L,amp=modes(v,a,j);U=inverse_project(f,v,a,M)
   for q in range(D):
    target=L if q==0 else [(z[0],C.neg(z[1])) for z in L] if q==D-1 else [CZ]*(P+1)
    err=[C.cs(x,y) for x,y in zip(U[q],target)]
    for comp in (0,1):
     for sign in (-1,1):C.positive([add(mulq(x,1,80),mulq(y[comp],sign)) for x,y in zip(amp,err)],f'projected start {q} {comp} {sign}')
 print('CERTIFICATE PASS',args.first,args.last,flush=True)

if __name__=='__main__':main()
