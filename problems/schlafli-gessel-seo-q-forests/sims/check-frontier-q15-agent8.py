"""Rigorous dyadic polynomial boxes for q=3/2, fixed rho=0 and offset t.
NumPy object arrays perform Python-integer arithmetic; all proof decisions exact.
Run with Python 3, numpy, sympy, and the companion fixed-rho checker.
"""
from fractions import Fraction as F
import importlib.util,functools,time,math
from pathlib import Path
import numpy as np
spec=importlib.util.spec_from_file_location('base',Path(__file__).with_name('check-frontier-q2-agent8.py'));base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
S=base.S;B=base.B; C=base.C; add=base.add;mul=base.mul;sub=base.sub;div=base.div;pd=base.pd;square=base.square

def zfit(r):return F(417,8)+F(231,8)*r+F(23,8)*r*r
def qpow(a):return F(3,2)**a
def mons(R):return [(i,k-i) for k in range(R+1) for i in range(k+1)]
def ceildiv(a,b):return -((-a)//b)
def scal(a,d):return (a[0]<<d)//3**d,ceildiv(a[1]<<d,3**d)

# Product coefficients of L_n on the box r=r0+hr*x, w=t0+ht*y.
# Every factor has nonnegative coefficients in x,y.
def moment_coeff(n,r0,hr,t0,ht,R,mode='t',K0=None):
 z0=zfit(r0)
 if mode=='above':
  zs={(0,0):z0+F(1,2)+z0*t0/2,(1,0):(F(231,8)+F(23,4)*r0)*hr*(1+t0/2),(2,0):F(23,8)*hr*hr*(1+t0/2),(0,1):z0*ht/2,(1,1):(F(231,8)+F(23,4)*r0)*hr*ht/2,(2,1):F(23,8)*hr*hr*ht/2}
 elif mode=='t':
  zs={(0,0):z0+t0,(1,0):(F(231,8)+F(23,4)*r0)*hr,(2,0):F(23,8)*hr*hr,(0,1):ht}
 else:
  a=F(1,2) if mode=='w+' else -F(1,2)
  zs={(0,0):(z0+a)*t0,(1,0):(F(231,8)+F(23,4)*r0)*hr*t0,(2,0):F(23,8)*hr*hr*t0,(0,1):(z0+a)*ht,(1,1):(F(231,8)+F(23,4)*r0)*hr*ht,(2,1):F(23,8)*hr*hr*ht}
 if n==0:return {(0,0):C(K0 if K0 is not None else 1)},C(K0 if K0 is not None else 1),C(0)
 if n==1:return {(0,0):C(1)},C(1),C(0)
 d=qpow(-n); zi={k:v*d for k,v in zs.items()}; coeff={(0,0):C(1)}
 value=C(1); derivative=C(0)
 for j in range(1,n):
  fi=zi.copy();fi[(0,0)]+=1+r0*qpow(-j);fi[(1,0)]=fi.get((1,0),0)+hr*qpow(-j)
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

def tail_weight(N,lim=F(6)):
 return [C(lim*qpow(-d*d)/(1-qpow(-(2*d+1))))[1] for d in range(N,0,-1)]

def cert_der(r0,hr,t0,ht,N=32,R=5,RB=None,verbose=False):
 if RB is None: RB=R+2
 delta=F(1,200000); global_der=F(100000)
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
 return math.prod(1+r*qpow(-j) for j in range(1,17))/(1-2*qpow(-16))

def point_values(r,z,nmax,derivs=None,K0=F(1)):
 values=[C(K0),C(1)];drr=[C(0),C(0)];dww=[C(0),C(0)]
 for n in range(2,nmax+1):
  p=C(1);dr=C(0);drrn=C(0);dw=C(0);dwwn=C(0);zn=qpow(-n)
  for j in range(1,n):
   x=C(1+r*qpow(-j)+z*zn)
   if derivs is not None:
    w,a=derivs;xr=C(qpow(-j)+w*(F(231,8)+F(23,4)*r)*zn);xrr=C(F(23,4)*w*zn);xw=C((zfit(r)+a)*zn)
    drrn=add(add(mul(drrn,x),mul(C(2),mul(dr,xr))),mul(p,xrr));dr=add(mul(dr,x),mul(p,xr))
    dwwn=add(mul(dwwn,x),mul(C(2),mul(dw,xw)));dw=add(mul(dw,x),mul(p,xw))
   p=mul(p,x)
  values.append(p);drr.append(drrn);dww.append(dwwn)
 return values,drr,dww

@functools.lru_cache(None)
def penalty_matrix(N,delta):
 p=F(2,3);g=F(1,80);T=F(14,5);lamlo=F(1,16)
 # Both rho band and z<=85 included. Cross-tail n>=N, tail n>=2N.
 def err(n):
  a=3*p**n;b=85*(n+5)*p**n
  return 1/((1-a)*(1-b))-1
 e=err(N);ed=err(2*N);eta=(delta/lamlo+T*ed)/g;assert eta<1
 theta=F(1,500);mult=(1+theta)/(1-eta)
 # ||E_0|| <= 1 from Hilbert-Schmidt sum, so ||E-E0|| <= e.
 dia=(1+1/theta)*e*e/(g*(1-eta))
 # O(z)=sqrt(Cinf) sum b_j z^j; upper C by 24 factors.
 Cu=math.prod(1-p**(2*j) for j in range(1,25));M=12
 b=[F(1)]
 for j in range(1,N+M+1):b.append(b[-1]*p**(2*j-1)/(1-p**(2*j)))
 rat=p**(2*M+3)/(1-p**(2*M+4))
 tail=Cu*b[M+1]**2/(1-rat*rat)**2
 cv=C(Cu*mult);v=[C(x) for x in b];P=[]
 for i in range(N):
  row=[]
  for j in range(N):
   x=C(0)
   for k in range(M):x=add(x,mul(v[k+N-i],v[k+N-j]))
   x=mul(cv,x)
   if i==j:x=add(x,C(mult*tail+dia))
   row.append(x)
  P.append(row)
 return P

def pd_bichord(s,rlo,rhi,wlo,whi,offset,N=48,delta=F(0)):
 K0=1/(1+rhi) if s==0 else F(1)
 L=Linf_upper(rhi)
 a,drr,dww=point_values(rhi,(zfit(rhi)+offset)*whi,s+2*N-2,(whi,offset),K0)
 W=[max(0,(a[s+2*i][1].bit_length()-B)//2) for i in range(N)]
 R=[];Q=[]
 for i in range(N):
  rr=ww=0
  for j in range(N):
   shift=W[i]-W[j];n=s+i+j
   dd=(i-j)**2; d=3**dd; a1=drr[n][1]<<dd; a2=dww[n][1]<<dd
   if shift>=0: a1<<=shift; a2<<=shift
   else: d<<=-shift
   rr+=ceildiv(a1,d);ww+=ceildiv(a2,d)
  R.append(ceildiv(rr*(rhi-rlo).numerator**2,8*(rhi-rlo).denominator**2));Q.append(ceildiv(ww*(whi-wlo).numerator**2,8*(whi-wlo).denominator**2))
 P=penalty_matrix(N,delta);penalty=[C(delta)[1]+R[i]+Q[i] for i in range(N)]
 for r in [rlo,rhi]:
  for w in [wlo,whi]:
   v=a if r==rhi and w==whi else point_values(r,(zfit(r)+offset)*w,s+2*N-2,K0=K0)[0]
   M=[[sub(scal(v[s+i+j],(i-j)**2),mul(C(L),P[i][j])) for j in range(N)]for i in range(N)]
   for i in range(N):M[i][i]=sub(M[i][i],(penalty[i],penalty[i]))
   if not pd(M):return False,sum(R),sum(Q)
 return True,sum(R),sum(Q)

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
 delta=F(1,200000)
 M,E,rem,_=coeff_matrices(s,N,r0,hr,t0,ht,RB,mode)
 U=trial(M,R);Au=Uabs(U);V,Ve=prod(M,E,U);P,Pe=dotprod(U,V,Ve)
 l,u=bern_range(P,Pe);l/=S**3;u/=S**3;err=F(Au@rem@Au,S**3)
 r=F(abscoeffs(V,Ve,1)+sum(rem@Au),S*S)+F(np.array(tail_weight(N),dtype=object)@Au,S*S) if positive else 0
 ok=l-err-r*r/delta>0 if positive else u+err<0
 rs=sum((abs(v)+Pe[k])*k[0] for k,v in P.items() if k!=(0,0));ws=sum((abs(v)+Pe[k])*k[1] for k,v in P.items() if k!=(0,0))
 if verbose: print('SCHUR',mode,float(r0),float(hr),float(t0),float(ht),ok,'l/u',float(l),float(u),'err',float(err),'res',float(r),'RS',float(F(rs,S**3)),'WS',float(F(ws,S**3)),flush=True)
 return ok,rs,ws

def tail_constants():
 p=F(2,3);g=F(1,80);T=F(14,5)
 low=math.prod(1-p**j for j in range(1,25))*(1-2*p**24);high=Linf_upper(F(1))
 assert low>F(1,16) and high<F(11,2)
 C0=math.prod(1-p**(2*j) for j in range(1,17))*(1-p**34/(1-p*p))
 O0=math.prod(1-p**(2*j-1) for j in range(1,17))*(1-p**33/(1-p*p))
 assert C0*O0**2>g
 assert 1+2*sum(p**(j*j) for j in range(1,5))+2*p**25/(1-p**11)<T
 assert sum(j*p**(2*j*j) for j in range(1,5))+5*p**50/(1-2*p**22)<1
 n=48;a=3*p**n;b=85*(n+5)*p**n
 assert 1/((1-a)*(1-b))*high<6
 assert 6*(n+5)*p**n<1
 assert all(moment_coeff(n,F(1),F(0),F(1,2),F(0),0)[2][1]<35000*S for n in range(48))
 assert T*35000<100000
 print('q=3/2 analytic constants PASS',flush=True)

def permanent_exclusion():
 import sympy as sp
 q=sp.Rational(3,2);z=sp.Rational(1259,16)
 h=[(z+q**(i+1))**i for i in range(9)]
 assert sp.det(sp.Matrix(5,5,lambda i,j:h[i+j]))<0
 # The proved global TN5 interval rules out all z>=1259/16.
 print('D5(1259/16)<0: permanent exclusion via TN5 theorem PASS',flush=True)

def main():
 import sys
 parts=set(sys.argv[1:]) or {'pd0','pd3','lower','upper','der','bracket','poly'}
 tail_constants()
 if 'pd0' in parts or 'pd3' in parts:
  for ss in [0,3]:
   if 'pd'+str(ss) not in parts:continue
   d=F(0) if ss==0 else F(1,200000);stack=[(F(0),F(1),0)];good=bad=md=0;ti=time.time()
   while stack:
    a,b,k=stack.pop();md=max(md,k);ok,_,_=pd_bichord(ss,F(0),F(0),a,b,F(1,2),48,d)
    if ok:good+=1
    else:
     bad+=1;assert k<30;m=(a+b)/2;stack.extend([(a,m,k+1),(m,b,k+1)])
   print('FIXED chord',ss,good,bad,md,time.time()-ti,flush=True)
 if 'lower' in parts or 'upper' in parts:
  for pos in [True,False]:
   if ('lower' if pos else 'upper') not in parts:continue
   stack=[(F(0),F(1),0)];good=bad=md=0;ti=time.time()
   while stack:
    a,b,k=stack.pop();md=max(md,k);ok,*_=cert_schur(1,F(0),F(0),(a+b)/2,(b-a)/2,'w-' if pos else 'above',N=64 if pos else 32,R=8,positive=pos)
    if ok:good+=1
    else:
     bad+=1;assert k<30;m=(a+b)/2;stack.extend([(a,m,k+1),(m,b,k+1)])
   print('FIXED Schur',pos,good,bad,md,time.time()-ti,flush=True)
 if 'der' in parts:assert cert_der(F(0),F(0),F(0),F(1,2),64,10,verbose=True)
 if 'bracket' in parts:
  for z,pos in [(F(5215,100),True),(F(5216,100),False)]:
   assert cert_schur(1,F(0),F(0),z-zfit(F(0)),F(1,100000),'t',64,10,positive=pos,verbose=True)[0]
 if 'poly' in parts:permanent_exclusion()
 print('SELECTED EXACT CERTIFICATES PASS',flush=True)

if __name__=='__main__':main()
