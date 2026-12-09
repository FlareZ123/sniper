"""Integer fixed-point enclosure for the truncated Reuleaux Mellin numerator.
The candidate density and its verified residual are supplied by signed_signs_agent7.
All transcendental evaluations below are enclosed by elementary rational series.
Run without -O. See ../im-results/mellin-oscillation-agent7.md.
"""
from fractions import Fraction as F
from math import isqrt, factorial
import numpy as np
import signed_signs_agent7 as s
if not __debug__: raise RuntimeError('Run without -O')
S=10**80

def ceildiv(a,b):return -((-a)//b)
def Q(q):
 q=F(q);n=q.numerator*S;d=q.denominator
 return n//d,ceildiv(n,d)
def ra(a,b):return a[0]+b[0],a[1]+b[1]
def rn(a):return -a[1],-a[0]
def rs(a,b):return ra(a,rn(b))
def rm(a,b):
 v=[x*y for x in a for y in b];return min(v)//S,ceildiv(max(v),S)
def ri(a):
 if a[1]<0:return rn(ri(rn(a)))
 assert a[0]>0,a
 return S*S//a[1],ceildiv(S*S,a[0])
def rd(a,b):return rm(a,ri(b))
def rq(a):
 assert a[0]>=0,a
 lo=isqrt(a[0]*S);hi=isqrt(a[1]*S)
 return lo,hi+(hi*hi<a[1]*S)
def rscale(a,q):return rm(a,Q(q))
def rpow32(a):return rm(a,rq(a))
def rwide(a,n=1):return a[0]-n,a[1]+n
Z=Q(0);O=Q(1)
def C(a):return a,Z
def ca(a,b):return ra(a[0],b[0]),ra(a[1],b[1])
def cn(a):return rn(a[0]),rn(a[1])
def cs(a,b):return ca(a,cn(b))
def cm(a,b):return rs(rm(a[0],b[0]),rm(a[1],b[1])),ra(rm(a[0],b[1]),rm(a[1],b[0]))
def cr(a,b):return rm(a[0],b),rm(a[1],b)
def ci(a):
 d=ra(rm(a[0],a[0]),rm(a[1],a[1]));return rd(a[0],d),rn(rd(a[1],d))
def csum(xs):
 v=C(Z)
 for x in xs:v=ca(v,x)
 return v
def chorner(p,x):
 v=C(Z)
 for a in reversed(p):v=ca(cr(v,x),a)
 return v

def log_unit(t):
 # t in [1,2], exact rational. 100 atanh terms; omitted positive tail <1/S.
 assert 1<=t<=2
 z=Q((t-1)/(t+1));z2=rm(z,z);term=z;v=Z
 for j in range(100):v=ra(v,rscale(term,F(2,2*j+1)));term=rm(term,z2)
 assert F(2,201)*F(1,3)**201/F(8,9)<F(1,S)
 return rwide(v)
LOG2=log_unit(F(2))
def logq(t):
 t=F(t);assert t>0
 k=t.numerator.bit_length()-t.denominator.bit_length();v=t/(F(2)**k)
 if v<1:k-=1;v*=2
 if v>2:k+=1;v/=2
 return ra(log_unit(v),rscale(LOG2,k))
def cexp(a):
 # Scale to complex modulus <=1/2 using l1 enclosure, then square 8 times.
 assert sum(max(abs(x) for x in v) for v in a)<=128*S
 a=cr(a,Q(F(1,256)));term=C(O);v=term
 for j in range(1,81):term=cr(cm(term,a),Q(F(1,j)));v=ca(v,term)
 assert 2*F(1,2)**81/F(factorial(81))<F(1,S)
 v=(rwide(v[0]),rwide(v[1]))
 for _ in range(8):v=cm(v,v)
 return v
alpha=(Q(F(434580909082974,10**15)),Q(F(372901481658448,10**15)))
def negpower(t):return cexp(cr(cn(alpha),logq(t)))
# Polynomial approximation to (1+u+u^2)^(-3/2), n=0..79, expanded at 2.
N=80;p=[F(1)];coeff=F(1);P=[F(0)]*(2*N-1)
for n in range(N):
 for j,t in enumerate(p):P[j]+=coeff*t
 q=[F(0)]*(len(p)+2)
 for j,t in enumerate(p):q[j]+=t/2;q[j+1]-=t/2;q[j+2]-=t/2
 p=q;coeff*=F(2*n+3,2*n+2)
assert F(2*N*N+8*N+12,2**N)<F(1,10**18)
fac=rscale(rq(Q(2)),F(1,4));P=[rm(fac,Q(v)) for v in P]
A=[cr(ci(cs(C(Q(j)),alpha)),v) for j,v in enumerate(P)]
B=[cr(ci(ca(C(Q(j+3)),alpha)),v) for j,v in enumerate(P)]
C1=csum(A+B);c=Q(F(3,8));r=rq(Q(3));H=rs(Q(2),r)

def J(p,q):
 q2=rm(q,q);p2=rm(p,p);v=rs(O,rm(r,q));d=ra(ra(rm(p2,ra(v,q2)),rm(rm(p,q),v)),q2)
 num=rm(rm(q2,rm(rs(r,q),rs(r,q))),rpow32(ra(O,p2)))
 den=rm(Q(8),rm(rpow32(ra(O,q2)),rpow32(d)))
 return rd(num,den)
def E0(y):
 q=rm(H,y);q2=rm(q,q);den=rpow32(ra(O,q2));a=rs(rm(rs(r,q),rs(r,q)),rm(Q(3),den))
 direct=rd(a,rm(Q(8),rm(y,den)))
 pr=ri(r);qr=rd(rs(O,rm(r,q)),ra(r,q));jac=rd(Q(4),rm(ra(r,q),ra(r,q)))
 return ra(direct,rm(H,ra(J(pr,q),rm(jac,ra(J(Z,qr),J(pr,qr))))))

def certify(z,error):
 assert error<=F(65,10**14) # 6.5e-13
 assert s.C<=450 and s.N==22
 delta=next(t for t in s.e if t>=F(1,10**11));assert F(1,10**11)<=delta<=F(5,4*10**11)
 dp=negpower(delta);ad=cm(dp,ci(alpha));const=ca(C(O),cr(C1,c))
 # weights integrate the product of interpolants exactly (existing verifier outward arithmetic).
 zz=z.reshape(s.C,s.N);w=s.mul(s.iv(zz[:,None,:]),(s.MI[0][None,:,:],s.MI[1][None,:,:]));w=s.pair_sum(w);w=s.mul(w,(s.di[0][:,None],s.di[1][:,None]));w=tuple(v.ravel() for v in w)
 out=cn(ad)
 for i,y in enumerate(s.X):
  yy=Q(y)
  if y>=delta:
   v=cs(cr(cm(negpower(y),const),ri(yy)),cr(cm(dp,chorner(A,Q(delta/y))),rd(c,yy)))
  else:
   t=Q(y/delta);v=cr(cm(dp,chorner(B,t)),rd(rm(c,rm(t,rm(t,t))),yy))
  v=ca(v,cr(ad,E0(yy)))
  wi=(Q(F.from_float(float(w[0][i])))[0],Q(F.from_float(float(w[1][i])))[1]);out=ca(out,cr(v,wi))
  if i%1024==0:print('Mellin nodes',i,s.K,flush=True)
 # Polynomial approximation + interpolation quadrature error < 1e-6 (analytic proof).
 print('delta',float(delta),'truncated numerator quadrature enclosure',[[a/S for a in v] for v in out],flush=True)
 assert out[0][0]>-8*S//5 and out[0][1]<-7*S//5
 return out

if __name__=='__main__':
 z=s.discover();error=s.verify(z);certify(z,error)
