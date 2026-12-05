import numpy as np
from fractions import Fraction as F
from scipy.linalg import solve, lu_factor, lu_solve
from time import monotonic
N=28; DT=np.longdouble
assert np.finfo(DT).nmant>=63
def exact(x):
 a=np.asarray(x,dtype=DT);assert a.size==1;return F(*a.ravel()[0].as_integer_ratio())

def mulpoly(a,b):
 c=[F(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def polydiff(a,b):
 c=[F(0)]*max(len(a),len(b))
 for i,x in enumerate(a):c[i]+=x
 for i,x in enumerate(b):c[i]-=x
 return c

def prod(nodes):
 p=[F(1)]
 for z in nodes:p=mulpoly(p,[-z,F(1)])
 return p

def down(x):return np.nextafter(x,-np.inf)
def up(x):return np.nextafter(x,np.inf)
def iv(x):return (np.asarray(x,dtype=DT),)*2

def qiv(x):
 y=DT(str(x.numerator))/DT(str(x.denominator));l=y;u=y
 while exact(l)>x:l=np.nextafter(l,-np.inf)
 while exact(u)<x:u=np.nextafter(u,np.inf)
 return l,u
def qarr(xs):
 a=np.asarray([qiv(x) for x in xs]);return a[:,0],a[:,1]

def add(a,b):return down(a[0]+b[0]),up(a[1]+b[1])
def sub(a,b):return down(a[0]-b[1]),up(a[1]-b[0])
def pmul(a,b):
 assert np.all(a[0]>=0) and np.all(b[0]>=0)
 return np.maximum(0,down(a[0]*b[0])),up(a[1]*b[1])
def mul(a,b):
 x=a[0]*b[0];y=a[0]*b[1];z=a[1]*b[0];w=a[1]*b[1]
 return down(np.minimum(np.minimum(x,y),np.minimum(z,w))),up(np.maximum(np.maximum(x,y),np.maximum(z,w)))
def pdiv(a,b):
 assert np.all(a[0]>=0) and np.all(b[0]>0)
 return np.maximum(0,down(a[0]/b[1])),up(a[1]/b[0])
def clamp(a):return np.maximum(a[0],0),np.maximum(a[1],0)
def psqrt(a):
 assert np.all(a[0]>=0)
 l=np.maximum(DT(0),down(np.sqrt(a[0])));u=up(np.sqrt(a[1]))
 while np.any((l>0)&(up(l*l)>a[0])):l=np.where((l>0)&(up(l*l)>a[0]),np.maximum(DT(0),down(l)),l)
 while np.any(down(u*u)<a[1]):u=np.where(down(u*u)<a[1],up(u),u)
 return l,u
def cubehalf(a):return pmul(a,psqrt(a))
def pair_sum(a,axis=-1):
 l,h=a;l=np.moveaxis(l,axis,-1);h=np.moveaxis(h,axis,-1)
 while l.shape[-1]>1:
  m=l.shape[-1]//2;ll=down(l[...,:2*m:2]+l[...,1:2*m:2]);hh=up(h[...,:2*m:2]+h[...,1:2*m:2])
  if l.shape[-1]%2:ll=np.concatenate((ll,l[...,-1:]),axis=-1);hh=np.concatenate((hh,h[...,-1:]),axis=-1)
  l,h=ll,hh
 return l[...,0],h[...,0]
zs=[F(round(10**15*np.cos((2*j+1)*np.pi/(2*N))),10**15) for j in range(N)]
P=prod(zs);T0=[F(1)];T1=[F(0),F(1)]
for j in range(2,N+1):T0,T1=T1,polydiff([F(0)]+[2*x for x in T1],T0)
assert sum(abs(x) for x in polydiff(P,[x*F(1,2**(N-1)) for x in T1]))<=F(1,2**(N-1))
L=[]
for i,z in enumerate(zs):
 p=prod(zs[:i]+zs[i+1:]);d=F(1)
 for j,w in enumerate(zs):
  if i!=j:d*=z-w
 L.append([x/d for x in p])
xx=iv(np.arange(-4096,4097)/4096);leb=np.zeros(8193,dtype=DT)
BG=[]
for p in L:
 a=iv(np.zeros(8193,dtype=DT))
 for c in reversed(p):a=add(mul(a,xx),qiv(c))
 bound=max(np.max(abs(a[0])),np.max(abs(a[1])))
 assert bound < 2*(1-(N-1)**2/4096)
 leb=up(leb+np.maximum(abs(a[0]),abs(a[1])));BG.append(a)
assert np.max(leb)<5*(1-(N-1)**2/4096)
BG=tuple(np.array([a[j] for a in BG]) for j in range(2));LEB=5;M=[]
for p in L:
 row=[]
 for q in L:
  v=mulpoly(p,q);row.append(sum((2*c/F(j+1) for j,c in enumerate(v) if j%2==0),F(0)))
 M.append(row)
MI=tuple(z.reshape(N,N) for z in qarr([x for row in M for x in row]));MF=(MI[0]+MI[1])/2
r=np.sqrt(DT(3));h=2-r

def refl(p):return (1-r*p)/(r+p)
def jac(p):return 4/(r+p)**2

def J(p,q):
 B=p*p*(1-r*q+q*q)+p*q*(1-r*q)+q*q
 return q*q*(r-q)**2*(1+p*p)**1.5/(8*(1+q*q)**1.5*B**1.5)
def kern(x,y):
 p=h*x;q=h*y;pr=refl(p);qr=refl(q)
 return h*(J(p,q)+J(pr,q)+jac(q)*(J(p,qr)+J(pr,qr)))

def discover():
 A=np.empty((K,K),dtype=DT)
 for i in range(0,K,64):
  v=kern(xf[i:i+64,None],xf[None,:]).reshape(-1,C,N)
  A[i:i+64]=(v@MF*df[None,:,None]).reshape(-1,K)
 A.flat[::K+1]+=1
 lu,piv=lu_factor(A.astype(np.float64));z=lu_solve((lu,piv),np.ones(K)).astype(DT)
 for _ in range(4):
  rr=1-A@z;z+=lu_solve((lu,piv),rr.astype(np.float64)).astype(DT)
 return z
RI=psqrt(iv(3.));HI=sub(iv(2.),RI)
def refi(p):return pdiv(clamp(sub(iv(1.),pmul(RI,p))),add(RI,p))
def jaci(p):return pdiv(iv(4.),pmul(add(RI,p),add(RI,p)))
def qfactors(q):
 q2=pmul(q,q);v=sub(iv(1.),pmul(RI,q));aa=add(v,q2);assert np.all(aa[0]>0)
 dd=pmul(q,clamp(v));nn=pmul(q2,pmul(sub(RI,q),sub(RI,q)));den=pmul(iv(8.),cubehalf(add(iv(1.),q2)))
 return aa,dd,q2,pdiv(nn,den)
def pfactors(p):
 p2=pmul(p,p);return p,p2,cubehalf(add(iv(1.),p2))
def Ji(P,Q):
 p,p2,n=P;a,d,q2,v=Q;B=add(add(pmul(p2,a),pmul(p,d)),q2)
 return pdiv(pmul(n,v),cubehalf(B))
def shape(a,kind):return tuple(x[:,None] if kind=='p' else x[None,:] for x in a)
def setup(delta):
 global e,mid,rad,X,xf,xi,di,df,C,K,Q,Qr,Qj
 e=[delta]
 while e[-1]<1:e.append(min(F(1),5*e[-1]/4))
 mid=[(a+b)/2 for a,b in zip(e[:-1],e[1:])];rad=[(b-a)/2 for a,b in zip(e[:-1],e[1:])]
 X=[m+d*z for m,d in zip(mid,rad) for z in zs];xi=qarr(X);xf=(xi[0]+xi[1])/2;di=qarr(rad);df=(di[0]+di[1])/2
 C=len(mid);K=C*N
 q=pmul(HI,xi);qr=refi(q);qj=jaci(q)
 Q=tuple(shape(a,'q') for a in qfactors(q));Qr=tuple(shape(a,'q') for a in qfactors(qr));Qj=shape(qj,'q')
def ki(x):
 p=pmul(HI,x);pr=refi(p);P=tuple(shape(a,'p') for a in pfactors(p));Pr=tuple(shape(a,'p') for a in pfactors(pr))
 return pmul(HI,add(add(Ji(P,Q),Ji(Pr,Q)),pmul(Qj,add(Ji(P,Qr),Ji(Pr,Qr)))))
def verify(z):
 assert len(z)==K and np.all(np.isfinite(z))
 zz=z.reshape(C,N);z0=zz[:,:1];diff=sub(iv(zz),iv(z0));diffmax=np.max(np.maximum(abs(diff[0]),abs(diff[1])),axis=1)
 sup=np.max(up(abs(z0[:,0])+up(LEB*diffmax)));low=down(z0[:,0]-up(LEB*diffmax));high=up(z0[:,0]+up(LEB*diffmax));print('candidate sup',sup,'min lower',np.min(low),'first cell upper',high[0],flush=True);assert sup<2
 a=mul(iv(zz[:,None,:]),(MI[0][None,:,:],MI[1][None,:,:]));a=pair_sum(a);a=mul(a,(di[0][:,None],di[1][:,None]));weights=tuple(v.reshape(1,K) for v in a)
 maxerr=DT(0)
 for i in range(0,K,32):
  j=min(K,i+32);k=ki((xi[0][i:j],xi[1][i:j]));s=pair_sum(mul(k,weights));err=sub(add(iv(z[i:j]),s),iv(1.));r=pmul((np.maximum(abs(err[0]),abs(err[1])),)*2,psqrt((xi[0][i:j],xi[1][i:j])))
  maxerr=max(maxerr,np.max(r[1]))
 bound=exact(maxerr)+F(8,5)*F(32768,7**N);residual=F(6,5)*(LEB*bound+F(8*201,7**N));error=5*residual
 print('max weighted node residual',maxerr,'weighted h error <=',float(error),flush=True)
 # For positivity use dense grid and Markov bound on h0-z0, not h0 itself.
 lower=[]
 for i in range(C):
  q=mul((diff[0][i,:,None],diff[1][i,:,None]),BG);g=add(iv(z0[i,0]),pair_sum(q,axis=0))
  ll=down(np.min(g[0])-up(up(LEB*diffmax[i])*(N-1)**2/DT(4096)))
  lower.append(ll)
 print('Markov lower bound',min(lower),flush=True)
 assert exact(min(lower))>F(3,1000)
 return error,weights,low,high

def gap_function(delta,weights):
 # Integrate t*(1-T_delta h)(delta*t)/(1+(H*delta*t)^2)^(3/2), using 8 cells in t.
 # t in [0,1] and integration-variable y>=delta, kernel nonsingular in t.
 tm=[F(2*i+1,16) for i in range(8)];td=F(1,16)
 tt=[m+td*z for m in tm for z in zs];ti=qarr(tt);xx=pmul(qiv(delta),ti)
 raw=sub(iv(1),pair_sum(mul(ki(xx),weights)))
 den=cubehalf(add(iv(1),pmul(pmul(HI,xx),pmul(HI,xx))))
 vals=mul(raw,pdiv(ti,den))
 # Integral of the Lagrange basis in each cell is exact rational.
 b=[td*sum((2*c/F(j+1) for j,c in enumerate(p) if j%2==0),F(0)) for p in L]
 bi=qarr(b*8);ans=pair_sum(mul(vals,bi))
 # Gap node y-interpolation error: relative <=32768/7^N, row integral <20,
 # |h0|<2, t/(1+p²)^1.5<=1. L1 sum of weights <=5.
 # Entire gap integrand complex bound 5000 on radius 1/2 about each t-cell center.
 # Cauchy interpolation remainder <=(32/7)*5000/14^N.
 qe=F(200)*F(32768,7**N)+F(32*5000,7*14**N)
 return ans,qe

def widen(a,e):
 b=qiv(e)[1];return down(a[0]-b),up(a[1]+b)
def pos(x):return exact(x[0])>0

def normalization(weights,error,removed):
 p=pmul(HI,xi);q=refi(p);p2=pmul(p,p);q2=pmul(q,q)
 D=pdiv(pmul(iv(2),HI),add(iv(1),p2));V=add(iv(2),pmul(iv(4),add(pdiv(p,psqrt(add(iv(1),p2))),pdiv(q,psqrt(add(iv(1),q2))))))
 # Integral h0 D and h0 D V; analytic complex bounds 1 and 20 on disks |z-m|=m/2.
 # Uniform interpolation errors <=8 A/7^N and candidate sup<2.
 b=pair_sum(mul(D,weights));v=pair_sum(mul(pmul(D,V),weights))
 b=widen(b,F(16,7**N)+2*error+removed);v=widen(v,F(320,7**N)+12*error+6*removed)
 k=sub(iv(8),v);C0=pdiv(iv(1),add(pmul(iv(3),k),pmul(iv(6),b)));a=pmul(C0,k);energy=add(a,pmul(iv(8),C0))
 return C0,a,energy,b,v

def edge(z,delta_lo,delta_hi,error):
 # Left endpoint of first cell, use exact polynomial values and derivative plus Markov remainder.
 p0=qarr([sum(c*(-1)**j for j,c in enumerate(p)) for p in L]);p1=qarr([sum(j*c*(-1)**(j-1) for j,c in enumerate(p) if j) for p in L])
 h0=pair_sum(mul(iv(z[:N]),p0));d=pair_sum(mul(iv(z[:N]),p1));width=delta_hi-delta_lo
 zeta=width/rad[0];zz=(DT(0),qiv(zeta)[1]);v=add(h0,mul(d,zz))
 # |p''| <= (N-1)^4*2 via two Markov bounds; weighted error divided by sqrt(delta_lo)>1/37.
 return widen(v,(N-1)**4*zeta*zeta+37*error)

def ell(delta_lo,delta_hi):
 p=pmul(HI,(qiv(delta_lo)[0],qiv(delta_hi)[1]));p2=pmul(p,p);p3=pmul(p,p2);p5=pmul(p3,p2);p7=pmul(p5,p2);a=add(sub(p,pdiv(p3,iv(3))),sub(pdiv(p5,iv(5)),pdiv(p7,iv(7))))
 return widen(pmul(iv(2),a),F(1,10**30))

def show(a):return tuple(np.format_float_scientific(np.asarray(x).ravel()[0],precision=20) for x in a)

if __name__=='__main__':
 import sys
 dlo=F('0.0007708517254161');dhi=F('0.0007708517254169');width=dhi-dlo
 assert dlo>F(1,37**2) and dhi<F(1,1000)
 # K<=.9/y+11 for real gap x<=delta<=y, and sqrt(x)K<=.9/sqrt(y)+11 for all x,y.
 # Thus weighted row integral on gap <=.9*2*37+22<90; perturbation strip bound <45.
 assert F(9,10)*2*37+22<90 and F(9,10)*37+11<45
 ans=[]
 for delta in [dlo,dhi]:
  setup(delta);print('delta',delta,'cells',C,'nodes',K,flush=True)
  z=discover();er,w,lo,hi=verify(z);assert er<F(7,10**17)
  g,qe=gap_function(delta,w);v=widen(g,qe+45*er)
  print('certified gap functional',show(v),flush=True);ans.append(v)
  if delta==dlo: zl=z.copy();erl=er;wl=w;assert exact(hi[0])<F(52,1000)
 assert ans[0][1]<0<ans[1][0]
 setup(dlo)
 # Strip perturbation: h_dlo<=.053 on removed interval, first cell. Restriction inverse norm<=5.
 assert width<e[1]-e[0]
 err=erl+5*width*45*F(53,1000);assert 37*err<F(1,10**9)
 C0,a,E,b,v=normalization(wl,err,width*F(53,1000));he=edge(zl,dlo,dhi,err);jump=pmul(C0,he);el=ell(dlo,dhi)
 assert pos(he) and pos(a) and pos(C0)
 print('ell',show(el),'edge h',show(he),'C',show(C0),'jump',show(jump),'M+',show(E),'vertex',show(a),flush=True)
 # Exact decimal target enclosures.
 for actual,lower,upper in [(el,'0.0004130981887441','0.0004130981887446'),(jump,'0.00046509814413','0.00046509814420'),(E,'0.66752773643232','0.66752773643242')]:
  assert F(lower)<exact(actual[0])<=exact(actual[1])<F(upper),(show(actual),lower,upper)
 print('PASS: free-boundary bracket, strict density positivity, jump and energy enclosures',flush=True)
