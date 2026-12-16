"""Exact rational block-credit relaxation for original degrees 4,5,6.
SciPy proposes multipliers; every accepted bound is checked in Fraction.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, hstack, eye
rho=F(16651,73260); lam=F(19147,73260)
def g(t):return t*lam if t<=3 else 1-F(1,t+1)-rho+lam
def comps(n,k):
 if k==1:yield (n,);return
 for i in range(n+1):
  for r in comps(n-i,k-1):yield (i,)+r
A0={2:F(6),3:F(9,2),4:F(2),5:F(3,2),6:F(1)}
B0={2:F(0),3:F(1),4:F(2),5:F(1),6:F(0)}
A1={3:F(23,4),4:F(13,4),5:F(9,4),6:F(1)}
B1={3:F(0),4:F(3,2),5:F(1),6:F(1)}
HS=[{2:F(3),3:F(1),4:F(13,20),5:F(8,15),6:F(7,15)},
    {2:F(3),3:F(1),4:F(3,5),5:F(3,5),6:F(3,7)},
    {2:F(3),3:F(1),4:F(5,8),5:F(9,16),6:F(3,7)}]
def check_profiles():
 count=[0,0,0]
 for no2,A,B,charge in [(False,A0,B0,F(3,2)),(True,A1,B1,F(5,4))]:
  ps=tuple(A);assert min(A.values())*7>=7
  for j in range(1,7):
   for c in comps(j,len(ps)):
    deg=sum(p*x for p,x in zip(ps,c));lim=deg-2*(j-1)
    lower=sum(max(0,p-j+1)*x for p,x in zip(ps,c))
    for m in range(lim+1):
     for m3 in (range(m+1) if not no2 else [m]):
      m2=m-m3
      if m3%2!=deg%2 or 2*m2+3*m3<lower:continue
      if j==1 and m3<deg-2:continue
      assert sum((A[p]+(B[p] if j==1 else 0))*x for p,x in zip(ps,c))+m2+charge*m3>=7
      count[no2]+=1
 ps=tuple(range(2,7))
 for h in HS:assert min(h.values())*7>=3
 for j in range(1,7):
  for c in comps(j,5):
   deg=sum(p*x for p,x in zip(ps,c));lim=(deg-2*(j-1))//2
   if deg%2:continue
   for s in range(1,lim+1):
    if j==1 and (deg!=2 or s!=1):continue
    if sum(max(0,p-j+1)*x for p,x in zip(ps,c))>2*s:continue
    if any(x and p>j-1+s for p,x in zip(ps,c)):continue
    for h in HS:assert sum(h[p]*x for p,x in zip(ps,c))>=4-s
    count[2]+=1
 print('PASS compact profile inequalities',count,flush=True)
def make(lo,hi,kind='all',pmin=2,require2=False,root_filter=None):
 assert lo>=3 and (hi is None or hi>=lo)
 no2=kind in ('three','four');has2=kind=='two'
 if no2:pmin=max(3,pmin)
 types=[(d,p) for d in range(4,7) for p in range(pmin,d+1) if hi is None or p<hi]
 n=len(types);pairs=list(combinations_with_replacement(range(n),2));ds=(4,5,6)
 keys=[('n',i) for i in range(n)]+[('s',i) for i in range(n)]+[('r',i) for i in range(n)]+[('t',)]
 for i,j in pairs:keys += [(name,i,j) for name in ('m','w','z','j1','j2','p1','p2','z2','z3')]
 st=[list(comps(p,3)) for d,p in types]
 for i,(d,p) in enumerate(types):
  for si,c in enumerate(st[i]):
   keys.append(('H',i,si));keys += [('X',i,si,j) for j,(dd,pp) in enumerate(types) if c[dd-4]]
 ids={k:i for i,k in enumerate(keys)}
 def vec(a):
  z={}
  for k,v in a:
   i=ids[k];z[i]=z.get(i,F(0))+F(v)
  return {i:v for i,v in z.items() if v}
 EQ=[];UB=[]
 def eq(a,b=0):EQ.append((vec(a),F(b)))
 def ub(a,b=0):UB.append((vec(a),F(b)))
 def ag(name,fn=lambda i,j:1):return [((name,i,j),fn(i,j)) for i,j in pairs]
 def ni(name,fn=lambda i:1):return [((name,i),fn(i)) for i in range(n)]
 def t(v=1):return [(('t',),v)]
 def inc(name,i,sgn=1):return [((name,a,b),sgn*(int(a==i)+int(b==i))) for a,b in pairs if i in (a,b)]
 eq(ni('n'),1);eq(ag('w')+t(),1);eq(ni('r')+t(-1))
 ub(t(),F(1,lo))
 if hi is not None:ub(t(-1),-F(1,hi))
 if no2:eq(ag('z2'))
 if kind=='four':eq(ag('z3'))
 if require2:ub([( ('n',i),-1) for i,(d,p) in enumerate(types) if p==2]+t())
 for i,(d,p) in enumerate(types):
  ub([(('r',i),1),(('n',i),-1)]);ub([(('s',i),1),(('n',i),-1)])
  if root_filter is not None and not root_filter(d,p):eq([(('r',i),1)])
  ub([(('s',i),p-2)]+inc('z3',i,-1)+inc('z2',i))
  ub([(('n',i),1),(('s',i),-1)]+inc('w',i,-1)+inc('z3',i))
  if p>=3:ub([(('n',i),1)]+inc('w',i,-1)+inc('z2',i))
 ub(ag('z3',lambda i,j:2)+ni('s',lambda i:-1)+t(2),1)
 ub(ni('s',lambda i:types[i][1]-1)+ag('z3',lambda i,j:-3)+ag('z2'))
 ub(ni('s',lambda i:types[i][1]-2)+ag('z3',lambda i,j:-2)+ag('z2',lambda i,j:2))
 ub(ni('s',lambda i:max(0,types[i][1]-3))+ag('z3',lambda i,j:-1))
 ub(ag('z3',lambda i,j:4)+ag('z2')+ni('n',lambda i:-A0[types[i][1]])+ni('s',lambda i:-B0[types[i][1]])+t(7))
 if no2:ub(ag('z3',lambda i,j:F(9,2))+ni('n',lambda i:-A1[types[i][1]])+ni('s',lambda i:-B1[types[i][1]])+t(7))
 for h in HS:
  ub(ag('z2',lambda i,j:2)+ni('n',lambda i:-h[types[i][1]])+t(4 if has2 else 0))
  if has2:ub(ni('n',lambda i:-h[types[i][1]])+t(6))
 ub(ag('z2')+ni('n',lambda i:F(types[i][1]%2,2))+t(),1)
 def R(i,j):return 1-F(1,types[i][0])-F(1,types[j][0])
 ub(ag('j1',lambda i,j:3*R(i,j))+ag('j2',lambda i,j:3*R(i,j))+ag('z',lambda i,j:-R(i,j))+ag('w',lambda i,j:-R(i,j)/2)+ag('z3',lambda i,j:-R(i,j)/6)+ag('z2',lambda i,j:-R(i,j)/3))
 subsets=set()
 for i,j in pairs:
  S={i,j};subsets.add(tuple(sorted(S)));subsets.add(tuple(k for k in range(n) if k not in S))
 for k in (0,1):
  for v in set(a[k] for a in types):
   for f in (lambda a:a[k]==v,lambda a:a[k]!=v,lambda a:a[k]<=v,lambda a:a[k]>v):subsets.add(tuple(i for i,a in enumerate(types) if f(a)))
 for S in sorted(subsets):
  if not S or len(S)==n:continue
  ub([(('w',i,j),1) for i,j in pairs if i in S and j in S]+[(('n',i),-1) for i in S])
 for i,(d,p) in enumerate(types):
  eq(inc('m',i)+[(('n',i),-p)])
  eq([(('p1',a,b),1) for a,b in pairs if i==a]+[(('p2',a,b),1) for a,b in pairs if i==b and a!=b]+[(('n',i),-1),(('r',i),1)])
  ub([(('j1',a,b),-1) for a,b in pairs if i==a]+[(('j2',a,b),-1) for a,b in pairs if i==b and a!=b]+[(('n',i),F(1,p)),(('r',i),-F(1,p))])
  eq([(('H',i,si),1) for si in range(len(st[i]))]+[(('n',i),-1)])
  for si,c in enumerate(st[i]):
   for dd in ds:
    if c[dd-4]:eq([(('X',i,si,j),1) for j,(ddd,pp) in enumerate(types) if ddd==dd]+[(('H',i,si),-c[dd-4])])
  for j,(dd,pp) in enumerate(types):
   eq([(('X',i,si,j),1) for si,c in enumerate(st[i]) if c[dd-4]]+[(('m',min(i,j),max(i,j)),-(2 if i==j else 1))])
 for i,j in pairs:
  di,pi=types[i];dj,pj=types[j];r=R(i,j)
  alt=(F(3,4)-F(1,di))/(pi-1)+(F(3,4)-F(1,dj))/(pj-1);ell=alt/(r+alt);U=F(1)
  if hi is not None:
   L=min(hi-1,max(2,hi+3-pi-pj));U=F(2,3)*L/(F(2,3)*L+r)
   if no2:U=min(U,F(2,3)*(hi-1)/(F(2,3)*(hi-1)+2*r))
   cn=max(0,pi+pj-hi)
   if cn:U=min(U,F(4,3)/(F(4,3)+r*cn))
  def u(z):ub([((a,i,j),v) for a,v in z])
  def e(z):eq([((a,i,j),v) for a,v in z])
  u([('m',ell),('w',-1)]);u([('w',1),('m',-U)]);u([('w',ell),('z',-1)]);u([('z',1),('w',-(ell+U)),('m',ell*U)])
  u([('z',F(1,2)),('j1',-1),('j2',-1)]);u([('j1',1),('j2',1),('z',-1)])
  e([('p1',1),('p2',1),('w',-1)]);u([('j1',1),('p1',-U)]);u([('j2',1),('p2',-U)])
  u([('z2',1),('z3',-1)]);u([('z3',1),('w',-1)])
  for name,k in [('z2',2),('z3',3)]:
   floor=F(1,2)/(F(1,2)+(k-1)*r)
   if floor>ell:
    u([(name,floor-ell),('m',floor*ell),('w',-floor)])
    u([('w',ell),(name,floor-ell),('z',-1)])
  for base in ds:
   ci=F(pi-1,1)/(1-F(1,di)-F(1,base));cj=F(pj-1,1)/(1-F(1,dj)-F(1,base));l=1/(1+r*ci*cj/(ci+cj))
   a=r*l*l*cj*cj/(ci+cj)**2;b=r*l*l*ci*ci/(ci+cj)**2;pen=[]
   for ii,jj,coeff,C0 in ([(i,j,a,ci)] if i==j else [(i,j,a,ci),(j,i,b,cj)]):
    d,p=types[ii];dd,pp=types[jj]
    for si,c in enumerate(st[ii]):
     if not c[dd-4]:continue
     C=sum(F(x,1)/(1-F(1,d)-F(1,ddd)) for ddd,x in zip(ds,c))-1/(1-F(1,d)-F(1,dd))
     pen.append((('X',ii,si,jj),coeff*(C-C0)))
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
    coeff=F(2,3)*(lmax-1)/r;u([('z2',1),('w',coeff),('m',-coeff)])
  if i==j:e([('p2',1)]);e([('j2',1)])
 obj=[F(0)]*len(keys)
 for i,(d,p) in enumerate(types):
  att=F(0) if hi is None else 1/(1+d*F(2,3)*(F(p*p//4*(hi-2),p)+1))
  base=rho+F(1,d)+g(d-p)-att/p;debit=g(p) if p<d else 2*lam-rho
  obj[ids['n',i]]=-base;obj[ids['r',i]]=base+debit
  for a,b in pairs:
   if i==a:obj[ids['j1',a,b]]=1-att
   if i==b and a!=b:obj[ids['j2',a,b]]=1-att
 return keys,EQ,UB,obj
def matrices(data):
 keys,EQ,UB,obj=data
 def mat(rows):
  rr=[];cc=[];dd=[];bb=[]
  for r,(d,b) in enumerate(rows):
   bb.append(float(b))
   for i,v in d.items():rr.append(r);cc.append(i);dd.append(float(v))
  return csr_matrix((dd,(rr,cc)),shape=(len(rows),len(keys))),np.array(bb)
 E,b=mat(EQ);A,d=mat(UB);return E,b,A,d,np.array([float(v) for v in obj])
def exact_bound(data,y,z,scale=10**11):
 keys,EQ,UB,obj=data
 y=[F(round(float(v)*scale),scale) for v in y];z=[max(F(0),F(round(float(v)*scale),scale)) for v in z]
 residual=list(obj);bound=F(0)
 for mult,(row,rhs) in zip(y+z,EQ+UB):
  if mult:
   bound+=mult*rhs
   for i,v in row.items():residual[i]-=mult*v
 return bound+6*sum(max(F(0),v) for v in residual)
def certificate(data):
 E,b,A,d,c=matrices(data);r=linprog(-c,A_ub=A,b_ub=d,A_eq=E,b_eq=b,bounds=(0,6),method='highs')
 if r.success:return exact_bound(data,-r.eqlin.marginals,-r.ineqlin.marginals)
 m=E.shape[0];k=A.shape[0];n=len(c)
 M=hstack([-E.T,E.T,-A.T,-eye(n)],format='csr')
 cost=np.r_[b,-b,d,np.full(n,6.)]
 rows=csr_matrix(np.vstack([cost]))
 from scipy.sparse import vstack
 r=linprog(np.zeros(len(cost)),A_ub=vstack([M,rows]),b_ub=np.r_[-c,-1e-5],bounds=(0,None),method='highs')
 if not r.success:raise RuntimeError('No candidate dual: '+r.message)
 return exact_bound(data,r.x[:m]-r.x[m:2*m],r.x[2*m:2*m+k])
def partial_cases():
 yield (40,None,'all',2,False)
 for q in range(20,40):yield (q,q,'two',3,False)
 for q in range(13,40):yield (q,q,'two',2,True)
 for q in range(12,40):yield (q,q,'three',3,False)
def run(cases):
 check_profiles();worst=None;count=0
 for args in cases:
  val=certificate(make(*args));print(args,'approx',float(val),flush=True)
  assert val<-F(1,50000),(args,val)
  worst=val if worst is None else max(worst,val);count+=1
 print('PASS exact LP certificates',count,'worst',worst,flush=True)
if __name__=='__main__':run(partial_cases())
