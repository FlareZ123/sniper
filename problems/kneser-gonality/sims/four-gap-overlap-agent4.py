#!/usr/bin/env python3
"""Rank-eight full saturation: exact four-gap overlap and graphical-core packing.
SciPy proposes multipliers; every accepted certificate is rationally checked.
"""
from pathlib import Path
from functools import lru_cache
from fractions import Fraction as Q
from math import ceil
import runpy,sys
base=runpy.run_path(str(Path(__file__).with_name('cross-incidence-agent4.py')))
C,Hrows,shadow,LP,sparse,correlated,phase=(base[s]for s in ('C','Hrows','shadow','LP','sparse','correlated','phase'))
SCALE=10**16

def generate(self,exact=True):
 import numpy as np
 from scipy.optimize import linprog
 from scipy.sparse import lil_matrix
 def mat(rs):
  a=lil_matrix((len(rs),len(self.c)),dtype=float)
  for i,(r,b)in enumerate(rs):
   for j,v in r.items():a[i,j]=float(v)
  return a.tocsr(),np.array([float(b)for _,b in rs])
 A,b=mat(self.le);E,f=mat(self.eq)
 res=linprog(np.array(self.c,float),A_ub=A,b_ub=b,A_eq=E,b_eq=f,bounds=[(float(l),float(u))for l,u in self.bounds],method='highs')
 if not res.success:return None,None,res.message,None
 if not exact:return None,res.fun,res.fun,res.x
 dual=[[[i,int(round(float(a)*SCALE))]for i,a in enumerate(z)if round(float(a)*SCALE) and (eq or a<0)]for z,eq in [(res.ineqlin.marginals,False),(res.eqlin.marginals,True)]]
 return dual,self.lower(dual),res.fun,res.x

LP.generate=generate

@lru_cache(None)
def min_support(a,r):return next(z for z in range(r+1)if C(z,2)>=a)

def local(n,k,m,lam,extra=True):
 N=C(n,k);h=n-2*k;v=n-k;L=LP();assert h in (3,4)
 d=C(v,k);dd=C(v-1,k);R=k+2;Jmax=C(R,k)
 elo=max(m-1,(m*d-C(n-1,k))//2+1);ehi=m*m//4
 if elo>ehi:return None
 E=L.var(c=-Q(2,d)-lam,lo=elo,hi=ehi);degmax=min(m-1,d)
 D={a:L.var(hi=m)for a in range(1,degmax+1)}
 L.add([(i,1)for i in D.values()],m,True);L.add([(i,a)for a,i in D.items()]+[(E,-2)],0,True)
 J={j:L.var(hi=min(m*(m-1),m*C(k,j)*C(v,k-j)))for j in range(k)}
 L.add([(J[0],1),(E,-2)],0,True);L.add([(i,1)for i in J.values()],m*(m-1),True)
 for H in Hrows(n,k)[1:]:L.add([(J[j],-H[j])for j in J],m)
 W={j:L.var(hi=m*degmax*(degmax-1))for j in range(max(1,k-h),k)}
 L.add([(i,1)for i in W.values()]+[(i,-a*(a-1))for a,i in D.items()],0,True)
 for j,i in W.items():L.add([(i,1),(J[j],-min(degmax,C(h+j,k)))])
 for H in Hrows(v,h)[1:]:L.add([(W[j],-H[j-k+h])for j in W]+[(E,-2)])
 # Stronger common-neighbor bound: max codegree over all pairs of distinct vertices.
 # Also sum deg^2 yields triangle-free inequalities e.g. each edge endpoints degrees sum <=m.
 if extra:
  L.add([(i,a*a)for a,i in D.items()]+[(E,-m)])
 # At level k+1: profiles (a,b,u), where u counts union of complement (h-1)-sets on right.
 # For h=3 exact union of two interior events: correction subtracts intersection; needs
 # support of a (left complements singletons -> a) and of b (right complements pairs).
 X1={};nc=C(n,k+1)
 for a in range(min(m,k+1)+1):
  for b in range(min(m-a,dd)+1):
   if not(a or b)or(a*b and(max(a,b)>degmax or a*b>ehi)):continue
   if h==4 and a*b:
    us=range(next(u for u in range(k+4)if C(u,3)>=b),min(k+3,3*b)+1)
    prof=[]
    for u in us:
     wlo=max(shadow(b,k+3,3,2),(3*b+max(1,u-2)-1)//max(1,u-2),u)
     whi=min(C(u,2),3*b)
     if wlo<=whi:
      prof.extend((u,w)for w in sorted({wlo,whi}))
   else:prof=[(u,0)for u in (sorted({min_support(b,k+2),min(k+2,2*b)})if h==3 and a*b else [0])]
   for u,w in prof:
    cost=Q(2*N,nc)*Q(k+1-a,k+1)*Q(dd-b,dd)if a*b else 0
    # h=3: E1 intersect E2 probability (1-a/(k+1))*(u/(k+2)-b/dd)
    if h==3 and a*b:cost-=Q(N,nc)*Q(k+1-a,k+1)*(Q(u,k+2)-Q(b,dd))
    X1[a,b,u,w]=L.var(c=cost,hi=nc)
 def t1(f):return [(i,f(a,b,u))for(a,b,u,w),i in X1.items()]
 def t1w(f):return [(i,f(a,b,u,w))for(a,b,u,w),i in X1.items()]
 L.add(t1(lambda a,b,u:1),nc)
 L.add(t1(lambda a,b,u:a),m*C(v,1),True);L.add(t1(lambda a,b,u:b),m*C(v,h-1),True)
 L.add(t1(lambda a,b,u:a*(a-1))+[(J[j],-C(h+j,k+1-2*k+j))for j in J],0,True)
 L.add(t1(lambda a,b,u:b*(b-1))+[(J[j],-C(h+j,k+h-1-2*k+j))for j in J],0,True)
 L.add(t1(lambda a,b,u:a*b)+[(E,-2*C(h,1))],0,True)
 L.add(t1(lambda a,b,u:a*(a-1)*b)+[(W[j],-C(n-3*k+j,k+1-2*k+j))for j in W],0,True)
 L.add(t1(lambda a,b,u:a*b*(b-1))+[(W[j],-C(n-3*k+j,k+h-1-2*k+j))for j in W],0,True)
 L.add(t1(lambda a,b,u:-a if a*b else 0)+[(i,shadow(a,v,h,1))for a,i in D.items()])
 L.add(t1(lambda a,b,u:-b if a*b else 0)+[(i,shadow(a,v,h,h-1))for a,i in D.items()])
 if extra:
  # Incidences of a fixed vertex into all good prefix cuts: its opposite
  # occupancy distribution has mass d*C(h,t), at least shadow(d) nonzeros,
  # and b<=min(d,C(v-t,k)).  Convex tail bounds apply degree by degree.
  def tails(t,rows,side):
   B=C(v-t,k);K=C(h,t);V=C(v,t)
   qs=sorted(set([1,2,3,4,5,6,8,10,12,15,20,25,30,40,50,60,80,100,120,150]+[B-1]))
   for q in qs:
    if q<1 or q>=B:continue
    upper=[];counts=[]
    for a,i in D.items():
     z=min(a,B);sh=shadow(a,v,h,t)
     U=Q(max(0,z-q),max(1,z-1))*(a*K-sh)
     upper.append((i,-U))
     counts.append((i,-min(V,a*K//(q+1),(a*K-sh)//q) if a>q else 0))
    L.add(rows(lambda a,b:side(a,b)[0]*max(0,side(a,b)[1]-q))+upper)
    L.add(rows(lambda a,b:side(a,b)[0]*int(side(a,b)[1]>q))+counts)
  tails(1,lambda f:t1(lambda a,b,u:f(a,b)),lambda a,b:(a,b))
  tails(h-1,lambda f:t1(lambda a,b,u:f(a,b)),lambda a,b:(b,a))
 if h==3:
  # Correct intersection formula: E1 and E2 both imply good k+1 prefix;
  # given S of size k+1, the baseline left avoidance 1-a/(k+1), the right
  # first suffix of size k+1 contains a member iff removed point in support u.
  # Symmetric incidence: sum_good a*u = 2 sum_good a on size k+2 layer = 2 sum_good b here.
  L.add(t1(lambda a,b,u:a*u-2*b if a*b else 0),0,True)
  L.add(t1(lambda a,b,u:u if a*b else 0)+t1(lambda a,b,u:-min(k+2,2*b)if a*b else 0))
  return L
 X2={};nc=C(n,R)
 for a in range(min(m,Jmax)+1):
  for b in range(a,min(m-a,Jmax)+1):
   if not(a or b)or(a*b and(max(a,b)>degmax or a*b>ehi)):continue
   us=sorted({min_support(a,R),min(R,2*a)})if a*b else [0]
   vs=sorted({min_support(b,R),min(R,2*b)})if a*b else [0]
   for u in us:
    for vv in vs:
     cost=Q(N,nc)*(1-Q(a*b,Jmax*Jmax)-Q(u,R)*(1-Q(b,Jmax))-Q(vv,R)*(1-Q(a,Jmax)))if a*b else 0
     X2[a,b,u,vv]=L.var(c=cost,hi=nc)
 def t2(f):return [(i,f(a,b,u,vv))for(a,b,u,vv),i in X2.items()]
 L.add(t2(lambda a,b,u,vv:1),nc)
 L.add(t2(lambda a,b,u,vv:Q(a+b,2)),m*C(v,2),True)
 L.add(t2(lambda a,b,u,vv:Q(a*(a-1)+b*(b-1),2))+[(J[j],-C(h+j,R-2*k+j))for j in J],0,True)
 L.add(t2(lambda a,b,u,vv:a*b)+[(E,-2*C(h,2))],0,True)
 L.add(t2(lambda a,b,u,vv:Q(a*b*(a+b-2),2))+[(W[j],-C(n-3*k+j,R-2*k+j))for j in W],0,True)
 L.add(t2(lambda a,b,u,vv:-Q(a+b,2)if a*b else 0)+[(i,shadow(a,v,h,2))for a,i in D.items()])
 L.add(t2(lambda a,b,u,vv:Q(b*u+a*vv,2)if a*b else 0)+t1(lambda a,b,u:-3*b if a*b else 0),0,True)
 L.add(t2(lambda a,b,u,vv:Q(u+vv,2)if a*b else 0)+t1(lambda a,b,u:-min(v-1,3*b)if a*b else 0))
 L.add(t2(lambda a,b,u,vv:-Q(u+vv,2)if a*b else 0)+t1(lambda a,b,u:shadow(b,v-1,3,1)if a*b else 0))
 if h==4:
  # The same adjacent-cut incidences counted from either level.
  L.add(t2(lambda a,b,u,vv:Q(u+vv,2)if a*b else 0)+t1(lambda a,b,u:-u if a*b else 0),0,True)
  # E1 cap E2 and E1 cap E3 computed from each of the two relevant layers.
  # At central layer orientation symmetry is averaged. At X1 layer support
  # and pair shadow of the complementary triples suffice.
  nc1=C(n,k+1);nc2=C(n,k+2)
  L.add(t2(lambda a,b,u,vv:Q(N,2*nc2)*((Q(u,R)-Q(a,Jmax))*(1-Q(b,Jmax))+(Q(vv,R)-Q(b,Jmax))*(1-Q(a,Jmax)))if a*b else 0)+t1(lambda a,b,u:-Q(N,nc1)*(1-Q(a,k+1))*(Q(u,k+3)-Q(b,dd))if a*b else 0),0,True)
  L.add(t2(lambda a,b,u,vv:Q(N,nc2)*(Q(u,R)-Q(a,Jmax))*(Q(vv,R)-Q(b,Jmax))if a*b else 0)+t1w(lambda a,b,u,w:-Q(N,nc1)*(1-Q(a,k+1))*(Q(w,C(k+3,2))-Q(b,dd))if a*b else 0),0,True)
  # E1 cap E2 <= E1, E1 cap E3 <= E1; also union >= E2.
  L.add(t2(lambda a,b,u,vv:Q(N,nc2)*((1-Q(a,Jmax))*(1-Q(b,Jmax))-(1-Q(a*b,Jmax*Jmax)-Q(u,R)*(1-Q(b,Jmax))-Q(vv,R)*(1-Q(a,Jmax))))if a*b else 0)+t1(lambda a,b,u:-Q(2*N,nc1)*Q(k+1-a,k+1)*Q(dd-b,dd)if a*b else 0))
 if extra:
  tails(2,lambda f:t2(lambda a,b,u,vv:Q(f(a,b)+f(b,a),2)),lambda a,b:(a,b))
 return L


def add_core(lp,n,k,m,lo,hi):
 # Nonleaf core of a connected graph m>=3: every leaf has a nonleaf neighbor.
 q=[(a,1)for a in range(2,m)]
 lp.add(q,hi);lp.add([(a,-v)for a,v in q],-lo)
 lp.add([(a,Q(a)-Q(lo+hi,2))for a in range(2,m)]+[(1,-1)],-Q(lo*hi,2))
 lp.add([(a,max(0,a-hi+1))for a in range(2,m)]+[(1,-1)])
 E=sparse(n,k,max(1,hi))[0]
 lp.add([(a,Q(a)-E)for a in range(2,m)]+[(1,-1)])
 # Every core vertex has total degree d; at most min(d,q-1) core neighbors.
 # Any subset of core with degree above t must satisfy triangle-free degree sum.
 for t in range(2,m-1):
  # q_t <= hi; valid but weak except when q_t small or t near hi.
  lp.add([(a,Q(a)-Q(hi,2))for a in range(t+1,m)]+[(a,-min(a,hi))for a in range(1,t+1)])
 # Cross-capacity to leaves; for each leaf degree 1, exact cross count D1.
 # High-core threshold set can have at most (hi-1) nonleaf neighbors.



def check_local(m):
 n,k=20,8;L=172;d=C(n-k,k);M=C(n-1,k);lam=Q(37,1000);emax=Q(108077,2000)
 assert 2<=m<=L
 assert sparse(n,k,L)[0]<=emax
 if m*(d-emax)>=M:
  print('PASS local',m,'impossible by sparse bound',flush=True);return
 lp=local(n,k,m,lam);assert lp is not None
 lp.add([(0,2)],emax*m)
 # The previously checked maximum-degree cap 152.
 for a in range(153,m):lp.add([(a,1)],0)
 branches={158:[(1,49),(50,158)],159:[(1,55),(56,159)]}.get(m,[(1,m)] if m>=3 else [(0,0)])
 assert branches[0][0]==(1 if m>=3 else 0) and branches[-1][1]==(m if m>=3 else 0)
 assert all(a[1]+1==b[0]for a,b in zip(branches,branches[1:]))
 for lo,hi in branches:
  nrow=len(lp.le)
  if m>=3:add_core(lp,n,k,m,lo,hi)
  dual,val,num,x=lp.generate()
  if x is None:
   dual,val,num=phase(lp);assert val is not None and val>0,(m,lo,hi,val,num)
   print('PASS local',m,lo,hi,'rational infeasibility',float(val),flush=True)
  else:
   assert val>0,(m,lo,hi,val,num)
   print('PASS local',m,lo,hi,'rational lower',float(val),flush=True)
  del lp.le[nrow:]

def check_global():
 # Replay all previous dependencies, including the cut and coefficient caps.
 base['check']()
 n,k,L=20,8,172;N=C(n,k);F=C(n-1,k-1)+1;M=N-F+1;d=C(n-k,k);Emax=Q(2*(N-2*F)*1000,37*F)
 assert Emax==Q(50384000,1864393)
 am,em=Q(310473,10000),Q(108077,2000)
 lp=correlated(n,k,L,5751,8000,am,em,gmax=Emax)
 du,val,num=phase(lp);assert val is not None and val>0,(val,num)
 print('PASS global interval 5751..8000 rational margin',val,flush=True)
 # Every star now has >=8001 outsiders, so affine caps strengthen.
 p=Q(F,N);q=Q(k*(n-k),n*(n-1));r=Q(k,n-k);v=p*(1-p);h=[Q(C(n-k-i,k-i),d)for i in range(k+1)]
 A=Q(309,1000);B=(Q(F*(n-k),n)-8001)/(N*q);assert B==Q(18527,26520)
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
 dual=[[[0,-239770033914640],[19,-32192677626569],[20,-11685140377279]],[[0,1623513365568768]]]
 Elow=(lp.lower(dual)+p*p-r*v)*d/p
 assert Elow>Emax
 print('PASS harmonic lower',Elow,'upper',Emax,'strict margin',Elow-Emax,flush=True)
 print('CONTRADICTION for bad family: sn(KG(20,8))=gon(KG(20,8))=75582',flush=True)

if __name__=='__main__':
 if len(sys.argv)>1 and sys.argv[1]=='--local':
  lo,hi=map(int,sys.argv[2:4]);assert 2<=lo<=hi<=172
  for m in range(lo,hi+1):check_local(m)
 elif len(sys.argv)>1 and sys.argv[1]=='--global':check_global()
 else:
  for m in range(2,173):check_local(m)
  check_global()
