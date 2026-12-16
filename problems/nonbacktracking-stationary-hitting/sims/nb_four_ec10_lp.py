import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
from fractions import Fraction as F
from math import ceil
from itertools import combinations_with_replacement
from functools import lru_cache
rho=F(16651,73260);lam=F(19147,73260);c=F(4,3)
K={4:F(503,1000),5:F(141,250),6:F(61,100),7:F(129,200),8:F(337,500),9:F(697,1000),10:F(359,500)}
@lru_cache(None)
def pack(r,p):
 t=F(1,2*(r-2));b=(r-2-2*t)/(2*r-2)**2;m=max(1,ceil(F(p-2,r-2)))
 s=(1+t*m)/p-t+b*(m-2)
 z=min(1-(t-b*(m-2))*F(2+r*m,4) for m in range(1,100) if t-b*(m-2)>0)
 assert s>=0 and z>=0
 return (F(1,p)-min(z/p,s))/t,(t+2*b)/t

def make(q,kmin=4,H=10,verbose=False,shore=None):
 full=q<=18
 ps=list(range(4,q));n=len(ps);rs=list(range(kmin,H));R=len(rs)
 # n_p, tree degree L_p, N_r, singleton S_rp, lowcut incidences Z_rp, G
 T=q//2;off=2*n+R+2*R*n;pairOff=off+R*T*(1+n);pairs=list(combinations_with_replacement(ps,2)) if full else [];P=len(pairs);shoreOff=pairOff+(2+R)*P;nv=shoreOff+n+1 if full else off+1;g=nv-1
 I=lambda p:p-4;L=lambda p:n+I(p);N=lambda r:2*n+rs.index(r);S=lambda r,p:2*n+R+rs.index(r)*n+I(p);Z=lambda r,p:2*n+R+R*n+rs.index(r)*n+I(p)
 Knt=lambda r,t:off+(rs.index(r)*T+t-1)*(1+n);Cside=lambda r,t,p:Knt(r,t)+1+I(p)
 Midx=lambda e:pairOff+e;Widx=lambda e:pairOff+P+e;ZZ=lambda r,e:pairOff+(2+rs.index(r))*P+e
 eq=[];be=[];ub=[];bu=[]
 def E(row,rhs=0):eq.append(row);be.append(F(rhs))
 def U(row,rhs=0):ub.append(row);bu.append(F(rhs))
 E({I(p):1 for p in ps},q);E({L(p):1 for p in ps},2*(q-1))
 for p in ps:U({I(p):1,L(p):-1});U({L(p):1,I(p):-p})
 for r in rs:
  E({N(r):-2,**{Z(r,p):1 for p in ps}})
  U({N(r):2,**{S(r,p):-1 for p in ps}},q-2)
  U({N(r):-r,**{N(k):1 for k in rs if k<r},**{S(r,p):p-1 for p in ps}})
  U({N(r):-2*(r-2),**{N(k):2 for k in rs if k<r},**{S(r,p):p-2 for p in ps}})
  U({N(r):-1,**{S(r,p):max(0,ceil(F(p-2,r-2))-1) for p in ps}})
  # weighted harmonic row with degree-specific reserve
  row={N(r):1,**{Z(r,p):-F(1,p) for p in ps},**{I(p):-pack(r,p)[0] for p in ps}}
  U(row,-pack(r,4)[1])
  for p in ps:
   m=max(1,ceil(F(p-2,r-2)))
   U({S(r,p):1,I(p):-1});U({S(r,p):m,Z(r,p):-1});U({Z(r,p):1,L(p):-1})
   U({Z(r,p):1,L(p):-1,I(p):1,S(r,p):-1})
   U({S(r,p):p-2,Z(r,p):-(r-2),**{Z(k,p):1 for k in rs if k<r}})
   if r>kmin:
    U({Z(r-1,p):1,Z(r,p):-1});U({S(r-1,p):1,S(r,p):-1})
  if full:
   # Same-size smaller sides of distinct tree edges are disjoint.
   E({N(r):-1,**{Knt(r,t):1 for t in range(1,T+1)}})
   for t in range(1,T+1):
    E({Knt(r,t):-t,**{Cside(r,t,p):1 for p in ps}})
    U({Knt(r,t):1},1 if 2*t==q else q//t)
    U({Knt(r,t):-r,**{Cside(r,t,p):max(0,p-t+1) for p in ps}})
    for p in ps:
     U({Cside(r,t,p):1,I(p):-1})
     if p>t+r-1:U({Cside(r,t,p):1})
    U({Knt(r,s):1 for s in range(t,T+1)},q-2*t+1)
    if r>kmin:U({Knt(r-1,t):1,Knt(r,t):-1})
   # The selected edge has one endpoint in its smaller side, degree <=t+r-1.
   U({N(r):1,**{Z(r,p):-F(1,p) for p in ps},**{Knt(r,t):-(1-F(1,q-1)-F(1,min(q-1,t+r-1))) for t in range(1,T+1)}})
  if r>kmin:U({N(r-1):1,N(r):-1})
 bounds=[(0,None)]*(nv-1)+[(None,None)]
 co=[]
 if full:
  # Branch on whether a nonsingleton minimum cut exists, or exhibit one such shore.
  if shore==0:
   for t in range(2,T+1):U({Knt(kmin,t):1})
  elif shore is not None:
   t=shore;V=lambda p:shoreOff+I(p)
   E({V(p):1 for p in ps},t)
   U({V(p):max(0,p-t+1) for p in ps},kmin)
   U({V(p):-max(0,p-(q-t)+1) for p in ps}|{I(p):max(0,p-(q-t)+1) for p in ps},kmin)
   for p in ps:U({V(p):1,I(p):-1})
  # Degree-pair incidence, leverage and cut-label constraints.
  for p in ps:
   row={I(p):-p};rowW={L(p):-1};rowsZ=[{Z(r,p):-1} for r in rs]
   for e,(a,b) in enumerate(pairs):
    mult=int(a==p)+int(b==p)
    if mult:
     row[Midx(e)]=mult;rowW[Widx(e)]=mult
     for ir,r in enumerate(rs):rowsZ[ir][ZZ(r,e)]=mult
   E(row);E(rowW)
   for row in rowsZ:E(row)
  bounds=[(0,None)]*(nv-1)+[(None,None)]
  co=[]
  for e,(p,p2) in enumerate(pairs):
   R0=1-F(1,p)-F(1,p2);C0=F(1,2)-R0/3
   def share(p):
    a=F(1,p);rat=(1-a)/(1-a-F(1,4));return 1/(1+(p-1)*rat)
   x,y=share(p),share(p2);l=(x+y-2*x*y)/(1-x*y)
   cn=max(0,p+p2-q);u=min((1+R0)/(1+(cn+1)*R0),F(q-1)/(q-1+(kmin-1)*R0))
   co.append((C0,R0,l,u));U({Midx(e):l,Widx(e):-1});U({Midx(e):-u,Widx(e):1})
   for r in rs:
    if p+p2>q+r-1:bounds[ZZ(r,e)]=(0,0)
    if r==H-1:U({ZZ(r,e):1,Widx(e):-1})
    else:U({ZZ(r,e):1,ZZ(r+1,e):-1})
  for p in ps:
   for direction in (0,1):
    sel=[v for v in ps if (v<=p if direction==0 else v>=p)]
    row={I(v):-1 for v in sel}
    for e,(a,b) in enumerate(pairs):
     if a in sel and b in sel:row[Widx(e)]=1
    U(row)
 for h in range(kmin,H+1):
  beta=c/h;Umax=F(16,19) if q==9 else F(1);Kuse={4:F(463,1000),5:F(261,500),6:F(567,1000),7:F(601,1000),8:F(63,100),9:F(653,1000),10:F(673,1000)}[h] if q==9 else K[h];M=(Umax+F(1,2))/3+beta/2;D=1+beta-Kuse*F(25,24)
  row={g:1,**{I(p):D/p for p in ps}}
  for r in rs:
   if r<h:
    v=c/F(r*(r+1));row[N(r)]=-v
    for p in ps:row[Z(r,p)]=v/p
  U(row,(beta-rho)*q-M+1+lam+F(1,20)+c/F(4*kmin*kmin))
  if full:
   # Independent exact degree-pair chord upper bound for same J0.
   row={g:1,**{I(p):F(1,p) for p in ps}}
   for e,(C0,R0,l,u) in enumerate(co):
    row[Midx(e)]=C0*l*u;row[Widx(e)]=-(C0*(l+u)+beta*R0)
    for r in rs:
     if r<h:row[ZZ(r,e)]=-c*R0/F(r*(r+1))
   U(row,-rho*q+1+lam+F(1,20)+c/F(4*kmin*kmin))

 def mat(rows):
  a=[];b=[];v=[]
  for i,row in enumerate(rows):
   for j,x in row.items():a.append(i);b.append(j);v.append(float(x))
  return coo_matrix((v,(a,b)),shape=(len(rows),nv)).tocsr()
 obj=[0]*(nv-1)+[-1]
 s=linprog(obj,A_eq=mat(eq),b_eq=np.array(be,dtype=float),A_ub=mat(ub),b_ub=np.array(bu,dtype=float),bounds=bounds,method='highs')
 if not s.success:raise RuntimeError((q,shore,s.message))
 # HiGHS merely proposes a dual. Verify the upper bound entirely in rationals.
 scale=10**10
 y=[F(round(-v*scale),scale) for v in s.eqlin.marginals]
 z=[max(F(0),F(round(-v*scale),scale)) for v in s.ineqlin.marginals]
 gs=[i for i,row in enumerate(ub) if g in row]
 assert all(ub[i][g]==1 for i in gs) and all(g not in row for row in eq)
 den=sum(z[i] for i in gs);assert den>0
 for i in gs:z[i]/=den
 residual=[F(0)]*nv;residual[g]=F(1)
 upper=sum(a*b for a,b in zip(y,be))+sum(a*b for a,b in zip(z,bu))
 for mult,row in list(zip(y,eq))+list(zip(z,ub)):
  if mult:
   for i,a in row.items():residual[i]-=mult*a
 assert residual[g]==0
 # All non-G variables are nonnegative and <=q(q-1) (counts, expected counts,
 # edge totals or incidences); bound 0 when an edge-label pair is impossible.
 upper+=sum(max(F(0),v)*q*(q-1) for i,v in enumerate(residual[:-1]) if bounds[i]!=(0,0))
 assert upper<0,(q,shore,upper,float(upper))
 return upper

if __name__=='__main__':
 import sys
 lo=int(sys.argv[1]) if len(sys.argv)>1 else 9;hi=int(sys.argv[2]) if len(sys.argv)>2 else 55
 worst=None;cases=0
 for q in range(lo,hi):
  for shore in ([0]+list(range(4,q//2+1)) if q<=16 else [None]):
   upper=make(q,shore=shore);cases+=1
   # Round the proven bound UP to a convenient displayed rational.
   out=F(ceil(upper*10**6),10**6);assert out<0
   if worst is None or out>worst:worst=out
   print(q,shore,'upper',out,'PASS',flush=True)
 print('cases',cases,'worst rounded upper',worst,'PASS')
