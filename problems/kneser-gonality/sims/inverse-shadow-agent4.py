#!/usr/bin/env python3
"""Inverse-shadow and conditioned packing constraints for residual Kneser pairs.
SciPy proposes multipliers; exact rational residuals certify all inequalities.
"""
from pathlib import Path
from functools import lru_cache
from fractions import Fraction as Q
from math import ceil
import runpy,sys,json
base=runpy.run_path(str(Path(__file__).with_name('cross-incidence-agent4.py')))
C,Hrows,shadow,LP,sparse,correlated,phase,crosscap=(base[s]for s in ('C','Hrows','shadow','LP','sparse','correlated','phase','crosscap'))
ctx=correlated.__globals__
# Use the robust sign-filtered rational certificate proposer from rank eight.
LP.generate=runpy.run_path(str(Path(__file__).with_name('four-gap-overlap-agent4.py')))['generate']
def edge_min(n,k,m):
 d=C(n-k,k);M=C(n-1,k)
 e=(m*d-M)//2+1
 # KG(22,9): minimal bad shore C or C plus one vertex.
 if (n,k)==(22,9) and m>=d//2+1 and m<469:
  e=min(e,((m+1)*d-M)//2+1-m)
 return max(m-1,e)

def profiles(n,k,L):
 d=C(n-k,k);M=C(n-1,k);v=n-1
 out=[]
 for r in range(L+1):
  for s in range(L-r+1):
   m=r+s
   if not m or(r==0 and s>1):continue
   emin=edge_min(n,k,m)
   zmax=crosscap(v,k,k-1,r,s)
   hmax=r*r//4
   if hmax+zmax<emin:continue
   out.append((r,s,hmax,zmax))
 return out


def hull(n,k,L):
 ps=profiles(n,k,L)
 pts={}
 for r,s,h,z in ps:
  if r:pts[Q(s,r)]=max(pts.get(Q(s,r),0),Q(z,r))
 H=[]
 for x,y in sorted(pts.items()):
  while len(H)>=2 and (H[-1][1]-H[-2][1])*(x-H[-1][0])<=(y-H[-1][1])*(H[-1][0]-H[-2][0]):H.pop()
  H.append((x,y))
 lines=[]
 for (x,y),(xx,yy) in zip(H,H[1:]):
  slope=(yy-y)/(xx-x)
  if slope>=0:lines.append((y-slope*x,slope))
 lines.append((max(pts.values()),Q(0)))
 for A,B in lines:
  den=A.denominator*B.denominator;aa=int(A*den);bb=int(B*den)
  assert all(z*den<=aa*r+bb*s for r,s,h,z in ps)
 return lines



# Replace only the component edge-cut constraint and associated profile hull.
ctx['profiles']=profiles;ctx['hull']=hull
@lru_cache(None)
def clique(v,u,s,t):
 if u<s:return C(v,u)
 lo=0;hi=C(v,u)
 while lo<hi:
  m=(lo+hi+1)//2
  if shadow(m,v,u,s)<=t:lo=m
  else:hi=m-1
 return lo

@lru_cache(None)
def clique_line(v,u,s,lo,hi):
 a0=clique(v,u,s,lo-1);a1=clique(v,u,s,hi-1)
 if lo==hi:return Q(0),Q(a1)
 if u==s:return Q(1),Q(-1)
 slope=Q(a1-a0,hi-lo);B=Q(a0)-slope*lo
 # Each upward jump is at t=shadow(z)+1; only these and lo can maximize intercept.
 for z in range(a0+1,a1+1):
  t=max(lo,shadow(z,v,u,s)+1);assert t<=hi
  B=max(B,z-slope*t)
 return slope,B

def invline(lp,n,k,lo,hi):
 v=n-1;sz=3*k+1;q=2*sz+1
 for j in range(k):
  u=v-2*k+j
  if u<k-1:continue
  a,b=clique_line(v,u,k-1,lo,hi);mult=C(2*k-j,k)*C(k,j)
  lp.add([(j,1),(sz+j,-1),(q,-mult*b)],mult*a)
 return lp

def couple(lp,n,k,lo,hi,degmax):
 v=n-1;na=k+1;nb=k;sz=na+2*nb;F=C(n-1,k-1)+1;Z=sz+na+k-1;D=na+k-1;X=na+nb;Y=sz+X;b=C(v-k,k-1);d=C(v-k+1,k);a=C(v-k,k)
 wa,wb,wc,wc2,_=base['block_rows'](v,k)
 # U: ordered pairs of retained star neighbors of an outsider; V/W: ordered pairs of outsider neighbors of a retained/deleted star vertex.
 U=lp.var(hi=degmax*(degmax-1));V=lp.var(hi=Q(F,lo)*degmax*(degmax-1));W=lp.var(hi=d*(d-1));T=lp.var(hi=a*(a-1));R=lp.var(hi=a*degmax)
 # Exact U_D=U+(b-1)(X-Y), and U_DS=(b-1)Y-U.
 lp.add([(U,1),(X,b-1),(Y,-(b-1))]+[(na+j,-C(v-2*(k-1)+j,k))for j in range(k-1)])
 lp.add([(U,1)]+[(sz+na+j,-C(v-2*(k-1)+j,k))for j in range(k-1)])
 lp.add([(Y,b-1),(U,-1)]+[(na+j,C(v-2*(k-1)+j,k))for j in range(k-1)]+[(D,-sum(wb[j]*C(v-2*(k-1)+j,k)for j in range(k-1)))])
 # V+W = full star common-neighbor count of every ordered distinct outsider pair.
 lp.add([(V,1),(W,1)]+[(j,-C(v-2*k+j,k-1))for j in range(k)],0,True)
 lp.add([(V,1)]+[(sz+j,-C(v-2*k+j,k-1))for j in range(k)])
 lp.add([(W,1),(X,-(d-1))]);lp.add([(V,1),(Y,-(degmax-1))])
 # Internal outsider pair wedges T, and cross wedges R with a retained star neighbor.
 lp.add([(T,1)]+[(sz+j,-C(v-2*k+j,k))for j in range(k)])
 lp.add([(R,1)]+[(Y+j,-C(v-2*k+1+j,k))for j in range(k)])
 # R_D=b*A0-R (every internal outsider neighbor and any full-star neighbor at center).
 lp.add([(0,b),(R,-1)]+[(X+j,-C(v-2*k+1+j,k))for j in range(k)])
 lp.add([(R,1),(Y,-a)]);lp.add([(R,1),(0,-degmax)])
 lp.add([(T,1),(0,-(a-1))]);lp.add([(U,1),(Y,-(degmax-1))]);lp.add([(U,1),(T,1),(R,2),(0,-(degmax-1)),(Y,-(degmax-1))])
 # Tangents to integer factorial moments (include all relevant thresholds).
 for w in range(1,degmax+1):
  lp.add([(Y,2*w),(U,-1)],w*(w+1))
  lp.add([(Y,2*w),(Z,-w*(w+1)),(V,-1)])
  lp.add([(0,2*w),(Y,2*w),(U,-1),(T,-1),(R,-2)],w*(w+1))
 for w in range(1,b+1):lp.add([(X,2*w-(b-1)),(Y,b-1),(U,-1)],w*(w+1))
 for w in range(1,d+1):lp.add([(X,2*w),(D,-w*(w+1)),(W,-1)])
 for w in range(1,a+1):lp.add([(0,2*w),(T,-1)],w*(w+1))
 return lp
def crossshadow(lp,n,k,lo,hi,degmax,withcouple=True):
 v=n-1;h=n-2*k;F=C(n-1,k-1)+1;na=k+1;nb=k;sz=na+2*nb;q=2*sz+1;Z=sz+na+k-1;Y=sz+na+nb
 wb=base['block_rows'](v,k)[1];zmax=Q(F,lo)-1
 if withcouple:U=len(lp.c)-5;assert lp.bounds[U][1]==degmax*(degmax-1)
 DT={a:lp.var(hi=1)for a in range(min(C(v-k,k-1),degmax)+1)};DS={a:lp.var(hi=zmax)for a in range(min(C(v-k+1,k),degmax)+1)}
 lp.add([(i,1)for i in DT.values()],1,True);lp.add([(i,1)for i in DS.values()]+[(Z,-1)],0,True)
 for D in (DT,DS):lp.add([(i,a)for a,i in D.items()]+[(Y,-1)],0,True)
 if withcouple:
  lp.add([(i,a*(a-1))for a,i in DT.items()]+[(U,-1)],0,True)
  lp.add([(i,a*(a-1))for a,i in DS.items()]+[(U+1,-1)],0,True)
 for ell in range(1,min(h,k)+1):
  j=k-ell;com=v-k
  lp.add([(j,1),(sz+j,-1)]+[(i,-C(k,ell)*(C(com,ell)-shadow(a,com,h,ell)))for a,i in DT.items()])
  if ell<=k-1:
   j=k-1-ell;com=v-k+1
   lp.add([(na+j,1),(sz+na+j,-1),(q,(F+1)*wb[j])]+[(i,-C(k-1,ell)*(C(com,ell)-shadow(a,com,h,ell)))for a,i in DS.items()],2*wb[j])
 # Mixed cross-component pairs: for fixed outsider A, a star member B at overlap j
 # outside its comp must hit every internal outsider neighbor of A. For fixed S vertex,
 # T' outside comp must hit all its T neighbors. The latter uses S-to-T cardinality k.
 for ell in range(0,h+1):
  # B = outsider (k) containing k-1-ell points of S (k-1); adds ell+1 points.
  j=k-1-ell;com=v-k+1
  if j<0 or ell+1>h:continue
  # Global retained cross pairs minus same component = full row - deleted - local.
  wc=base['block_rows'](v,k)[2]
  lp.add([(na+nb+j,-1),(Y+j,-1)]+[(i,-C(k-1,ell)*(C(com,ell+1)-shadow(a,com,h,ell+1)))for a,i in DS.items()],-wc[j])
 return lp,DT,DS
@lru_cache(None)
def cost(n,k,r,x):
 h=n-2*k;v=n-1;a=k-1;alpha=C(v,a);d=C(n-k,k);com=v-k
 S={j:shadow(x,com,h,j)for j in range(1,h+1)}
 c=Q(0);weights=[]
 for j in range(1,h):
  B=C(v-a-j,k);w=Q(alpha*d,C(v,a+j))*(Q(1,min(r,B))-Q(1,B))
  weights.append(w);c+=w*(S[h-j]-Q(h-j+1,a+j)*S[h-j+1])
 for j in range(1,h-1):assert weights[j-1]>=weights[j]*Q(h-j,a+j+1)
 return c-x

def hull_lower(pts):
 H=[]
 for x,y in pts:
  while len(H)>=2 and (H[-1][1]-H[-2][1])*(x-H[-1][0])>=(y-H[-1][1])*(H[-1][0]-H[-2][0]):H.pop()
  H.append((x,y))
 return H

@lru_cache(None)
def allpts(n,k,L,degmax):
 # For a fixed outsider component count r, combine all possible s by the
 # maximum mean retained degree allowed by the cross-incidence cap.
 v=n-1;R={}
 for r,s,h,z in profiles(n,k,L):
  if r:R[r]=max(R.get(r,Q(0)),Q(min(z,r*degmax,s*degmax),r))
 pts=[]
 for r,zmax in R.items():
  H=hull_lower([(Q(x),cost(n,k,r,x))for x in range(min(degmax,C(v-k,k-1))+1)])
  for x,y in H:
   if x<=zmax:pts.append((x,y,r))
  for (x,y),(xx,yy) in zip(H,H[1:]):
   if x<zmax<xx:pts.append((zmax,y+(yy-y)*(zmax-x)/(xx-x),r));break
 return pts

def setup(n,k):
 N=C(n,k);F=C(n-1,k-1)+1;M=N-F+1;d=C(n-k,k);b=C(n-k-1,k-1)
 if (n,k)==(22,9):
  # Spectral and iterated exact Johnson bounds for all bad shores.
  theta=C(n-k-2,k-2);cut=ceil(Q(M,d-theta)/Q(k,n));assert cut==1867
  for E,nextcut in [(Q(153793,1000),524),(Q(92546,1000),473),(Q(87910,1000),469)]:
   assert sparse(n,k,cut-1)[0]<=E<d;cut=ceil(Q(M,1)/(d-E));assert cut==nextcut
  L=cut-1;assert L==468;assert 2*(d//2+1)>L and 2*(d//2+1)-L>C(n-k-1,k)
 elif (n,k)==(15,6):
  # Conservative spectral cutoff followed by exact sparse Johnson bounds.
  theta=C(n-k-2,k-2);cut=ceil(Q(M,d-theta)/Q(k,n))
  while True:
   E=sparse(n,k,cut-1)[0];assert E<d;new=ceil(Q(M,1)/(d-E))
   if new>=cut:break
   cut=new
  L=cut-1;assert L<=45;L=45
 else:raise ValueError((n,k))
 em=Q(ceil(sparse(n,k,L)[0]*10000),10000);am=Q(ceil(sparse(n-1,k,L)[0]*10000),10000)
 # A vertex of degree a in a bad shore has independent neighborhood W.
 # Each remaining vertex has at most codeg neighbors in W; if a>=r-1,
 # charging every edge of the remainder to missing W-incidences gives e<=a(m-a).
 codeg=C(n-k-1,k);amax=0
 for m in range(2,L+1):
  for a in range(1,min(d,m-1)+1):
   r=m-a-1;eu=min(m*a//2,m*m//4,a+min(a,codeg)*r+r*r//4)
   if a>=r-1:eu=min(eu,a*(m-a))
   if eu>=max(0,(m*d-M)//2+1):amax=max(amax,a)
 assert amax==(411 if k==9 else 35),(n,k,amax)
 if k==6:assert 2*amax<d # every vertex addition within a bad shore strictly increases cut
 Aret,Bret=(Q(107314261,1555772),Q(51368202,2839))if k==9 else(Q(490,19),Q(13426,19))
 assert Aret>0 and all(y>=Aret*x-Bret for x,y,r in allpts(n,k,L,amax))
 print('setup',n,k,L,'amax',amax,'am',am,'em',em,'retention',float((d-b+Bret)/Aret),flush=True)
 return L,amax,am,em,Aret,Bret

@lru_cache(None)
def config(n,k):return setup(n,k)

def make(n,k,lo,hi,Ecap=None):
 L,amax,am,em,Aret,Bret=config(n,k)
 lp=correlated(n,k,L,lo,hi,am,em,gmax=Ecap);invline(lp,n,k,lo,hi);couple(lp,n,k,lo,hi,amax);crossshadow(lp,n,k,lo,hi,amax)
 d=C(n-k,k);b=C(n-k-1,k-1)
 lp.add([(5*k+2,Aret),(2*(3*k+1)+1,d)],d-b+Bret)
 return lp

def cover_bound(n,k,tmin):
 N=C(n,k);F=C(n-1,k-1)+1;d=C(n-k,k);b=C(n-k-1,k-1);b3=C(n-k-3,k-3);q=Q(k*(n-k),n*(n-1));B=[shadow(g,n-1,n-1-k,k-1)-g for g in range(F)]
 S=[B]
 while len(S[-1])>1:
  a=S[-1];l=1<<(len(S)-1)
  if len(a)<=l:break
  S.append([min(a[i],a[i+l])for i in range(len(a)-l)])
 def rmq(lo,hi):
  h=(hi-lo+1).bit_length()-1
  return min(S[h][lo],S[h][hi-(1<<h)+1])
 for tau in range(1,F):
  j=F-tau;p=Q(j,N);u=max(0,((d+b3)*p*p-b3*p)/(b-b3));ma=ceil(Q(k*j,n)+N*N*q*u/(k*j));low=max(0,tmin-tau);high=j-ma
  if low<=high and rmq(low,high)<=tau-1:return tau
 raise AssertionError('no cover profile')
def harmonic(n,k,A,B):
 N=C(n,k);F=C(n-1,k-1)+1;d=C(n-k,k);p=Q(F,N);q=Q(k*(n-k),n*(n-1));r=Q(k,n-k);v=p*(1-p);h=[Q(C(n-k-i,k-i),d)for i in range(k+1)]
 U=[]
 for m in range(1,n):
  rem=F;total=0
  for j in range(min(m,k),-1,-1):
   take=min(rem,C(m,j)*C(n-m,k-j));total+=j*take;rem-=take
  assert rem==0
  U.append(min((Q(total,N)-p*Q(m*k,n))/q,m*B,(n-m)*A))
 T=[[Q(min(l,m))-Q(l*m,n)for m in range(1,n)]for l in range(1,n)]
 lp=LP();g=[lp.var(hi=A+B)for _ in range(n-1)];z=lp.var(hi=n*v/q);w={i:lp.var(c=r+(-1)**i*h[i],hi=v)for i in range(2,k+1)}
 for row,u in zip(T,U):lp.add(list(zip(g,row)),u)
 lp.add([(j,-n*u)for j,u in zip(g,U)]+[(z,1)])
 lp.add([(j,m*(n-m))for m,j in enumerate(g,1)]+[(z,-1)]+[(j,-Q(i*(n-i+1))/q)for i,j in w.items()])
 lp.add([(z,q/n)]+[(j,1)for j in w.values()],v,True)
 du,val,num,xx=lp.generate();assert val is not None
 return (val+p*p-r*v)*d/p

def fastphase(lp):
 import numpy as np
 from scipy.optimize import linprog
 from scipy.sparse import lil_matrix
 from fractions import Fraction as Q
 rows=lp.le+lp.eq+[(dict((j,-a)for j,a in r.items()),-b)for r,b in lp.eq]
 n=len(lp.c);N=len(rows)
 scale=np.array([max(abs(float(l)),abs(float(u)),1.)for l,u in lp.bounds]);a=lil_matrix((N,n+1),dtype=float);rhs=np.zeros(N);rs=[]
 for i,(r,b) in enumerate(rows):
  s=max([1.]+[abs(float(v))*scale[j]for j,v in r.items()]);rs.append(s)
  for j,v in r.items():a[i,j]=float(v)*scale[j]/s
  rhs[i]=float(b)/s;a[i,n]=-1
 res=linprog(np.r_[np.zeros(n),1.],A_ub=a.tocsr(),b_ub=rhs,bounds=[(float(l)/s,float(u)/s)for(l,u),s in zip(lp.bounds,scale)]+[(0,None)],method='highs-ipm')
 if not res.success:return None,None,res.message
 if res.fun<=1e-10:return None,None,res.fun
 d=[min(0,round(float(z/s)*10**16))for z,s in zip(res.ineqlin.marginals,rs)];i=len(lp.le);j=len(lp.eq)
 dual=[[[k,v]for k,v in enumerate(d[:i])if v],[[k,v]for k,(x,y) in enumerate(zip(d[i:i+j],d[i+j:]))if(v:=x-y)]]
 z=lp.c;lp.c=[Q(0)]*n;val=lp.lower(dual);lp.c=z
 return dual,val,res.fun


def check_range(n,k,lo,hi,width,Ecap=None):
 # Fixed adjacent intervals; subdivide if a solver version proposes a weak dual.
 intervals=[(a,min(a+width-1,hi))for a in range(lo,hi+1,width)];stack=intervals[::-1];last=lo-1
 while stack:
  a,b=stack.pop();assert a==last+1;lp=make(n,k,a,b,Ecap);du,val,num=fastphase(lp)
  if val is not None and val>0:
   assert lp.lower(du)==val;last=b;print('PASS',n,k,a,b,'margin',float(val),flush=True);continue
  assert a<b,('unresolved',a,b,num)
  mid=(a+b)//2;stack.extend([(mid+1,b),(a,mid)])
 assert last==hi

def check():
 check_range(15,6,22,100,20);check_range(15,6,101,124,10)
 check_range(22,9,85,35000,2500)
 upper=Q(9043800,203491);check_range(22,9,35001,45000,1000,upper)
 assert cover_bound(15,6,125)==118 and cover_bound(22,9,35001)==18123
 n,k=22,9;N=C(n,k);F=C(n-1,k-1)+1;p=Q(F,N);q=Q(k*(n-k),n*(n-1));r=Q(k,n-k-1);d=C(n-k-1,k)
 A=((r+config(n,k)[2]/d)/(1+r)-p)*Q(n-1,k)
 B=(Q(F*(n-k),n)-45001)/(N*q)
 lower=harmonic(n,k,A,B);assert lower>upper
 print('PASS conditional rank-nine contradiction',lower,upper,flush=True)
 print('PASS all structural certificates: rank six t>=125 cover>=118; rank nine t>=35001 cover>=18123.',flush=True)

if __name__=='__main__':
 if len(sys.argv)==1:check()
 else:
  n,k,lo,hi,width=map(int,sys.argv[1:6]);ec=Q(sys.argv[6])if len(sys.argv)>6 else None
  check_range(n,k,lo,hi,width,ec)
