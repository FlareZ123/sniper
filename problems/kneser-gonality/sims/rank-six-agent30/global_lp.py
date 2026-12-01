"""Exact rational LP primitives and global component/cut distributions."""
from math import comb
from fractions import Fraction as Q
from itertools import combinations
from functools import lru_cache
from collections import defaultdict, Counter
import numpy as np
from scipy.sparse import lil_matrix,csr_matrix
from scipy.optimize import linprog

n,k,h=15,6,3;N=comb(n,k);F=2003;M=N-F+1;nc=comb(n,k+1);p=Q(F,N);v=9

def C(n,k):return comb(n,k)if 0<=k<=n else 0
@lru_cache(None)
def Hrows(n,k):
 w=[C(k,j)*C(n-k,k-j)for j in range(k+1)]; rows=[]
 for i in range(k+1):
  p=[Q(C(j,i))for j in range(k+1)]
  for z in rows:
   t=sum(a*b*c for a,b,c in zip(p,z,w))/sum(a*a*b for a,b in zip(z,w));p=[a-t*b for a,b in zip(p,z)]
  rows.append([x/p[-1]for x in p])
 return rows
@lru_cache(None)
def shadow(t,v,r,s):
 assert 0<=t<=C(v,r) and 0<=s<=r
 z=0
 for j in range(r,0,-1):
  if not t:break
  while C(v,j)>t:v-=1
  t-=C(v,j);z+=C(v,j-r+s);v-=1
 assert not t
 return z
@lru_cache(None)
def hist(b,u):
 if not b:return ((),)
 ans=[]
 def rec(ds,left,hi):
  r=u-len(ds)
  if not r:
   if left:return
   if all(sum(ds[:i])<=i*(i-1)+sum(min(i,d)for d in ds[i:]) for i in range(1,u+1)):
    ans.append(tuple(ds.count(i)for i in range(1,u)))
   return
  for d in range(min(hi,left-r+1),max(1,(left+r-1)//r)-1,-1):rec(ds+[d],left-d,d)
 rec([],2*b,u-1)
 return tuple(ans)
class LP:
 def __init__(self):self.c=[];self.bounds=[];self.eq=[];self.le=[];self.names=[];self.rnames=[]
 def var(self,name,c=0,lo=0,hi=10000):
  i=len(self.c);self.c.append(Q(c));self.bounds.append((Q(lo),Q(hi)));self.names.append(name);return i
 def add(self,terms,rhs=0,eq=False,name=''):
  d=defaultdict(Q)
  for i,a in terms:
   if a:d[i]+=Q(a)
  (self.eq if eq else self.le).append(({i:a for i,a in d.items()if a},Q(rhs)))
  return len(self.eq if eq else self.le)-1
 def lower(self,dual,obj=None):
  z=self.c.copy() if obj is None else list(obj);b=Q(0)
  for rs,ds,eq in [(self.le,dual[0],False),(self.eq,dual[1],True)]:
   for i,y in ds:
    assert eq or y<=0
    r,rhs=rs[i];b+=y*rhs
    for j,v in r.items():z[j]-=y*v
  return b+sum(min(a*l,a*u) for a,(l,u) in zip(z,self.bounds))
 def solve(self,phase=False):
  def mat(rs,phase=False):
   data=[];idx=[];ptr=[0];rhs=[];sc=[]
   for r,b in rs:
    s=max(1.,abs(float(b)),max((abs(float(v)) for v in r.values()),default=0.)) if phase else 1.
    data.extend(float(v)/s for v in r.values());idx.extend(r);rhs.append(float(b)/s);sc.append(s)
    if phase:data.append(-1.);idx.append(len(self.c))
    ptr.append(len(data))
   return csr_matrix((data,idx,ptr),shape=(len(rs),len(self.c)+int(phase))),np.array(rhs),sc
  if phase:
   rows=self.le+self.eq+[({j:-a for j,a in r.items()},-b) for r,b in self.eq]
   A,b,sc=mat(rows,True);E=f=None;c=np.r_[np.zeros(len(self.c)),1.];bounds=[(float(l),float(u))for l,u in self.bounds]+[(0,None)]
  else:
   A,b,_=mat(self.le);E,f,_=mat(self.eq);c=np.array(self.c,float);bounds=[(float(l),float(u))for l,u in self.bounds]
  res=linprog(c,A_ub=A,b_ub=b,A_eq=E,b_eq=f,bounds=bounds,method='highs',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
  if not res.success:print(res.message);return res,None
  if phase:
   ys=[Q(round(float(y/s)*10**18),10**18) for y,s in zip(res.ineqlin.marginals,sc)];i=len(self.le);j=len(self.eq)
   dual=[[(k,v)for k,v in enumerate(ys[:i])if v<0],[(k,x-y)for k,(x,y) in enumerate(zip(ys[i:i+j],ys[i+j:]))if x!=y]]
   return res,self.lower(dual,[Q(0)]*len(self.c))
  dual=[[(i,Q(round(float(a)*10**18),10**18))for i,a in enumerate(z)if round(float(a)*10**18) and (eq or a<0)] for z,eq in [(res.ineqlin.marginals,False),(res.eqlin.marginals,True)]]
  return res,self.lower(dual)

def base(local_order=None):
 F=2003 if local_order is None else local_order;p=Q(F,N);mmax=43 if local_order is None else local_order
 L=LP()
 # all counts normalized by F, except C_m normalized number of components
 if local_order is None:
  E=L.var('E',hi=5);I=L.var('I',hi=1)
  L.add([(E,2),(I,5)],Q(20005,F))
  L.add([(E,Q(18,50)),(I,Q(31,50))],Q(N,F)-Q(69,50))
 else:
  m=local_order;E=L.var('E',lo=Q(max(m-1,(84*m-3003)//2+1),m),hi=Q(m,4));I=L.var('I',hi=0)
 J={j:L.var(('J',j),hi=min(F-1,C(k,j)*C(v,k-j)))for j in range(k)}
 K={j:L.var(('K',j),hi=42)for j in range(k)} if local_order is None else J
 L.add([(J[0],1),(E,-2)],0,True);L.add([(K[0],1),(E,-2)],0,True)
 L.add([(i,1)for i in J.values()],F-1,True)
 for j in range(k):L.add([(K[j],1),(J[j],-1)])
 for H in Hrows(n,k)[1:]:
  for A in [J,K]:L.add([(A[j],-H[j])for j in A],1)
 # exact harmonic mass / p
 rows=Hrows(n,k);dims=[C(n,i)-C(n,i-1)for i in range(k+1)]
 W={i:L.var(('harm',i),hi=1)for i in range(k+1)}
 for i in range(k+1):L.add([(W[i],Q(N,dims[i]))]+[(J[j],-rows[i][j])for j in J],1,True)
 L.add([(i,1)for i in W.values()],1,True)
 L.bounds[W[0]]=(p,p)
 # component order and edges counts
 if local_order is None:
  B={m:L.var(('m',m),hi=Q(1,m))for m in range(1,44)}
  G={m:L.var(('e_m',m),hi=Q(m,4))for m in range(2,44)}
 else:
  m=local_order;B={m:L.var(('m',m),lo=Q(1,m),hi=Q(1,m))};G={m:E}
 L.add([(i,m)for m,i in B.items()],1,True)
 if local_order is None:L.add([(B[1],1),(I,-1)],0,True)
 L.add([(i,1)for i in G.values()]+[(E,-1)],0,True)
 L.add([(i,m*(m-1))for m,i in B.items()]+[(i,-1)for i in K.values()],0,True)
 for m in G:
  elo=max(m-1,(84*m-3003)//2+1);ehi=m*m//4
  L.add([(B[m],elo),(G[m],-1)]);L.add([(G[m],1),(B[m],-ehi)])
 # degree support histogram D with d and z support of omitted triples
 D={}
 for d in range(min(36,mmax)):
  for z in (range(3,10)if d else [0]):
   if not (C(z,3)>=d and z<=3*d):continue
   D[d,z]=L.var(('d',d,z),hi=1)
 L.add([(i,1)for i in D.values()],1,True)
 L.add([(D[0,0],1),(I,-1)],0,True)
 L.add([(i,d)for (d,z),i in D.items()]+[(E,-2)],0,True)
 L.add([(i,d*d)for (d,z),i in D.items()]+[(G[m],-m)for m in G])
 for d in range(1,min(36,mmax)):L.add([(i,1)for (a,z),i in D.items()if a>=d]+[(i,-m)for m,i in B.items()if m>d])
 for d in range(1,min(36,mmax)):L.add([(i,a)for (a,z),i in D.items()if a>=d]+[(i,-a)for (a,z),i in D.items()if a<=mmax-d])
 # cross-component close pairs avoid shadow of neighbor complement family
 for l in range(1,4):
  j=k-l
  L.add([(J[j],1),(K[j],-1)]+[(i,-C(k,l)*(C(v,l)-(z if l==1 else shadow(d,z,3,l))))for(d,z),i in D.items()])
 # wedge types
 V={j:L.var(('wedge',j),hi=35*34)for j in range(3,6)}
 L.add([(i,1)for i in V.values()]+[(i,-d*(d-1))for(d,z),i in D.items()],0,True)
 for j in V:L.add([(V[j],1),(K[j],-min(35,C(h+j,k)))])
 for H in Hrows(v,h)[1:]:L.add([(V[j],-H[j-3])for j in V]+[(E,-2)])
 for j in V:
  q=j-3
  L.add([(V[j],1)]+[(i,-d*min(d-1,C(3,q)*C(z-3,3-q)))for (d,z),i in D.items()if d])
  L.add([(V[j],-1)]+[(i,d*max(0,d-C(z,3)+C(3,q)*C(z-3,3-q)))for(d,z),i in D.items()if d])
 # four-cycle moments
 Z={}
 for i in V:
  for j in V:
   if i+j<9:continue
   Z[i,j]=L.var(('z',i,j),hi=35*34*C(k,j)*C(h+i-k,k-j))
 for(i,j),z in Z.items():
  if i<j:L.add([(z,1),(Z[j,i],-1)],0,True)
  L.add([(z,1),(V[i],-C(k,j)*C(h+i-k,k-j))])
 for i,wi in V.items():
  zz=[(z,1)for(ii,j),z in Z.items()if ii==i];cap=C(h+i,k)
  L.add(zz+[(wi,-max(0,cap-1))])
  for q in range(1,cap):L.add([(z,-c)for z,c in zz]+[(wi,2*q),(K[i],-q*(q+1))])
  rr=h+i-k
  if rr>0:
   for H in Hrows(h+i,rr)[1:]:L.add([(z,-H[j-(9-i)])for(ii,j),z in Z.items()if ii==i]+[(wi,-1)])
 # full global cut histogram, graphical profile for every right family incl nongood
 X={}
 for a in range(8):
  for b in range(29):
   if a*b and a*b>mmax*mmax//4:continue
   for u in (range(2,9)if b else [0]):
    if b and not C(u,2)>=b:continue
    for hh in hist(b,u):
     X[a,b,u,hh]=L.var(('x',a,b,u,hh),hi=Q(nc,F))
 def t(fun):return [(i,fun(a,b,u,hh))for(a,b,u,hh),i in X.items()]
 def tg(fun):return t(lambda a,b,u,hh:fun(a,b,u,hh)if a*b else 0)
 L.add(t(lambda a,b,u,hh:1),Q(nc,F),True)
 L.add(t(lambda a,b,u,hh:a),9,True);L.add(t(lambda a,b,u,hh:b),36,True)
 L.add(t(lambda a,b,u,hh:a*(a-1))+[(J[5],-1)],0,True)
 L.add(t(lambda a,b,u,hh:b*(b-1))+[(J[5],-8),(J[4],-1)],0,True)
 L.add(t(lambda a,b,u,hh:a*b)+[(E,-6)],0,True)
 L.add(t(lambda a,b,u,hh:a*(a-1)*b)+[(V[5],-1)],0,True)
 L.add(t(lambda a,b,u,hh:a*b*(b-1))+[(V[5],-2),(V[4],-1)],0,True)
 L.add(t(lambda a,b,u,hh:a*(a-1)*b*(b-1))+[(z,-C(h-2*k+i+j,k+1-(2*k-i)))for(i,j),z in Z.items()],0,True)
 # support and degree distribution transport across all adjacent 7,8 cuts, include zeros
 def hct(hh,u,d):return 8-u if d==0 else hh[d-1]if d<=len(hh)else 0
 for a in range(8):
  for d in range(a+1,8):
   L.add(t(lambda aa,b,u,hh:(hct(hh,u,d)if aa==a else -hct(hh,u,a)if aa==d else 0)),0,True)
 def p2(hh):return sum(d*(d-1)*ct for d,ct in enumerate(hh,1))
 L.add(t(lambda a,b,u,hh:p2(hh))+[(J[5],-8)],0,True)
 L.add(t(lambda a,b,u,hh:a*p2(hh))+[(V[5],-2)],0,True)
 L.add(t(lambda a,b,u,hh:a*(a-1)*p2(hh))+[(Z[5,5],-1)],0,True)
 # local same-component pairs on good cuts
 L.add(tg(lambda a,b,u,hh:a*(a-1))+[(K[5],-1)])
 L.add(tg(lambda a,b,u,hh:b*(b-1))+[(K[5],-8),(K[4],-1)])
 L.add(tg(lambda a,b,u,hh:p2(hh))+[(K[5],-8)])
 # shadows from omitted neighbor triples: positive occupancies exactly
 L.add(tg(lambda a,b,u,hh:a)+[(i,-z)for(d,z),i in D.items()],0,True)
 L.add(tg(lambda a,b,u,hh:-b)+[(i,shadow(d,z,3,2))for(d,z),i in D.items()if d])
 for lev in (1,2):
  def get(a,b):return (a,b)if lev==1 else (b,a)
  for q in range(1,28 if lev==1 else 7):
   terms=[];cnt=[];mass=[]
   for (d,z),i in D.items():
    if not d:continue
    Bmax=min(d,C(z-lev,3-lev));s= z if lev==1 else shadow(d,z,3,lev);total=3*d
    mx=max(0,Q(Bmax-q,max(1,Bmax-1))*(total-s));ct=min(C(z,lev),total//(q+1),(total-s)//q)if Bmax>q else 0
    terms.append((i,-mx));cnt.append((i,-ct))
   L.add(tg(lambda a,b,u,hh:get(a,b)[0]*max(0,get(a,b)[1]-q))+terms)
   L.add(tg(lambda a,b,u,hh:get(a,b)[0]*int(get(a,b)[1]>q))+cnt)
 # NP = 2(1-I) + cutterm - sum z/9; isolate events add 2I.
 NP=L.var('NP+2I',hi=Q(N,F))
 L.add([(NP,1)]+[(i,Q(z,9))for(d,z),i in D.items()]+tg(lambda a,b,u,hh:-Q(7-a,9)-Q(7*(8-u),72)),2,True)
 L.add([(NP,1),(E,Q(2,84))]+tg(lambda a,b,u,hh:-Q(N,nc)*(1-Q(a,7))*(2-Q(b,28)-Q(u,8))),2,True)
 if local_order is None:
  L.add([(NP,-1),(I,Q(1,2)),(E,Q(1,5))],-Q(3,2))
  L.add([(NP,-1),(I,Q(31,50)),(E,Q(9,50))],-Q(69,50))
  L.add([(NP,1),(J[1],Q(1,252)),(K[1],-Q(1,252))]+tg(lambda a,b,u,hh:-2*(Q(a*(7-a),54)+Q(b*(8-u),216)))+[(i,-Q(d*(9-z),252))for(d,z),i in D.items()],Q(N,F))
 return L,locals()
