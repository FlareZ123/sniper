"""Independent interval certificate for the Reuleaux corner Mellin residue.
All proposal values (NumPy/SciPy) are checked with outward binary64 bounds.
"""
import math
from fractions import Fraction as F
import numpy as np
from scipy.linalg import solve

N=18
DOWN=lambda x:np.nextafter(x,-np.inf)
UP=lambda x:np.nextafter(x,np.inf)

def I(x):
 x=np.asarray(x,dtype=np.float64);return x,x

def exact(q):
 q=F(q);v=float(q);f=F(v)
 l,h=(DOWN(v) if f>q else v, UP(v) if f<q else v)
 assert F(float(l))<=q<=F(float(h))
 return l,h

def vec(qs):
 a=np.array([exact(q) for q in qs]);return a[:,0],a[:,1]

def A(a,b):return DOWN(a[0]+b[0]),UP(a[1]+b[1])
def S(a,b):return DOWN(a[0]-b[1]),UP(a[1]-b[0])
def M(a,b):
 p=a[0]*b[0];q=a[0]*b[1];r=a[1]*b[0];s=a[1]*b[1]
 return DOWN(np.minimum(np.minimum(p,q),np.minimum(r,s))),UP(np.maximum(np.maximum(p,q),np.maximum(r,s)))
def Q(a):
 l,h=a;return np.maximum(0,DOWN(np.where(l>0,l*l,np.where(h<0,h*h,0)))),UP(np.maximum(l*l,h*h))
def V(a):
 assert np.all((a[0]>0)|(a[1]<0));return DOWN(1/a[1]),UP(1/a[0])
def D(a,b):return M(a,V(b))
def R(a):
 assert np.all(a[0]>=0);return DOWN(np.sqrt(a[0])),UP(np.sqrt(a[1]))
def P(a):return M(a,R(a))
def clip(a,l=0):return np.maximum(a[0],l),a[1]
def ab(a):return np.maximum(abs(a[0]),abs(a[1]))
def sm(a,axis=-1):
 l=np.moveaxis(a[0],axis,-1);h=np.moveaxis(a[1],axis,-1)
 while l.shape[-1]>1:
  n=l.shape[-1];k=n//2
  ll=DOWN(l[...,:2*k:2]+l[...,1:2*k:2]);hh=UP(h[...,:2*k:2]+h[...,1:2*k:2])
  if n%2:ll=np.concatenate((ll,l[...,-1:]),axis=-1);hh=np.concatenate((hh,h[...,-1:]),axis=-1)
  l,h=ll,hh
 return l[...,0],h[...,0]
def axis(a,i):return tuple(np.expand_dims(v,i) for v in a)
def sl(a,s):return tuple(v[s] for v in a)
def mid(a):return (a[0]+a[1])/2
ONE=I(1);TWO=I(2);THREE=I(3);FOUR=I(4);C=I(3/8);r=R(THREE);H=S(TWO,r)

def ref(p):return D(S(ONE,M(r,p)),A(r,p))
def jac(q):return D(FOUR,Q(A(r,q)))
def J(p,q):
 # Actual arguments are in [0,1/sqrt(3)], and 1-rq>=0.
 h=clip(S(ONE,M(r,q)));b=clip(A(h,Q(q)),1/3-2**-54)
 B=A(A(M(Q(p),b),M(M(p,q),h)),Q(q))
 return D(M(M(Q(q),Q(S(r,q))),P(A(ONE,Q(p)))),M(I(8),M(P(A(ONE,Q(q))),P(B))))
def Kp(p,q):
 pp=ref(p);qq=ref(q)
 return A(A(J(p,q),J(pp,q)),M(jac(q),A(J(p,qq),J(pp,qq))))
def K(x,y):return M(H,Kp(M(H,x),M(H,y)))
def E(x,y):
 # Stable rationalized direct remainder; no subtraction of O(1/y) terms.
 p=M(H,x);q=M(H,y);pp=ref(p);qq=ref(q)
 x2=Q(x);y2=Q(y);xy=M(x,y);den=A(A(x2,xy),y2)
 k0=D(M(C,y2),P(den));u=D(q,r)
 d=D(M(Q(H),S(x2,y2)),A(ONE,Q(q)))
 v=D(S(M(M(r,H),M(xy,A(x,y))),M(Q(H),Q(xy))),den)
 U=A(ONE,d);W=S(ONE,v);Us=R(U);Ws=R(W)
 A1m=M(u,S(u,TWO));A2=P(U);A3=V(P(W))
 A2m=D(M(d,A(A(U,Us),ONE)),A(Us,ONE))
 A3m=D(M(v,A(A(W,Ws),ONE)),M(P(W),A(Ws,ONE)))
 direct=M(k0,A(A(M(M(A1m,A2),A3),M(A2m,A3)),A3m))
 return A(direct,M(H,A(J(pp,q),M(jac(q),A(J(p,qq),J(pp,qq))))))

def schur():
 # Physical-coordinate row enclosure, ratio 21/20, with a tiny initial q cell.
 def ed(a,b):
  z=[F(a)]
  while z[-1]<b:z.append(min(b,z[-1]*F(21,20)))
  return z
 b=F(67,250);ps=ed(F(1,10**12),b);qs=[F(0)]+ed(F(1,10**24),b)
 pl=vec(ps[:-1])[0];ph=vec(ps[1:])[1];ql=vec(qs[:-1])[0];qh=vec(qs[1:])[1]
 q=(ql,qh);weights=M(TWO,S(R(vec(qs[1:])),R(vec(qs[:-1]))));maxrow=0
 for i in range(0,len(pl),32):
  p=(pl[i:i+32,None],ph[i:i+32,None]);k=Kp(p,axis(q,0));row=M(R(I(p[1][:,0])),sm(M(k,axis(weights,0)),axis=1))[1]
  maxrow=max(maxrow,float(np.max(row)))
 assert maxrow<.8,(maxrow,len(pl),len(ql))
 print('Schur PASS',len(pl),len(ql),maxrow,flush=True)

# Exact rational interpolation structure.
def pmul(p,q):
 c=[F(0)]*(len(p)+len(q)-1)
 for i,a in enumerate(p):
  for j,b in enumerate(q):c[i+j]+=a*b
 return c

def polys(n):
 z=sorted(F(round(math.cos(math.pi*(j+.5)/n)*2**40),2**40) for j in range(n))
 prod=[F(1)]
 for t in z:prod=pmul(prod,[-t,F(1)])
 t0=[F(1)];t1=[F(0),F(1)]
 for k in range(2,n+1):
  t2=[F(0)]+[2*v for v in t1]
  for i,v in enumerate(t0):t2[i]-=v
  t0,t1=t1,t2
 assert sum(abs(a-b/2**(n-1)) for a,b in zip(prod,t1))<=F(1,2**(n-1))
 ls=[]
 for i,t in enumerate(z):
  p=[F(1)];den=F(1)
  for j,u in enumerate(z):
   if i!=j:p=pmul(p,[-u,F(1)]);den*=t-u
  ls.append([a/den for a in p])
 # Interval Horner at dyadic grid, then Markov to all [-1,1].
 grid=I(np.arange(-2048,2049)/2048);L=I(np.zeros(4097))
 for p in ls:
  v=I(np.zeros(4097))
  for c in reversed(p):v=A(M(v,grid),exact(c))
  L=A(L,I(ab(v)))
 assert np.max(L[1])<5*(1-F((n-1)**2,2048))
 def integ(p):return sum((a*F(2,i+1) for i,a in enumerate(p) if i%2==0),F(0))
 weights=[integ(p) for p in ls]
 G=[[None]*n for _ in range(n)]
 for i in range(n):
  for j in range(i+1):G[i][j]=G[j][i]=integ(pmul(ls[i],ls[j]))
 print('polynomial PASS',n,'Leb grid',np.max(L[1]),flush=True)
 return z,weights,G

def grid(eps,z):
 edges=[F(eps)]
 while edges[-1]<1:edges.append(min(F(1),edges[-1]*F(5,4)))
 m=[(a+b)/2 for a,b in zip(edges,edges[1:])];d=[(b-a)/2 for a,b in zip(edges,edges[1:])]
 assert all(9*v<=u for u,v in zip(m,d))
 xx=[u+v*t for u,v in zip(m,d) for t in z]
 return xx,d,m

def candidate(z,G):
 xx,dd,mm=grid(F(1,2**70),z);X=vec(xx);x=mid(X);d=np.array([float(v) for v in dd]);g=np.array(G,dtype=float);n=len(z);sz=len(x);mat=np.empty((sz,sz))
 # Independent float proposal; interval residual below is authoritative.
 def Kfloat(x,y):
  rr=np.sqrt(3);hh=2-rr;p=hh*x;q=hh*y
  pp=(1-rr*p)/(rr+p);qq=(1-rr*q)/(rr+q)
  def jf(p,q):
   b=p*p*(1-rr*q+q*q)+p*q*(1-rr*q)+q*q
   return q*q*(rr-q)**2*(1+p*p)**1.5/(8*(1+q*q)**1.5*b**1.5)
  return hh*(jf(p,q)+jf(pp,q)+4/(rr+q)**2*(jf(p,qq)+jf(pp,qq)))
 for i in range(0,sz,32):
  k=Kfloat(x[i:i+32,None],x[None,:]);mat[i:i+32]=((k.reshape(-1,len(d),n)@g)*d[None,:,None]).reshape(-1,sz)
 mat.flat[::sz+1]+=1
 h=solve(mat,np.ones(sz),assume_a='gen');del mat
 assert np.all(np.isfinite(h))
 hq=[F(float(v)) for v in h];weights=[];bound=0
 for k,v in enumerate(dd):
  y=hq[k*n:(k+1)*n];b=abs(y[0])+5*max(abs(t-y[0]) for t in y);assert b<2
  bound=max(bound,float(b))
  weights.extend(v*sum((gij*t for gij,t in zip(row,y)),F(0)) for row in G)
 W=vec(weights);maxres=0
 for i in range(0,sz,32):
  Xi=sl(X,slice(i,i+32));ki=K(axis(Xi,1),axis(X,0));vi=sm(M(ki,axis(W,0)),axis=1)
  res=M(R(Xi),A(S(I(h[i:i+32]),ONE),vi));maxres=max(maxres,float(np.max(ab(res))))
 # Relative kernel interpolation error 512*8 times 8/7^n.
 eta=F(32768,7**n);node=F(maxres)+F(8,5)*eta
 whole=F(6,5)*(5*node+F(8*201,7**n))
 # On [0,eps], h0=0 and |Th0|<=2(3 log(1/eps)+11), log(1/eps)<70.
 tiny=F(1,2**35)*(1+2*(3*70+11))
 e=5*max(whole,tiny)
 assert e<F(1,10**6),(float(e),maxres)
 print('density PASS',sz,'sup',bound,'node residual',maxres,'weighted error',float(e),flush=True)
 return X,W,e

# Certified complex powers at rational positive nodes via interval log and Taylor.
def cpow_nodes(T,a,b):
 # Exact dyadic range reduction of the input interval, using a common integer
 # exponent from frexp(lower).  Powers of two scale exactly here.
 _,k=np.frexp(T[0]);k=k-1
 U=(np.ldexp(T[0],-k),np.ldexp(T[1],-k))
 assert np.all(U[0]>=1) and np.all(U[1]<=2+2**-50)
 def logseries(z):
  q=D(S(z,ONE),A(z,ONE));q2=Q(q);v=q;s=I(np.zeros_like(q[0]))
  for j in range(28):s=A(s,D(M(TWO,v),I(2*j+1)));v=M(v,q2)
  # At |q| <= 0.334 the absolute omitted sum is < 1e-26.
  assert np.max(ab(q))<.334
  return A(s,(-1e-26,1e-26))
 logi=A(logseries(U),M(I(k),logseries(TWO)))
 X=M(exact(-(a+1)/128),logi);Y=M(exact(-b/128),logi)
 assert np.max(UP(ab(X)+ab(Y)))<.5
 def cmul(x,y):return S(M(x[0],y[0]),M(x[1],y[1])),A(M(x[0],y[1]),M(x[1],y[0]))
 s=(ONE,I(0));v=s
 for j in range(1,23):
  v=cmul(v,(X,Y));v=(D(v[0],I(j)),D(v[1],I(j)));s=(A(s[0],v[0]),A(s[1],v[1]))
 s=(A(s[0],(-1e-28,1e-28)),A(s[1],(-1e-28,1e-28)))
 for j in range(7):s=cmul(s,s)
 return s

def numerator(X,W,e,z,weights):
 a=F(434580909082974,10**15);b=F(372901481658448,10**15)
 # Direct bounded functional at alpha0; omit x>=1 model term with analytic <=.1.
 # E0 and g0 evaluations use signed integrated basis weights for h0.
 E0=E(I(0),X);e0=sm(M(E0,W));xx,dd,mm=grid(F(1,2**40),z);Y=vec(xx)
 vals=[]
 for i in range(0,len(xx),32):
  Yi=sl(Y,slice(i,i+32));di=S(axis(E0,0),E(axis(Yi,1),axis(X,0)));v=sm(M(di,axis(W,0)),axis=1)
  vals.extend(zip(v[0],v[1]))
 # Complex powers are outward intervals; only real numerator needed.
 pw=cpow_nodes(Y,a,b)[0]
 # exact weights for interpolation in x; real-part sum.
 wx=vec([d*w for d in dd for w in weights]);gv=(np.array([p[0] for p in vals]),np.array([p[1] for p in vals]))
 main=sm(M(M(wx,pw),gv));invreal=exact(a/(a*a+b*b));Nreal=A(M(S(e0,ONE),invreal),main)
 print('numerator discrete',e0,main,Nreal,flush=True)
 # Conservative analytic error ledger (proved in companion text).
 # Density error from bounded weighted numerator functional: <= (61+2000/.06)*e.
 density=(F(61)+F(2000)/F(6,100))*e
 # x<2^-40 tail for h0: |g0(x)|<=1000*x*(1+log(1/x)); delta^.56 <2^-22.
 trunc=F(1000,2**22)*(F(41)/F(56,100)+1/F(56,100)**2)
 # y interpolation: E0-E <= 40000 in the disks, ||h0||∞<2, error 640000/7^n.
 # Discrete outer weights abs sum times |x^-alpha-1| <= 5*1.5^2 * integral delta^(-a-1) <= 5*3*2^18/.43.
 yerr=F(640000,7**len(z))*(F(15)*2**18/F(43,100)+F(1)/F(43,100))
 # x interpolation: |g0(z)|<=80000; power <=6 m^(-a-1). Sum cell length*m^(-a-1) <=3*2^18/.43.
 xerr=F(8*480000,7**len(z))*F(3)*2**18/F(43,100)
 tail=F(1,10);rootmove=F(1,1000)
 err=density+trunc+yerr+xerr+tail+rootmove
 assert F(float(Nreal[1]))+err<-1,(float(err),Nreal)
 print('numerator PASS', 'errors',list(map(float,(density,trunc,yerr,xerr,tail,rootmove))), 'upper',float(F(float(Nreal[1]))+err),flush=True)

if __name__=='__main__':
 z,weights,G=polys(N)
 schur()
 X,W,e=candidate(z,G)
 numerator(X,W,e,z,weights)
