"""Exact lower Bernstein certificate for q=8,9 squared hyperbolicity.
Only integer/rational operations in certification; numpy int64 safe by scaling.
"""
from math import comb,lcm
import sympy as sp
import numpy as np
import sys
X,t,m,rho=sp.symbols('X t m rho')
xs=(X,t,m,rho)
Rational=sp.Rational

def coefficients(q,kind):
 Q=q+1;R=m*m+Q*t*t;A=m**3*rho
 u=rho*rho; sig=(1+u)/2 if kind=="upper" else u if kind=="low" else (-3*u*u+9*u-2)/4
 B=m**4*sig;R3=A+Q*t**3;R4=B+Q*t**4
 U=3*R*t-R3;V=6*R*t*t-4*R3*t+R4
 if q==8:
  a=-Rational(7,12)*R-Rational(14,27)*X**2
  b=-Rational(19,54)*R*X+U/9-Rational(64,729)*X**3
  c=Rational(7,2880)*R**2-Rational(37,1620)*R*X**2+Rational(29,540)*U*X-V/240+Rational(35,2187)*X**4
 elif q==9:
  a=-Rational(21,20)*R-Rational(129,200)*X**2
  b=-Rational(3,5)*R*X+U/3-X**3/10
  c=Rational(7,320)*R**2-Rational(3,8000)*R*X**2+Rational(91,600)*U*X-Rational(3,80)*V+Rational(4641,160000)*X**4
 else:raise ValueError(q)
 # Independently derive depressed quartic from the symbol log-series.
 Y=R-X**2/Q;Z=-X**3/Q**2+3*X*R/Q+U
 W=-X**4/Q**3+6*X**2*R/Q**2+4*X*U/Q+V
 ell=[0,-X/24,-Y/2880,Z/181440,-W/9676800]
 coeff=[sp.Integer(1)]
 for j in range(1,5):
  coeff.append(sp.expand(sum(i*ell[i]*coeff[j-i] for i in range(1,j+1))/j))
 z=sp.Symbol('z');F=sum(sp.prod(range(q-2*j+1,q+1))*coeff[j]*z**(4-j) for j in range(5))
 shift=-F.coeff(z,3)/4
 depressed=sp.Poly(F.subs(z,z+shift),z)
 assert all(sp.expand(x-y)==0 for x,y in zip(depressed.all_coeffs(),[1,0,a,b,c]))
 return a,b,c

def polynomial(q,kind):
 a,b,c=coefficients(q,kind)
 # discriminant for z^4+a*z^2+b*z+c
 return sp.Poly(256*c**3-128*a*a*c*c+144*a*b*b*c-27*b**4+16*a**4*c-4*a**3*b*b,*xs)

def moment_bound():
 h=sp.Symbol('h');D=(1+h*h)**3;N=(1+h**3)**2
 p=[1,-6,27,-54,56,-54,7,-6,-15,0,-4]
 assert sp.expand(4*(1+h*h)**4-4*N*D-(3*N-2*D)*(D-N)-h*h*sum(p[k]*h**k for k in range(11)))==0
 assert 3*N.subs(h,Rational(19,40))<2*D.subs(h,Rational(19,40))
 B=[sum(p[k]*Rational(19,40)**k*Rational(comb(i,k),comb(10,k)) for k in range(i+1)) for i in range(11)]
 assert min(B)>0
 print('moment bound PASS, min Bernstein',min(B),flush=True)

def init_bernstein(poly,fix,sign,ran):
 vs=[v for v in xs if v!=fix]
 # t and rho range [-1,1], X,m range [0,1].
 subs={rho:ran[0]+(ran[1]-ran[0])*rho};
 if t in vs: subs[t]=(2*t-1)/3
 z=sp.Poly(poly.as_expr().subs(fix,sign).subs(subs,simultaneous=True),*vs)
 ds=z.degree_list(); den=lcm(*(int(c.q) for c in z.coeffs()))
 arr=np.zeros(tuple(d+1 for d in ds),dtype=object)
 for powers,coef in z.terms():arr[powers]=int(coef*den)
 for ax,d in enumerate(ds):
  fac=lcm(*(comb(d,k) for k in range(d+1)))
  M=np.array([[comb(i,k)*(fac//comb(d,k)) if k<=i else 0 for k in range(d+1)] for i in range(d+1)],dtype=object)
  arr=np.moveaxis(np.tensordot(M,arr,axes=(1,ax)),0,ax)
  den*=fac
 # Integer lower bounds; actual B-coeff = arr/den. Normalize by max(abs(arr)).
 scale=max(abs(int(c)) for c in arr.flat);assert scale>0
 arr=np.array([[(int(c)<<60)//scale for c in arr.flat]],dtype=np.int64).reshape(arr.shape)
 assert np.max(np.abs(arr)) <= 2**60
 return arr,ds,vs

def split(arr,ax):
 # de Casteljau at 1/2, outward lower rounding. No overflow:
 # every integer magnitude <=2^60, sums <=2^61.
 w=np.moveaxis(arr,ax,0).copy();n=w.shape[0]-1
 lo=np.empty_like(w);hi=np.empty_like(w)
 lo[0]=w[0];hi[n]=w[n]
 for k in range(1,n+1):
  w=(w[:-1]+w[1:])//2
  lo[k]=w[0];hi[n-k]=w[-1]
 return np.moveaxis(lo,0,ax),np.moveaxis(hi,0,ax)

def prove(arr,cap=1000000,maxdepth=100):
 stack=[(arr,0,(0,0,0))];leaves=nodes=depth=0;mn=2**60
 while stack:
  a,d,dims=stack.pop();nodes+=1
  if nodes>cap:raise RuntimeError(('node cap',nodes,len(stack),depth))
  v=int(a.min())
  if v>0:
   leaves+=1;depth=max(depth,d);mn=min(mn,v);continue
  if d>=maxdepth:raise RuntimeError(('depth cap',nodes,depth,dims,v,int(a.max())))
  # choice doesn't affect validity. Prefer largest adjacent coefficient change.
  ax=max(range(3),key=lambda j:int(np.abs(np.diff(a,axis=j)).max()) if a.shape[j]>1 else 0)
  l,r=split(a,ax);ds=list(dims);ds[ax]+=1;ds=tuple(ds)
  stack.append((l,d+1,ds));stack.append((r,d+1,ds))
 return leaves,nodes,depth,mn

if __name__=='__main__':
 moment_bound()
 for q in map(int,sys.argv[1:] or (8,9)):
  total=[0,0]; maxd=0
  for kind,ran in (("upper",(-1,1)),("low",(-Rational(49,60),Rational(49,60))),("high",(Rational(81,100),1)),("high",(-1,-Rational(81,100)))):
   p=polynomial(q,kind)
   for fix,sg in ((X,1),(m,1),(t,Rational(1,3)),(t,-Rational(1,3))):
    a,ds,vs=init_bernstein(p,fix,sg,ran)
    # Every chart is a closed box; no sampled evaluations.
    stats=prove(a)
    print('PASS',q,kind,ran,fix,sg,stats,flush=True)
    total[0]+=stats[0];total[1]+=stats[1];maxd=max(maxd,stats[2])
  print('TOTAL',q,total,'depth',maxd,flush=True)
