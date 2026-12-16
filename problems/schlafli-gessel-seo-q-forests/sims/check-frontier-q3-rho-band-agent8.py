"""Rigorous dyadic polynomial boxes for q=3, parameter rho and offset t.
NumPy object arrays perform Python-integer arithmetic; all proof decisions exact.
Run with Python 3, numpy, sympy, and the companion fixed-rho checker.
"""
from fractions import Fraction as F
import importlib.util,functools,time,math
from pathlib import Path
import numpy as np
spec=importlib.util.spec_from_file_location('base',Path(__file__).with_name('check-frontier-q2-agent8.py'));base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
S=base.S;B=base.B; C=base.C; add=base.add;mul=base.mul;sub=base.sub;div=base.div;pd=base.pd;square=base.square

def zfit(r):return 2975+849*r+36*r*r
def pow3(a):return F(3**a) if a>=0 else F(1,3**(-a))
def mons(R):return [(i,k-i) for k in range(R+1) for i in range(k+1)]
def ceildiv(a,b):return -((-a)//b)
def scal(a,d):return a[0]//3**d,ceildiv(a[1],3**d)

# Product coefficients of L_n on the box r=r0+hr*x, w=t0+ht*y.
# Every factor has nonnegative coefficients in x,y.
def moment_coeff(n,r0,hr,t0,ht,R,mode='t',K0=None):
 z0=zfit(r0)
 if mode=='above':
  zs={(0,0):z0+16+z0*t0/2,(1,0):(849+72*r0)*hr*(1+t0/2),(2,0):36*hr*hr*(1+t0/2),(0,1):z0*ht/2,(1,1):(849+72*r0)*hr*ht/2,(2,1):36*hr*hr*ht/2}
 elif mode=='t':
  zs={(0,0):z0+t0,(1,0):(849+72*r0)*hr,(2,0):36*hr*hr,(0,1):ht}
 else:
  a=16 if mode=='w+' else -16
  zs={(0,0):(z0+a)*t0,(1,0):(849+72*r0)*hr*t0,(2,0):36*hr*hr*t0,(0,1):(z0+a)*ht,(1,1):(849+72*r0)*hr*ht,(2,1):36*hr*hr*ht}
 if n==0:return {(0,0):C(K0 if K0 is not None else 1)},C(K0 if K0 is not None else 1),C(0)
 if n==1:return {(0,0):C(1)},C(1),C(0)
 d=pow3(-n); zi={k:v*d for k,v in zs.items()}; coeff={(0,0):C(1)}
 value=C(1); derivative=C(0)
 for j in range(1,n):
  fi=zi.copy();fi[(0,0)]+=1+r0*pow3(-j);fi[(1,0)]=fi.get((1,0),0)+hr*pow3(-j)
  assert all(x>=0 for x in fi.values())
  f=C(sum(fi.values())); derivative=add(mul(derivative,f),mul(value,C(d)));value=mul(value,f)
  new={}
  for (i,k),v in coeff.items():
   for (a,b),c in fi.items():
    if i+k+a+b<=R:
     key=(i+a,k+b);new[key]=add(new.get(key,(0,0)),mul(v,C(c)))
  coeff=new
 return coeff,value,derivative

def coeff_matrices(s,N,r0,hr,t0,ht,R,mode='t',K0=None):
 ms=mons(R); nc=[moment_coeff(n,r0,hr,t0,ht,R,mode,K0) for n in range(s,s+2*N-1)]
 M={key:np.zeros((N,N),dtype=object) for key in ms}; E={key:np.zeros((N,N),dtype=object) for key in ms};rem=np.zeros((N,N),dtype=object);rem_der=np.zeros((N,N),dtype=object)
 for i in range(N):
  for j in range(i,N):
   d=(i-j)**2; coeff,val,der=nc[i+j];s_lo=0
   for key in ms:
    a,b=scal(coeff.get(key,(0,0)),d);M[key][i,j]=M[key][j,i]=a;E[key][i,j]=E[key][j,i]=b-a;s_lo+=a
   rem[i,j]=rem[j,i]=max(0,scal(val,d)[1]-s_lo)
   if mode=='t':
    ds_lo=sum((M[key][i,j]*key[1]*ht.denominator)//ht.numerator for key in ms if key[1]>0)
    rem_der[i,j]=rem_der[j,i]=max(0,scal(der,d)[1]-ds_lo)
 return M,E,rem,rem_der

# Deterministic rounded dyadic elimination selects trial polynomials; the
# resulting trial is checked independently by exact residual/energy arithmetic.
def rnd(a,b):
 assert b>0
 return (a+b//2)//b

def trial(M,R):
 D=M[0,0][1:,1:].copy();n=len(D);L=np.zeros_like(D);p=[]
 for k in range(n):
  pivot=D[k,k];assert pivot>0;p.append(pivot)
  for i in range(k+1,n):L[i,k]=rnd(D[i,k]*S,pivot)
  for i in range(k+1,n):
   for j in range(i,n):D[i,j]=D[j,i]=D[i,j]-rnd(L[i,k]*D[j,k],S)
 def solve(b):
  y=[]
  for i in range(n):y.append(b[i]-rnd(sum(L[i,j]*y[j] for j in range(i)),S))
  z=[rnd(x*S,d) for x,d in zip(y,p)];v=[0]*n
  for i in range(n-1,-1,-1):v[i]=z[i]-rnd(sum(L[j,i]*v[j] for j in range(i+1,n)),S)
  return v
 out={}
 for a,b in mons(R):
  if a==b==0:v=[S]+solve([-x for x in M[0,0][1:,0]])
  else:
   x=np.zeros(n+1,dtype=object)
   for i in range(a+1):
    for j in range(b+1):
     if i+j:x+=M[i,j]@out[a-i,b-j]
   v=[0]+solve([rnd(-u,S) for u in x[1:]])
  out[a,b]=np.array(v,dtype=object)
 return out

def prod(M,E,U):
 # Coefficients of M U in units S^-2, error from matrix coefficient uncertainties.
 out={};err={}; A={k:np.abs(v) for k,v in U.items()}
 for (i,j),m in M.items():
  for (a,b),u in U.items():
   k=i+a,j+b; v=m@u; e=E[i,j]@A[a,b]
   if k in out:out[k]+=v;err[k]+=e
   else:out[k]=v;err[k]=e
 return out,err

def dotprod(U,V,E):
 # Units S^-3. E entrywise abs error for V.
 out={};err={};A={k:np.abs(v) for k,v in U.items()}
 for (i,j),u in U.items():
  for (a,b),v in V.items():
   k=i+a,j+b; h=u@v; e=A[i,j]@E[a,b]
   out[k]=out.get(k,0)+h;err[k]=err.get(k,0)+e
 return out,err

def abscoeffs(V,E,skip=0):
 return sum(sum(abs(x)+y for x,y in zip(v[skip:],E[k][skip:])) for k,v in V.items())

def Uabs(U):return sum(np.abs(v) for v in U.values())

def tail_weight(N,lim=F(8)):
 return [C(lim*pow3(-d*d)/(1-pow3(-(2*d+1))))[1] for d in range(N,0,-1)]

def cert_der(r0,hr,t0,ht,N=32,R=5,RB=None,verbose=False):
 if RB is None: RB=R+2
 delta=F(1,100); global_der=F(100000)
 M,E,rem,remd=coeff_matrices(1,N,r0,hr,t0,ht,RB)
 U=trial(M,R); Au=Uabs(U); Uz={(a,b-1):v*b for (a,b),v in U.items() if b}; Auz=Uabs(Uz) if Uz else np.zeros(N,dtype=object)
 V,Ve=prod(M,E,U)
 r=F(abscoeffs(V,Ve,1)+sum(rem@Au),S*S)
 tw=np.array(tail_weight(N),dtype=object);r+=F(tw@Au,S*S)
 Vz={(a,b-1):v*b for (a,b),v in V.items() if b};Vze={(a,b-1):v*b for (a,b),v in Ve.items() if b}
 ry=F(abscoeffs(Vz,Vze,1)+sum(rem@Auz),S*S)+ht*F(sum(remd@Au),S*S)+F(tw@Auz,S*S)+ht*F(np.array(tail_weight(N,F(1)),dtype=object)@Au,S*S)
 P,Pe=dotprod(U,V,Ve)
 up=F(P.get((0,1),0)+Pe.get((0,1),0)+sum(b*(abs(v)+Pe[k]) for k,v in P.items() for a,b in [k] if b and k!=(0,1)),S**3)
 up+=2*F(Auz@rem@Au,S**3)+ht*F(Au@remd@Au,S**3)
 # F=E-r^T D^-1r; derivative remainder in normalized y.
 err=2*r*ry/delta+ht*global_der*(r/delta)**2
 if verbose:print('DER',float(r0),float(hr),float(t0),float(ht),N,R,'up',float(up/ht),'r',float(r),'ry',float(ry/ht),'err',float(err/ht),flush=True)
 return up+err<0

def Linf_upper(r):
 return math.prod(1+r*pow3(-j) for j in range(1,17))/(1-2*pow3(-16))

def point_values(r,z,nmax,derivs=None,K0=F(1)):
 values=[C(K0),C(1)];drr=[C(0),C(0)];dww=[C(0),C(0)]
 for n in range(2,nmax+1):
  p=C(1);dr=C(0);drrn=C(0);dw=C(0);dwwn=C(0);zn=pow3(-n)
  for j in range(1,n):
   x=C(1+r*pow3(-j)+z*zn)
   if derivs is not None:
    w,a=derivs;xr=C(pow3(-j)+w*(849+72*r)*zn);xrr=C(72*w*zn);xw=C((zfit(r)+a)*zn)
    drrn=add(add(mul(drrn,x),mul(C(2),mul(dr,xr))),mul(p,xrr));dr=add(mul(dr,x),mul(p,xr))
    dwwn=add(mul(dwwn,x),mul(C(2),mul(dw,xw)));dw=add(mul(dw,x),mul(p,xw))
   p=mul(p,x)
  values.append(p);drr.append(drrn);dww.append(dwwn)
 return values,drr,dww

def pd_bichord(s,rlo,rhi,wlo,whi,offset,N=16,delta=F(0)):
 K0=1/(1+rhi) if s==0 else F(1)
 L=Linf_upper(rhi)
 a,drr,dww=point_values(rhi,(zfit(rhi)+offset)*whi,s+2*N-2,(whi,offset),K0)
 W=[max(0,(a[s+2*i][1].bit_length()-B)//2) for i in range(N)]
 R=[];Q=[]
 for i in range(N):
  rr=ww=0
  for j in range(N):
   shift=W[i]-W[j];n=s+i+j
   d=3**((i-j)**2); a1=drr[n][1]; a2=dww[n][1]
   if shift>=0: a1<<=shift; a2<<=shift
   else: d<<=-shift
   rr+=ceildiv(a1,d);ww+=ceildiv(a2,d)
  R.append(ceildiv(rr*(rhi-rlo).numerator**2,8*(rhi-rlo).denominator**2));Q.append(ceildiv(ww*(whi-wlo).numerator**2,8*(whi-wlo).denominator**2))
 penalty=[C(L*F(3,2)*pow3(-(N-i)**2)+delta)[1]+R[i]+Q[i] for i in range(N)]
 for r in [rlo,rhi]:
  for w in [wlo,whi]:
   v=a if r==rhi and w==whi else point_values(r,(zfit(r)+offset)*w,s+2*N-2,K0=K0)[0]
   M=[[scal(v[s+i+j],(i-j)**2) for j in range(N)]for i in range(N)]
   for i in range(N):M[i][i]=sub(M[i][i],(penalty[i],penalty[i]))
   if not pd(M):return False,sum(R),sum(Q)
 return True,sum(R),sum(Q)

def certify_bichord(s,offset,delta=F(0),N=16,initial=20,depth=30):
 stack=[(F(-1)+F(5*i,initial),F(-1)+F(5*(i+1),initial),F(0),F(1),0) for i in range(initial)];good=bad=md=0;t=time.time()
 while stack:
  a,b,c,d,k=stack.pop();md=max(md,k);ok,R,Q=pd_bichord(s,a,b,c,d,offset,N,delta)
  if ok:
   good+=1
   if good%1000==0:print('interim',s,good,bad,md,len(stack),time.time()-t,flush=True)
  else:
   bad+=1
   if k>=depth:raise Exception((s,a,b,c,d,k,good,bad))
   if R>Q:
    m=(a+b)/2;stack.extend([(a,m,c,d,k+1),(m,b,c,d,k+1)])
   else:
    m=(c+d)/2;stack.extend([(a,b,c,m,k+1),(a,b,m,d,k+1)])
 print('BICHORD',s,offset,delta,good,bad,md,time.time()-t,flush=True)

def certify_box(which,mode,delta=F(0),N=20,R=4,initial=20,depth=30):
 stack=[(F(-1)+F(5*i,initial),F(-1)+F(5*(i+1),initial),F(0),F(1),0) for i in range(initial)];good=bad=md=0;t=time.time()
 while stack:
  a,b,c,d,k=stack.pop();md=max(md,k);r0=(a+b)/2;hr=(b-a)/2;t0=(c+d)/2;ht=(d-c)/2
  ok,rr,ww=cert_schur(1,r0,hr,t0,ht,mode,N,R,positive=which==1)
  if ok:
   good+=1
   if good%100==0:print('CENTER interim',which,good,bad,md,len(stack),time.time()-t,flush=True)
  else:
   bad+=1
   if k>=depth:raise Exception((which,a,b,c,d,k,good,bad))
   if rr>ww:
    m=(a+b)/2;stack.extend([(a,m,c,d,k+1),(m,b,c,d,k+1)])
   else:
    m=(c+d)/2;stack.extend([(a,b,c,m,k+1),(a,b,m,d,k+1)])
 print('CENTER',which,mode,delta,good,bad,md,time.time()-t,flush=True)

@functools.lru_cache(None)
def bern_transform(d):
 c=[[sum(F(math.comb(k,j)*2**j*(-1)**(k-j)*math.comb(i,j),math.comb(d,j)) for j in range(min(i,k)+1)) for k in range(d+1)]for i in range(d+1)]
 den=math.lcm(*(x.denominator for row in c for x in row));T=np.array([[int(x*den) for x in row]for row in c],dtype=object);return T,den

def bern_range(P,Pe):
 da=max(a for a,b in P);db=max(b for a,b in P);A=np.zeros((da+1,db+1),dtype=object);E=np.zeros_like(A)
 for k,v in P.items():A[k]=v;E[k]=Pe[k]
 Ta,sa=bern_transform(da);Tb,sb=bern_transform(db);B=Ta@A@Tb.T;Be=np.abs(Ta)@E@np.abs(Tb).T
 return F(min((B-Be).flat),sa*sb),F(max((B+Be).flat),sa*sb)

def cert_schur(s,r0,hr,t0,ht,mode,N=32,R=5,RB=None,positive=True,verbose=False):
 if RB is None:RB=R+2
 delta=F(1,100)
 M,E,rem,_=coeff_matrices(s,N,r0,hr,t0,ht,RB,mode)
 U=trial(M,R);Au=Uabs(U);V,Ve=prod(M,E,U);P,Pe=dotprod(U,V,Ve)
 l,u=bern_range(P,Pe);l/=S**3;u/=S**3;err=F(Au@rem@Au,S**3)
 r=F(abscoeffs(V,Ve,1)+sum(rem@Au),S*S)+F(np.array(tail_weight(N),dtype=object)@Au,S*S) if positive else 0
 ok=l-err-r*r/delta>0 if positive else u+err<0
 rs=sum((abs(v)+Pe[k])*k[0] for k,v in P.items() if k!=(0,0));ws=sum((abs(v)+Pe[k])*k[1] for k,v in P.items() if k!=(0,0))
 if verbose: print('SCHUR',mode,float(r0),float(hr),float(t0),float(ht),ok,'l/u',float(l),float(u),'err',float(err),'res',float(r),'RS',float(F(rs,S**3)),'WS',float(F(ws,S**3)),flush=True)
 return ok,rs,ws

def tail_constants():
 low=F(2,3)*F(5,6); high=Linf_upper(F(4))
 assert low>F(1,2) and high<F(15,2)
 g=F(3,10);T=F(17,10)
 tail=2*pow3(-4)/(1-pow3(-5))
 assert 1-F(2,3)-tail>g and 1+F(2,3)+tail<T
 for n,e in [(16,F(1,100)),(32,F(1,10**6))]:
  a=2*pow3(1-n);b=7000*(n+1)*pow3(-n)
  assert a<e and 1/((1-a)*(1-b))-1<e
 assert high*F(101,100)<8
 assert (F(1,100)/low+T*F(1,10**6))/g<F(1,10)
 assert F(101,100)**2/(F(9,10)*g)/(1-pow3(-6))<4
 assert 2*(F(1,3)+pow3(-4)/(1-pow3(-5)))<F(3,4)
 assert 8*17*pow3(-16)<1
 assert all(moment_coeff(n,F(4),F(0),F(16),F(0),0)[2][1]<50000*S for n in range(16))
 assert T*50000<100000
 print('uniform rho-band analytic constants PASS',flush=True)

def permanent_exclusion():
 import sympy as sp
 from itertools import permutations
 r,z,t=sp.symbols('r z t')
 h=[sp.Poly(sp.prod(z+r*3**j+3**(k+1) for j in range(1,k+1)),z,r) for k in range(7)]
 p=sp.Poly(0,z,r)
 for perm in permutations(range(4)):
  sign=(-1)**sum(perm[i]>perm[j] for i in range(4) for j in range(i+1,4));w=sp.Poly(sign,z,r)
  for i in range(4):w*=h[i+perm[i]]
  p+=w
 Q=sp.Poly(p.as_expr().subs(z,sp.Rational(3,2)*(2975+849*r+36*r*r)+16+t).expand(),t,r)
 assert Q.degree(t)==8
 for j in range(9):
  c=sp.Poly(Q.as_expr().coeff(t,j).subs(r,5*r-1),r);d=c.degree()
  b=[sum(c.nth(k)*sp.Rational(math.comb(i,k),math.comb(d,k)) for k in range(i+1)) for i in range(d+1)]
  assert max(b)<0
 print('permanent exclusion: all 9 Bernstein coefficient vectors negative',flush=True)

def main():
 import sys
 parts=set(sys.argv[1:]) or {'pd0','pd3','lower','upper','der','bracket','poly'}
 tail_constants()
 if 'pd0' in parts:certify_bichord(0,16)
 if 'pd3' in parts:certify_bichord(3,16,F(1,100))
 if 'lower' in parts:certify_box(1,'w-',N=24,R=6)
 if 'upper' in parts:certify_box(2,'above',N=16,R=5)
 if 'der' in parts:
  for j in range(20):assert cert_der(F(-7+2*j,8),F(1,8),F(0),F(16),28,8,verbose=True)
  print('all 20 derivative boxes PASS',flush=True)
 if 'bracket' in parts:
  for j in range(20):
   for pos in [True,False]:assert cert_schur(1,F(-7+2*j,8),F(1,8),F(-10 if pos else 10),F(1,64),'t',28,8,positive=pos,verbose=True)[0]
  print('all 40 tighter endpoint boxes PASS',flush=True)
 if 'poly' in parts:permanent_exclusion()
 print('SELECTED EXACT CERTIFICATES PASS',flush=True)

if __name__=='__main__':main()
