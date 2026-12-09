#!/usr/bin/env python3
"""Exact rank-eight cross-incidence and reciprocal-interval certificate. SciPy only proposes rational duals; every acceptance uses Fraction."""
from fractions import Fraction as Q
from math import comb,ceil
from functools import lru_cache
from math import floor,isqrt
SCALE=10**16

def C(n,k):return comb(n,k)if 0<=k<=n else 0
@lru_cache(None)
def Hrows(n,k):
 w=[C(k,j)*C(n-k,k-j)for j in range(k+1)]; rows=[]
 for i in range(k+1):
  p=[Q(C(j,i))for j in range(k+1)]
  for v in rows:
   t=sum(a*b*c for a,b,c in zip(p,v,w))/sum(a*a*b for a,b in zip(v,w))
   p=[a-t*b for a,b in zip(p,v)]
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
class LP:
 def __init__(self):self.c=[];self.bounds=[];self.eq=[];self.le=[]
 def var(self,c=0,lo=0,hi=None):
  assert hi is not None and lo<=hi
  i=len(self.c);self.c.append(Q(c));self.bounds.append((Q(lo),Q(hi)));return i
 def add(self,terms,rhs=0,eq=False):
  d={}
  for i,a in terms:
   if a:d[i]=d.get(i,0)+Q(a)
  (self.eq if eq else self.le).append(({i:a for i,a in d.items()if a},Q(rhs)))
 def lower(self,dual):
  z=self.c.copy();b=Q(0)
  assert len(dual)==2
  for rs,ds,eq in [(self.le,dual[0],False),(self.eq,dual[1],True)]:
   prev=-1
   for i,a in ds:
    assert prev<i<len(rs) and isinstance(a,int) and (eq or a<=0);prev=i
    y=Q(a,SCALE);r,rhs=rs[i];b+=y*rhs
    for j,v in r.items():z[j]-=y*v
  return b+sum(min(a*l,a*u) for a,(l,u)in zip(z,self.bounds))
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
  dual=[[[i,int(round(float(a)*SCALE))]for i,a in enumerate(z)if round(float(a)*SCALE)]for z in [res.ineqlin.marginals,res.eqlin.marginals]]
  return dual,self.lower(dual),res.fun,res.x

@lru_cache(None)
def polys(v,a,b):
 w=[C(a,j)*C(v-a,b-j)for j in range(min(a,b)+1)];pp=[];norms=[]
 for i in range(len(w)):
  x=[Q(C(j,i))for j in range(len(w))]
  for p,norm in zip(pp,norms):
   c=sum(wj*p1*x1 for wj,p1,x1 in zip(w,p,x))/norm
   x=[x1-c*p1 for x1,p1 in zip(x,p)]
  norm=sum(wj*x1*x1 for wj,x1 in zip(w,x));assert norm>0;pp.append(x);norms.append(norm)
 return w,pp
@lru_cache(None)
def block_rows(v,a):
 b=a-1;wa,pa=polys(v,a,a);wb,pb=polys(v,b,b);wc,pc=polys(v,a,b);wc2=[C(b,j)*C(v-b,a-j)for j in range(b+1)]
 na,nb=a+1,b+1;za=[Q(0)]*na;zb=[Q(0)]*nb
 rows=[]
 for i in range(1,b+1):
  ha=[-x/pa[i][-1]for x in pa[i]];hb=[-x/pa[i][-1]for x in pb[i]];hc=[-x/pa[i][-1]for x in pc[i]]
  s=Q(isqrt(floor(pa[i][-1]/pb[i][-1]*10**36)),10**18);assert s>0
  rows += [ha+zb+zb,za+[x*s*s for x in hb]+zb]
  for j in range(-48,49):
   if j:
    th=Q(j,12)*s;rows.append(ha+[th*th*x for x in hb]+[2*th*x for x in hc])
 rows.append([-x/pa[a][-1]for x in pa[a]]+zb+zb)
 return wa,wb,wc,wc2,rows
@lru_cache(None)
def sparse(n,k,L):
 w,H=polys(n,k,k);lp=LP();x=[lp.var(c=-1 if j==0 else 0,lo=1 if j==k else 0,hi=1 if j==k else min(L,wj))for j,wj in enumerate(w)]
 for row in H[1:]:lp.add([(j,-v/row[-1])for j,v in enumerate(row)])
 lp.add([(j,1)for j in x],L)
 du,val,_,_=lp.generate();return -val,du

def joint(n,k,L,lo,hi,amax,emax,gmax=None):
 a=k;b=k-1;na=a+1;nb=b+1;sz=na+2*nb;alpha=C(n-1,k-1);N=C(n,k);M=N-alpha;d=C(n-k,k)
 zlo=Q(alpha+1,hi)-1;zhi=Q(alpha+1,lo)-1;qlo=1-Q(1,lo);qhi=1-Q(1,hi)
 assert 1<=lo<=hi<=alpha+1
 wa,wb,wc,wc2,rows=block_rows(n-1,k)
 bounds=[(0,min(hi,w))for w in wa]+[(0,min(qhi*w,qhi*(hi-1)))for w in wb]+[(0,min(w,qhi*w2,hi-1))for w,w2 in zip(wc,wc2)]
 bounds += [(0,min(L,w))for w in wa]+[(0,zhi*min(L,w))for w in wb]+[(0,min(w,zhi*w2,L,zhi*L))for w,w2 in zip(wc,wc2)]
 bounds[a]=(1,1);bounds[na+b]=(qlo,qhi);bounds[sz+a]=(1,1);bounds[sz+na+b]=(zlo,zhi)
 bounds[0]=(0,min(bounds[0][1],amax));bounds[sz]=(0,min(bounds[sz][1],amax))
 lp=LP();[lp.var(lo=l,hi=u)for l,u in bounds];zz=[0]*sz
 for r in rows:lp.add(list(enumerate(r+zz)))
 for r in rows:lp.add(list(enumerate(zz+r)))
 A=[1]*na+[0]*(2*nb);B=[0]*na+[1]*nb+[0]*nb;CC=[0]*(na+nb)+[1]*nb
 lp.add(list(enumerate(A+zz)),hi);lp.add(list(enumerate([-v for v in A]+zz)),-lo)
 lp.add(list(enumerate([x-y for x,y in zip(A,B)]+zz)),2-Q(1,hi));lp.add(list(enumerate([y-x for x,y in zip(A,B)]+zz)),-2+Q(1,lo))
 lp.add(list(enumerate([y-x for x,y in zip(A,CC)]+zz)),-1,True)
 for j in range(na):lp.add([(sz+j,1),(j,-1)],0,j==0)
 for j in range(nb):lp.add([(sz+na+j,1),(na+j,-1)],(Q(alpha+2,lo)-2)*wb[j])
 for j in range(nb):lp.add([(sz+na+nb+j,1),(na+nb+j,1)],wc[j],j==0)
 lp.add(list(enumerate(zz+[x+y for x,y in zip(A,CC)])),L)
 lp.add([(sz+na+j,1)for j in range(nb)]+[(sz+na+nb+j,1)for j in range(nb)]+[(sz+na+b,-L)])
 lp.add([(sz,1),(sz+na+nb,2),(sz+na+b,-emax)],emax)
 if gmax is not None:lp.add([(sz,1),(sz+na+nb,2),(sz+na+b,-gmax)],gmax)

 return lp

@lru_cache(None)
def moments(v,a,b,r):
 # l distinct a-sets have union at least u; common disjoint b-sets <= cap.
 ans=[]
 for u in range(a,v+1):
  l=1 if u==a else C(u-1,a)+1
  if l>r:break
  cap=C(v-u,b)
  ans.append((l,cap))
 return ans
@lru_cache(None)
def crosscap(v,a,b,r,s):
 if not r or not s:return 0
 lo=0;hi=min(r*s,r*C(v-a,b),s*C(v-b,a))
 rs=[(r,s,moments(v,a,b,r)),(s,r,moments(v,b,a,s))]
 while lo<hi:
  z=(lo+hi+1)//2;ok=True
  for R,S,ms in rs:
   q,rem=divmod(z,S)
   for l,cap in ms:
    if cap>=S or l>q+1:continue
    if S*C(q,l)+rem*C(q,l-1)>C(R,l)*cap:
     ok=False;break
   if not ok:break
  if ok:lo=z
  else:hi=z-1
 return lo

def profiles(n,k,L):
 d=C(n-k,k);M=C(n-1,k);v=n-1
 out=[]
 for r in range(L+1):
  for s in range(L-r+1):
   m=r+s
   if not m or(r==0 and s>1):continue
   emin=max(m-1,(m*d-M)//2+1)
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
 for A,B in lines:assert all(z<=A*r+B*s for r,s,h,z in ps)
 return lines


def add_moments(lp,n,k,lo,hi):
 # Index global (T,D,TD), local (T,S,TS). All ordered pair counts / |T|.
 v=n-1;na=k+1;nb=k;sz=na+2*nb
 for off in (0,sz):
  A=off;B=off+na;X=off+na+nb;nb_idx=B+k-1
  # Number of common neighbors on opposite side for pairs of k- or (k-1)-sets.
  for w in range(1,C(v-k,k-1)+1):
   lp.add([(X,2*w),(nb_idx,-w*(w+1))]+[(A+j,-C(v-2*k+j,k-1))for j in range(k)])
  for w in range(1,C(v-k+1,k)+1):
   lp.add([(X,2*w)]+[(B+j,-C(v-2*(k-1)+j,k))for j in range(k-1)],w*(w+1))
  if off:
   for w in range(1,C(v-k,k)+1):
    lp.add([(A,2*w)]+[(A+j,-C(v-2*k+j,k))for j in range(k)],w*(w+1))
   for w in range(1,C(v-k,k)+C(v-k,k-1)+1):
    # total degree of T vertices; sum over pairs of neighbors within each component.
    lp.add([(A,2*w),(X,2*w)]+[(A+j,-C(v-2*k+j,k))for j in range(k)]+[(B+j,-C(v-2*(k-1)+j,k))for j in range(k-1)]+[(X+j,-2*C(v-2*k+1+j,k))for j in range(k)],w*(w+1))
 return lp


@lru_cache(None)
def lines_for(n,k,L):return hull(n,k,L)

def correlated(n,k,L,lo,hi,am,em,addhull=True,moments=True,gmax=None):
 # Strong interval LP. Keep outsider count t and reciprocal q as common variables.
 lp=joint(n,k,L,lo,hi,am,em,gmax);na=k+1;nb=k;sz=na+2*nb
 F=C(n-1,k-1)+1;wa,wb,wc,wc2,_=block_rows(n-1,k)
 t=lp.var(lo=lo,hi=hi);q=lp.var(lo=Q(1,hi),hi=Q(1,lo));Z=sz+na+k-1;D=na+k-1
 lp.add([(Z,1),(q,-F)],-1,True);lp.add([(D,1),(q,1)],1,True)
 lp.add([(i,1)for i in range(na)]+[(t,-1)],0,True)
 lp.add([(i,1)for i in range(na,na+nb)]+[(t,-1),(q,-1)],-2,True)
 lp.add([(i,1)for i in range(na+nb,sz)]+[(t,-1)],-1,True)
 lp.add([(q,lo*hi),(t,1)],lo+hi)
 # q >= 2/u - t/u^2 (exact tangents to 1/t).
 for u in sorted(set([lo,hi]+[lo+(hi-lo)*i//16 for i in range(1,16)])):
  lp.add([(q,-u*u),(t,-1)],-2*u)
 for i in range(na):lp.add([(i,1),(t,-1)])
 for i,w in enumerate(wb):
  lp.add([(na+i,1),(q,w)],w);lp.add([(na+i,1),(t,-1),(q,-1)],-2)
  lp.add([(sz+na+i,1),(Z,-min(L,w))]);lp.add([(sz+na+i,1),(na+i,-1),(q,-(F+1)*w)],-2*w)
 for i,w in enumerate(wc2):
  lp.add([(na+nb+i,1),(q,w)],w);lp.add([(na+nb+i,1),(t,-1)],-1)
  lp.add([(sz+na+nb+i,1),(Z,-min(L,w))])
 if addhull:
  for A,B in lines_for(n,k,L):lp.add([(sz+na+nb,1),(Z,-B)],A)
 if moments:add_moments(lp,n,k,lo,hi)
 return lp


def phase(lp,exact=True):
 import numpy as np
 from scipy.optimize import linprog
 from scipy.sparse import lil_matrix
 rows=lp.le+lp.eq+[(dict((j,-a)for j,a in r.items()),-b)for r,b in lp.eq]
 n=len(lp.c);N=len(rows)
 scale=np.array([max(abs(float(l)),abs(float(u)),1.)for l,u in lp.bounds]);a=lil_matrix((N,n+1),dtype=float);rhs=np.zeros(N);rs=[]
 for i,(r,b)in enumerate(rows):
  s=max([1.]+[abs(float(v))*scale[j]for j,v in r.items()]);rs.append(s)
  for j,v in r.items():a[i,j]=float(v)*scale[j]/s
  rhs[i]=float(b)/s;a[i,n]=-1
 res=linprog(np.r_[np.zeros(n),1.],A_ub=a.tocsr(),b_ub=rhs,bounds=[(float(l)/s,float(u)/s)for(l,u),s in zip(lp.bounds,scale)]+[(0,None)],method='highs')
 assert res.success,res.message
 if res.fun<=1e-10:return None,None,res.fun
 d=[round(float(z/s)*SCALE)for z,s in zip(res.ineqlin.marginals,rs)];i=len(lp.le);j=len(lp.eq)
 dual=[[[k,v]for k,v in enumerate(d[:i])if v],[[k,v]for k,(x,y)in enumerate(zip(d[i:i+j],d[i+j:]))if(v:=x-y)]]
 z=lp.c;lp.c=[Q(0)]*n;val=lp.lower(dual);lp.c=z
 return dual,val,res.fun


def check():
 n,k,L=20,8,172;N=C(n,k);F=C(n-1,k-1)+1;M=N-F+1;d=C(n-k,k);b=C(n-k-1,k-1)
 # Spectral and exact PSD cutoffs (all shores of size < M with boundary < M).
 cut=ceil(Q(M,d)/(1-Q(C(n-k-2,k-2),d))/Q(k,n))
 assert cut==663
 for E,nextcut in [(Q(200013,2000),192),(Q(279327,5000),173)]:
  actual,_=sparse(n,k,cut-1);assert actual<=E<d
  cut=ceil(Q(M,1)/(d-E));assert cut==nextcut
 assert cut-1==L and d>2*(L-1)
 # Max degree of a nonadmissible component: triangle-free degree cap.
 maxdeg=max(a for m in range(2,L+1) for a in range(1,m) if max(m-1,(m*d-M)//2+1)<=min(m*a//2,m*m//4,(a*(m-a) if a>=m-a-2 else m*m//4)))
 assert maxdeg==152
 # Near-star lower bound via common-neighbor pairs (Agent26's earlier dual).
 H=Hrows(n-1,k);c=[C(n-2*k-1+j,k-1)for j in range(k)]
 weights=list(map(Q,['0','0','0','0','36652/23','48840/23','813780/299','3850']));z=Q(2736,299)
 assert all(c[j]<=z-sum(y*row[j]for y,row in zip(weights,H[1:]))for j in range(k))
 ell=b-maxdeg;t0=2321
 assert Q(ell*ell*t0,t0-1)-ell>z*(t0-1)+sum(weights)
 # Global/local pair-distribution bounds and five reciprocal intervals.
 am=Q(310473,10000);em=Q(108077,2000)
 assert sparse(n-1,k,L)[0]<=am and sparse(n,k,L)[0]<=em
 A=Q(309,1000);p=Q(F,N);r=Q(k,n-k-1);dd=C(n-1-k,k)
 assert ((r+am/dd)/(1+r)-p)*Q(n-1,k)<=A
 intervals=[(2322,4036),(4037,4251),(4252,4465),(4466,4893),(4894,5750)]
 last=t0;margins=[]
 for lo,hi in intervals:
  assert lo==last+1
  lp=correlated(n,k,L,lo,hi,am,em)
  du,val,num=phase(lp);assert val is not None and val>0,(lo,hi,val,num)
  margins.append(val);last=hi
  print('interval',lo,hi,'rational margin',val,flush=True)
 assert last==5750
 q=Q(k*(n-k),n*(n-1));B=(Q(F*(n-k),n)-5751)/(N*q);assert B==Q(10201,13260)
 # Cover lower bound: exact Kruskal-Katona shadow + harmonic independent-set bound.
 b3=C(n-k-3,k-3);kk=[shadow(g,n-1,n-1-k,k-1)-g for g in range(F)]
 S=[kk]
 while len(S[-1])>1:
  a=S[-1];l=1<<(len(S)-1)
  if len(a)<=l:break
  S.append([min(a[i],a[i+l])for i in range(len(a)-l)])
 def rmq(lo,hi):
  h=(hi-lo+1).bit_length()-1
  return min(S[h][lo],S[h][hi-(1<<h)+1])
 for tau in range(1,5037):
  j=F-tau;p=Q(j,N);u=max(0,((d+b3)*p*p-b3*p)/(b-b3));ma=ceil(Q(k*j,n)+N*N*q*u/(k*j));low=max(0,5751-tau);high=j-ma
  assert low>high or rmq(low,high)>tau-1,(tau,low,high)
 print('PASS: component <=172, degree <=152, outsiders >=5751, cover >=5037, affine caps',A,B,flush=True)
if __name__=='__main__':check()
