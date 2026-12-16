"""General-degree biconnected block-credit LP; exact rational certificates.
Based on A34's degree 4--6 proof, with analytic compact cut profiles,
all fundamental cut labels, and configurable degree caps.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix,hstack,eye,vstack
rho=F(16651,73260); lam=F(19147,73260)
def g(t):return t*lam if t<=3 else 1-F(1,t+1)-rho+lam
def comps(n,k):
 if k==1:yield (n,);return
 for i in range(n+1):
  for r in comps(n-i,k-1):yield (i,)+r

def A0(p):return {2:F(6),3:F(9,2),4:F(2),5:F(3,2)}.get(p,F(7,p+1))
def B0(p):return {3:F(1),4:F(2),5:F(1)}.get(p,F(0))
def A1(p):return {3:F(23,4),4:F(13,4),5:F(9,4),6:F(1),7:F(1),8:F(1)}.get(p,F(7,p+1))
def B1(p):return {4:F(3,2),5:F(1),6:F(1)}.get(p,F(0))
HS=[{2:F(3),3:F(1),4:F(13,20),5:F(8,15),6:F(7,15)},
    {2:F(3),3:F(1),4:F(3,5),5:F(3,5),6:F(3,7)},
    {2:F(3),3:F(1),4:F(5,8),5:F(9,16),6:F(3,7)}]
def H(h,p):return h.get(p,F(3,p))

def check_profiles(D=12):
 # The analytic proof handles unbounded p, j; this is a finite regression only.
 for j in range(2,20):
  for p in range(2,2*D+1):
   assert A0(p)+F(max(0,p-j+1),2)>=F(7,j),(j,p)
   if j>=3 and p>=3:assert A1(p)+F(5*max(0,p-j+1),12)>=F(7,j),(j,p)
 for p in range(3,2*D+1):
  for r in range(p,2*D+1):
   m=(p+r-2+2)//3
   if (m-p-r)%2:m+=1
   assert A1(p)+A1(r)+F(5*m,4)>=7,(p,r,m)
 for p in range(2,2*D+1):
  assert A0(p)+B0(p)+max(1,F(3*(p-2),2))>=7
  if p>=3:assert A1(p)+B1(p)+F(5*(p-2),4)>=7
 for j in range(1,7):
  for s in range(1,4):
   ps=list(range(2,j+s))
   if not ps:continue
   for c in comps(j,len(ps)):
    deg=sum(p*x for p,x in zip(ps,c))
    if deg%2 or 2*s>deg-2*(j-1):continue
    if j==1 and (deg!=2 or s!=1):continue
    if sum(max(0,p-j+1)*x for p,x in zip(ps,c))>2*s:continue
    for h in HS:assert sum(H(h,p)*x for p,x in zip(ps,c))>=4-s,(j,s,c)
 print('PASS analytic compact-profile regressions',flush=True)

class LP:
 def __init__(self):self.keys=[];self.ids={};self.E=[];self.U=[];self.obj=[]
 def add(self,k):
  self.ids[k]=len(self.keys);self.keys.append(k);self.obj.append(F(0))
 def row(self,a):
  d={}
  for k,v in a:
   i=self.ids[k];d[i]=d.get(i,F(0))+F(v)
  return {i:v for i,v in d.items() if v}
 def eq(self,a,b=0):self.E.append((self.row(a),F(b)))
 def ub(self,a,b=0):self.U.append((self.row(a),F(b)))
 def objective(self,k,v):self.obj[self.ids[k]]=F(v)

def make(D,lo,hi=None,kind='all',pmin=2,require2=False,rmax=6,star='full',high_required=False):
 no2=kind in ('three','four');has2=kind=='two';kmin=4 if kind=='four' else 3 if no2 else 2
 pmin=max(pmin,kmin)
 ts=[(d,p) for d in range(4,D+1) for p in range(pmin,min(d,hi-1 if hi is not None else d)+1)]
 n=len(ts);pairs=list(combinations_with_replacement(range(n),2));ds=tuple(range(4,D+1));lp=LP();eq=lp.eq;ub=lp.ub
 for i in range(n):
  for name in ['n','r','leaf']+[f's{r}' for r in range(2,rmax+1)]:lp.add((name,i))
 lp.add(('t',))
 for i,j in pairs:
  for name in ['m','w','z','j1','j2','p1','p2']+[f'z{r}' for r in range(2,rmax+1)]:lp.add((name,i,j))
 st=[]
 if star=='full':
  st=[list(comps(p,len(ds))) for d,p in ts]
  for i,(d,p) in enumerate(ts):
   for si,c in enumerate(st[i]):
    lp.add(('H',i,si))
    for j,(dd,pp) in enumerate(ts):
     if c[dd-4]:lp.add(('X',i,si,j))
 elif star=='wedge':
  for i,(d,p) in enumerate(ts):
   for j,(dd,pp) in enumerate(ts):
    for b in ds:lp.add(('X',i,j,b))
 def ag(name,fn=lambda i,j:1):return [((name,i,j),fn(i,j)) for i,j in pairs]
 def ni(name,fn=lambda i:1):return [((name,i),fn(i)) for i in range(n)]
 def t(v=1):return [(('t',),v)]
 def inc(name,i,sgn=1):return [((name,a,b),sgn*(int(a==i)+int(b==i))) for a,b in pairs if i in (a,b)]
 def zs(r):return f'z{r}'
 def ss(r):return f's{r}'
 def R(i,j):return 1-F(1,ts[i][0])-F(1,ts[j][0])
 eq(ni('n'),1);eq(ag('w')+t(),1);eq(ni('r')+t(-1))
 ub(t(),F(1,lo))
 if hi is not None:ub(t(-1),-F(1,hi))
 if require2:ub([( ('n',i),-1) for i,(d,p) in enumerate(ts) if p==2]+t())
 if high_required:ub([( ('n',i),-1) for i,(d,p) in enumerate(ts) if d==D]+t())
 for r in range(2,kmin):eq(ag(zs(r)))
 for i,(d,p) in enumerate(ts):
  ub([(('r',i),1),(('n',i),-1)])
  ub([(('leaf',i),1),(('n',i),-1)])
  # UST leaf event implies its only edge has fundamental cut exactly p.
  if p<=rmax:
   ub([(('leaf',i),1)]+inc(zs(p),i,-1)+(inc(zs(p-1),i) if p>2 else []))
  # Expected number of tree incident edges is >=1 and <= p.
  ub([(('n',i),1)]+inc('w',i,-1))
  # No independence needed: a nonleaf has at least two tree incidences.
  ub([(('n',i),2),(('leaf',i),-1)]+inc('w',i,-1))
  if hi is not None:
   # All nontrivial transfer-current eigenvalues <=1-alpha by port response.
   alpha=1/(1+2*F(D-2,D)*F((p*p//4)*(hi-2),p));u=1-alpha
   for j in range(p-1):
    ub([(('leaf',i),-1),(('n',i),alpha**j*(2+j*u))]+inc('w',i,-alpha**j))
 for p in range(2,rmax+1):
  ub([(('leaf',i),1) for i,(d,pp) in enumerate(ts) if pp==p]+ag(zs(p),lambda i,j:-1)+(ag(zs(p-1)) if p>2 else []))
 # Quotient-tree singleton and incidence inequalities for every cut label.
 for r in range(2,rmax+1):
  ub(ag(zs(r),lambda i,j:2)+ni(ss(r),lambda i:-1)+t(2),1)
  ub(ni(ss(r),lambda i:ts[i][1]-1)+ag(zs(r),lambda i,j:-r)+sum((ag(zs(k)) for k in range(2,r)),[]))
  if r>2:
   ub(ni(ss(r),lambda i:ts[i][1]-2)+ag(zs(r),lambda i,j:-2*(r-2))+sum((ag(zs(k),lambda i,j:2) for k in range(2,r)),[]))
   ub(ni(ss(r),lambda i:max(0,(ts[i][1]-2+r-3)//(r-2)-1))+ag(zs(r),lambda i,j:-1))
  for i,(d,p) in enumerate(ts):
   ub([((ss(r),i),1),(('n',i),-1)])
   if r>2:ub([((ss(r-1),i),1),((ss(r),i),-1)])
   ub([((ss(r),i),p-2)]+inc(zs(r),i,-(r-2))+sum((inc(zs(k),i) for k in range(2,r)),[]))
   ub([(('n',i),1),((ss(r),i),-1)]+inc('w',i,-1)+inc(zs(r),i))
 # Universal compact quotient-cluster inequality, any cut label and
 # any positive integer charge constant C>r. On j>=2 clusters use
 # A_p=max(C/2-(p-1)/2,C/(p+1)), since the maximum over j is at
 # j=2 or j=p+1. Singletons use P>=p+2*(m-1), m>=ceil((p-2)/(r-2)).
 for r in range(3,rmax+1):
  for C in range(r+1,2*r+4):
   def aa(p):return max(F(C-p+1,2),F(C,p+1))
   def bb(p):
    m=max(1,(p-2+r-3)//(r-2));P=max(kmin*m,p+2*(m-1))
    return max(F(0),C-aa(p)-F(P,2))
   ub(ag(zs(r),lambda i,j:C-r)+sum((ag(zs(k)) for k in range(2,r)),[])+ni('n',lambda i:-aa(ts[i][1]))+ni(ss(r),lambda i:-bb(ts[i][1]))+t(C))
 # Generalized compact profiles.
 ub(ag('z3',lambda i,j:4)+ag('z2')+ni('n',lambda i:-A0(ts[i][1]))+ni('s3',lambda i:-B0(ts[i][1]))+t(7))
 if no2:ub(ag('z3',lambda i,j:F(9,2))+ni('n',lambda i:-A1(ts[i][1]))+ni('s3',lambda i:-B1(ts[i][1]))+t(7))
 for h in HS:
  ub(ag('z2',lambda i,j:2)+ni('n',lambda i:-H(h,ts[i][1]))+t(4 if has2 else 0))
  if has2:ub(ni('n',lambda i:-H(h,ts[i][1]))+t(6))
 ub(ag('z2')+ni('n',lambda i:F(ts[i][1]%2,2))+t(),1)
 # Layered weighted two-forest identity. Also retain lower-label bounds.
 for r in range(3,rmax+1):
  ub(ag('j1',lambda i,j:3*R(i,j))+ag('j2',lambda i,j:3*R(i,j))+ag('z',lambda i,j:-R(i,j))+ag('w',lambda i,j:-2*R(i,j)/(r+1))+sum((ag(zs(k),lambda i,j:-2*R(i,j)/(k*(k+1))) for k in range(2,r+1)),[]))
 subsets=set()
 for i,j in pairs:
  S={i,j};subsets.add(tuple(sorted(S)));subsets.add(tuple(k for k in range(n) if k not in S))
 for k in (0,1):
  for v in set(a[k] for a in ts):
   for f in (lambda a:a[k]==v,lambda a:a[k]!=v,lambda a:a[k]<=v,lambda a:a[k]>v):subsets.add(tuple(i for i,a in enumerate(ts) if f(a)))
 for S in sorted(subsets):
  if S and len(S)<n:ub([(('w',i,j),1) for i,j in pairs if i in S and j in S]+[(('n',i),-1) for i in S])
 for i,(d,p) in enumerate(ts):
  eq(inc('m',i)+[(('n',i),-p)])
  eq([(('p1',a,b),1) for a,b in pairs if i==a]+[(('p2',a,b),1) for a,b in pairs if i==b and a!=b]+[(('n',i),-1),(('r',i),1)])
  ub([(('j1',a,b),-1) for a,b in pairs if i==a]+[(('j2',a,b),-1) for a,b in pairs if i==b and a!=b]+[(('n',i),F(1,p)),(('r',i),-F(1,p))])
  if star=='full':
   eq([(('H',i,si),1) for si in range(len(st[i]))]+[(('n',i),-1)])
   for si,c in enumerate(st[i]):
    for dd in ds:
     if c[dd-4]:eq([(('X',i,si,j),1) for j,(ddd,pp) in enumerate(ts) if ddd==dd]+[(('H',i,si),-c[dd-4])])
   for j,(dd,pp) in enumerate(ts):
    eq([(('X',i,si,j),1) for si,c in enumerate(st[i]) if c[dd-4]]+[(('m',min(i,j),max(i,j)),-(2 if i==j else 1))])
  elif star=='wedge':
   for j,(dd,pp) in enumerate(ts):
    eq([(('X',i,j,b),1) for b in ds]+[(('m',min(i,j),max(i,j)),-(p-1)*(2 if i==j else 1))])
   for a in ds:
    for b in ds:
     if a<b:eq([(('X',i,j,b),1) for j,(dd,pp) in enumerate(ts) if dd==a]+[(('X',i,j,a),-1) for j,(dd,pp) in enumerate(ts) if dd==b])
   # Integer degree-profile second moments: W_aa >= 2k M_a-k(k+1)n.
   for a in ds:
    js=[j for j,(dd,pp) in enumerate(ts) if dd==a]
    for k in range(p):
     ub([(('X',i,j,a),-1) for j in js]+[(('m',min(i,j),max(i,j)),2*k*(2 if i==j else 1)) for j in js]+[(('n',i),-k*(k+1))])
 Rmax=1-F(2,D)
 for i,j in pairs:
  di,pi=ts[i];dj,pj=ts[j];r=R(i,j)
  alt=(F(3,4)-F(1,di))/(pi-1)+(F(3,4)-F(1,dj))/(pj-1);ell=alt/(r+alt);U=F(1)
  if hi is not None:
   L=min(hi-1,max(2,hi+3-pi-pj));U=Rmax*L/(Rmax*L+r)
   if no2:U=min(U,Rmax*(hi-1)/(Rmax*(hi-1)+(kmin-1)*r))
   cn=max(0,pi+pj-hi)
   if cn:U=min(U,2*Rmax/(2*Rmax+r*cn))
  def u(z):ub([((a,i,j),v) for a,v in z])
  def e(z):eq([((a,i,j),v) for a,v in z])
  u([('m',ell),('w',-1)]);u([('w',1),('m',-U)]);u([('w',ell),('z',-1)]);u([('z',1),('w',-(ell+U)),('m',ell*U)])
  u([('z',F(1,2)),('j1',-1),('j2',-1)]);u([('j1',1),('j2',1),('z',-1)])
  e([('p1',1),('p2',1),('w',-1)]);u([('j1',1),('p1',-U)]);u([('j2',1),('p2',-U)])
  for k in range(2,rmax+1):
   if k>2:u([(zs(k-1),1),(zs(k),-1)])
   u([(zs(k),1),('w',-1)])
   floor=F(1,2)/(F(1,2)+(k-1)*r)
   if floor>ell:
    u([(zs(k),floor-ell),('m',floor*ell),('w',-floor)])
    u([('w',ell),(zs(k),floor-ell),('z',-1)])
   if hi is not None and pi+pj>hi+k-1:e([(zs(k),1)])
  if star!='none':
   for base in ds:
    ci=F(pi-1,1)/(1-F(1,di)-F(1,base));cj=F(pj-1,1)/(1-F(1,dj)-F(1,base));l=1/(1+r*ci*cj/(ci+cj))
    a=r*l*l*cj*cj/(ci+cj)**2;b=r*l*l*ci*ci/(ci+cj)**2;pen=[]
    for ii,jj,coeff,C0 in ([(i,j,a,ci)] if i==j else [(i,j,a,ci),(j,i,b,cj)]):
     d,p=ts[ii];dd,pp=ts[jj]
     if star=='full':
      for si,c in enumerate(st[ii]):
       if not c[dd-4]:continue
       C=sum(F(x,1)/(1-F(1,d)-F(1,ddd)) for ddd,x in zip(ds,c))-1/(1-F(1,d)-F(1,dd))
       pen.append((('X',ii,si,jj),coeff*(C-C0)))
     else:
      for ddd in ds:
       pen.append((('X',ii,jj,ddd),coeff*(1/(1-F(1,d)-F(1,ddd))-C0/(p-1))))
    ub([(('m',i,j),l),(('w',i,j),-1)]+[(k,-v) for k,v in pen])
    ub([(('z',i,j),1),(('w',i,j),-(l+U)),(('m',i,j),l*U)]+[(k,-max(F(0),v)*(U-ell)) for k,v in pen])
    ub([(('w',i,j),l),(('z',i,j),-1)]+[(k,-max(F(0),v)*U) for k,v in pen])
  if hi is not None:
   if pi+pj>hi and min(pi,pj)>=3:e([('z2',1)])
   if pi+pj>hi+2:e([('z3',1),('z2',-1)])
   s0=1 if pmin==2 else pmin+1;si=max(s0,pi if pi>=3 else 1);sj=max(s0,pj if pj>=3 else 1)
   lmax=2+(hi-si-sj)//s0
   if lmax<2:e([('z2',1)])
   else:
    coeff=Rmax*(lmax-1)/r;u([('z2',1),('w',coeff),('m',-coeff)])
  if i==j:e([('p2',1)]);e([('j2',1)])
 for i,(d,p) in enumerate(ts):
  att=F(0) if hi is None else 1/(1+d*Rmax*(F(p*p//4*(hi-2),p)+1))
  base=rho+F(1,d)+g(d-p)-att/p;debit=g(p) if p<d else 2*lam-rho
  lp.objective(('n',i),-base);lp.objective(('r',i),base+debit)
  for a,b in pairs:
   if i==a:lp.objective(('j1',a,b),1-att)
   if i==b and a!=b:lp.objective(('j2',a,b),1-att)
 return lp,ts

def matrices(lp):
 def mat(rows):
  rr=[];cc=[];dd=[];bb=[]
  for r,(d,b) in enumerate(rows):
   bb.append(float(b))
   for i,v in d.items():rr.append(r);cc.append(i);dd.append(float(v))
  return csr_matrix((dd,(rr,cc)),shape=(len(rows),len(lp.keys))),np.array(bb)
 E,b=mat(lp.E);A,d=mat(lp.U);return E,b,A,d,np.array([float(v) for v in lp.obj])
def exact_bound(lp,y,z,cap,scale=10**11):
 y=[F(round(float(v)*scale),scale) for v in y];z=[max(F(0),F(round(float(v)*scale),scale)) for v in z]
 residual=list(lp.obj);bound=F(0)
 for mult,(row,rhs) in zip(y+z,lp.E+lp.U):
  if mult:
   bound+=mult*rhs
   for i,v in row.items():residual[i]-=mult*v
 return bound+cap*sum(max(F(0),v) for v in residual)
def certificate(lp,D,display=False,star='full'):
 cap=D*(D-1) if star=='wedge' else D
 E,b,A,d,c=matrices(lp);r=linprog(-c,A_ub=A,b_ub=d,A_eq=E,b_eq=b,bounds=(0,cap),method='highs')
 if not r.success:
  print('solver failure',r.message,flush=True);return None
 v=exact_bound(lp,-r.eqlin.marginals,-r.ineqlin.marginals,cap)
 if display:
  print('primal',-r.fun,'exact',float(v),'vars',len(lp.keys),'eq',len(lp.E),'ub',len(lp.U),flush=True)
  if v>0:
   print('types',[(k,round(x,6)) for k,x in zip(lp.keys,r.x) if x>1e-5 and k[0] in ('n','r','t')],flush=True)
   print('edge data',[(k,round(x,6)) for k,x in zip(lp.keys,r.x) if x>1e-5 and k[0] in ('m','w','z2','z3')],flush=True)
 return v
if __name__=='__main__':
 import sys,time
 D=int(sys.argv[1]) if len(sys.argv)>1 else 7
 lo=int(sys.argv[2]) if len(sys.argv)>2 else 40
 hi=None if len(sys.argv)<4 or sys.argv[3]=='inf' else int(sys.argv[3]);kind=sys.argv[4] if len(sys.argv)>4 else 'all';pmin=int(sys.argv[5]) if len(sys.argv)>5 else 2
 star=sys.argv[6] if len(sys.argv)>6 else 'wedge';rmax=int(sys.argv[7]) if len(sys.argv)>7 else 6
 check_profiles(D)
 t=time.time();lp,ts=make(D,lo,hi,kind,pmin,rmax=rmax,star=star);print('build seconds',time.time()-t,flush=True);v=certificate(lp,D,True,star);print('exact',v,'seconds',time.time()-t,flush=True)
