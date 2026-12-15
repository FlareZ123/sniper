#!/usr/bin/env python3
"""Exact adaptive moving-node Taylor/Bernstein certificate, orders 8--10.
Uses A76's denominator-free recurrence and A15's outward dyadic primitives.
No floating point is used in acceptance tests. The auxiliary modulus/series
cutoffs below are rational bounds on the full complex circle |z|=2.
"""
from fractions import Fraction as Q
from math import comb,isqrt,factorial
import argparse
import shifted_d5_cutoff15 as C
from transport15 import PARAM,node,signed_coeff,cos_bounds,PI_HI,powceil,sqrt_up

def ceil(x):return -(-x.numerator//x.denominator)
def bits(x):
 # 2^bits >= max(1,x)
 return max(0,ceil(x).bit_length())
def analytic_bounds(d,j):
 N,J,*_=PARAM[d];V,a=node(d,j);p=Q(d-1,2);den=N+a
 assert a>0 and N>a
 eps=2/(N-a);dif=2*a*V/den;v=V+dif;vmin=V-dif;r=2*V/den
 assert eps<1 and r<1 and vmin>1
 cl,ch=cos_bounds(d,0)
 # Leading torus integrand: first logarithmic term is at most d*c*V+d*dif.
 err=d*dif+Q(d,2)*v*v*eps/(1-r)
 # Lower powers: bound |s/epsilon| <= vmax*r^((d-k)/k), |s|<=r^(d/k).
 sr=powceil(r,d,d-1);sv=powceil(r,1,d-1)
 assert sr<1
 low=max(Q(0),(d-1)*v*sv/(1-sr)-d*cl*V)
 pref=sqrt_up(Q(d))*(2*PI_HI*V)**(int(p))*(sqrt_up(2*PI_HI*V) if d%2==0 else 1)
 # Factorial bounds sum of absolute signed coefficients, exactly.
 coeff=factorial(d)
 deriv=((1+(d-1)*eps)/(1-r))**(d-1) if j==J else Q(1)
 inv=Q(1)
 mode=Q(0)
 if j==J:
  inv=(1+r)**(d-1)*sum((1+r)**l for l in range(d))/d
  inv*=((1+1/vmin)/(1-Q(d-1,d)*eps))**(d-1)
  mode=err+(d-1)*r/(1-r)+p*(2*a/den)/(1-2*a/den)
 # e^x <= 2^(3x/2), since ln(2)>2/3. Include all normalizations,
 # signed sums, projections and amplitude terms, with a factor 64 slack.
 H=ceil(Q(3,2)*max(err,low,mode))+bits(pref)+bits(coeff)+bits(deriv)+bits(inv)+6
 P=H+100;B=max(768,4*P+256)
 # Bound omitted n-tail on the circle. Dyadic upward recurrence at 384 bits.
 T=1<<384;term=T;n=0;target=100+bits(coeff)+bits(inv)+bits(deriv)
 assert target<384
 l=d-1 if j==J else 0
 while True:
  n+=1;rat=(v*(1+(n-1)*eps)/n)**d
  term=ceil(Q(term)*rat)
  next_ratio=(v*(1+n*eps)/(n+1))**d*Q(n+1,n)**l
  if next_ratio<Q(1,2) and 2*term*(d*n)**l < Q(T,2**target):break
  assert n<3000
 return P,B,n-1,H

def setup(d,j):
 global D,N0,J,P,B,TERMS,S,Z,ONE,CZ,CO,p
 D=d;N0,J,*_=PARAM[d];p=Q(d-1,2)
 P,B,TERMS,H=analytic_bounds(d,j)
 C.D,C.N0,C.J,C.P,C.B=D,N0,J,P,B
 C.S=1<<B;C.Z=(0,0);C.ONE=(C.S,C.S);C.CZ=(C.Z,C.Z);C.CO=(C.ONE,C.Z)
 C.TAIL=1<<(B-80)
 # Truncation error < 2^-98, strictly below the required 2^-80 margin.
 C.PI=C.sub(C.mulq(C.atan_inv(5),16),C.mulq(C.atan_inv(239),4))
 C.COS,C.SIN=C.trig(C.mulq(C.PI,1,D))
 S,Z,ONE=C.S,C.Z,C.ONE;CZ,CO=C.CZ,C.CO
 C.bern=bern_fast
 print('PARAM',d,j,'H',H,'P',P,'bits',B,'terms',TERMS,flush=True)
rat,add,sub,mulq,mul,div,sqrt=C.rat,C.add,C.sub,C.mulq,C.mul,C.div,C.sqrt

def bern_fast(v):
 b=[mulq(t,1,comb(P,j)) for j,t in enumerate(v)]
 for k in range(P):
  for i in range(P,k,-1):b[i]=add(b[i],b[i-1])
 return b

def expi(a):
 assert 0<=a[0]
 lim=4*(-(-a[1]//S))+200
 t=s=ONE
 for n in range(1,lim+1):t=mulq(mul(t,a),1,n);s=add(s,t)
 return(s[0],s[1]+2*mulq(mul(t,a),1,lim+1)[1])

def linmul(v,k):
 n,d=k.numerator,k.denominator
 return [v[0]]+[add(v[i],mulq(v[i-1],n,d)) for i in range(1,len(v))]

def lindiv(v,k):
 n,d=k.numerator,k.denominator;q=[v[0]]
 for i in range(1,len(v)):q.append(sub(v[i],mulq(q[-1],n,d)))
 return q

def f_series(v,a,k,derivs):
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
 den=N0+a;om=(C.COS,C.SIN);c=C.cq(om,v/den);b=rat(a/den)
 bc=[ONE];cc=[CO]
 for _ in range(P+1):bc.append(mul(bc[-1],b));cc.append(C.cm(cc[-1],c))
 delta=[CZ]
 for i in range(1,P+1):
  delta.append(C.ca(C.cs(C.cq(cc[i+1],D*den/(i+1)),C.cq(cc[i],(D*a+D-1)/i)),(mulq(bc[i],p/i),Z)))
 phase=sub(mulq(C.SIN,D*v),mulq(C.PI,p/D+j));c0=C.trig(phase)
 if j%2:c0=C.cn(c0)
 L=C.exps(delta,c0);amp=C.exps([(q[0],Z) for q in delta],CO)
 return L,[q[0] for q in amp]

def inverse_project(f,v,a,M):
 den=N0+a;b=a/den;y=[[div(t,M) for t in row] for row in f];h=[]
 for m in range(D):
  z=C.zero()
  for l in range(m+1):
   u=m-l;fac=Q(comb(m,l))*(D*v)**(-u)
   for i in range(u):fac*=p-i
   if not fac:continue
   w=y[l][:]
   for _ in range(u):w=lindiv(w,-b)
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

def one(d,j):
 setup(d,j);v,a=node(d,j);f=f_series(v,a,D,D-1 if j==J else 0)
 b=mulq(C.PI,2*v);power=ONE
 for _ in range(int(p)):power=mul(power,b)
 if p.denominator==2:power=mul(power,sqrt(b))
 M=div(expi(mulq(C.COS,D*v)),mul(sqrt(rat(D)),power));assert M[0]>S
 h=f[0][:];co=signed_coeff(D)
 for k in range(1,D):h=[add(x,mulq(y,co[k])) for x,y in zip(h,f_series(v,a,k,0)[0])]
 C.positive([mulq(div(x,M),(-1)**j) for x in h],f'edge {D} {j}')
 if j==J:
  L,amp=modes(v,a,j);U=inverse_project(f,v,a,M)
  for q in range(D):
   target=L if q==0 else [(z[0],C.neg(z[1])) for z in L] if q==D-1 else [CZ]*(P+1)
   err=[C.cs(x,y) for x,y in zip(U[q],target)]
   for comp in (0,1):
    for sign in (-1,1):C.positive([add(mulq(x,1,85),mulq(y[comp],sign)) for x,y in zip(amp,err)],f'projected start {D} {q} {comp} {sign}')

def main():
 ap=argparse.ArgumentParser();ap.add_argument('d',type=int,choices=PARAM);ap.add_argument('--first',type=int,default=1);ap.add_argument('--last',type=int);args=ap.parse_args()
 last=args.last or PARAM[args.d][1];assert 1<=args.first<=last<=PARAM[args.d][1]
 for j in range(args.first,last+1):one(args.d,j)
 print('CERTIFICATE PASS',args.d,args.first,last,flush=True)
if __name__=='__main__':main()
