"""Exact directed-rounding LP certificates for new convex union constraints."""
from itertools import product
from math import comb,isqrt
from fractions import Fraction
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
S=10**80
I=lambda n:(n*S,n*S)
def add(x,y):return x[0]+y[0],x[1]+y[1]
def neg(x):return -x[1],-x[0]
def sub(x,y):return add(x,neg(y))
def mul(x,y):
 p=[a*b for a in x for b in y];return min(p)//S,-((-max(p))//S)
def div(x,y):
 assert y[0]>0;p=[(a*S,b) for a in x for b in y];return min(a//b for a,b in p),max(-((-a)//b) for a,b in p)
def sqrt(x):return isqrt(x[0]*S),isqrt(x[1]*S)+1
def times(n,x):return (n*x[0],n*x[1]) if n>=0 else (n*x[1],n*x[0])
def cmul(x,y):return sub(mul(x[0],y[0]),mul(x[1],y[1])),add(mul(x[0],y[1]),mul(x[1],y[0]))
# Directly evaluate (it)^s * z^d by interval complex multiplication.
basis={}
for j,sign in enumerate([-1,1]):
 u=div(add(I(3),times(sign,sqrt(I(5)))),I(2));den=add(I(1),u);t=sqrt(u);z=(div(I(1),den),div(neg(t),den));p=(I(1),I(0))
 for s in range(1,9):
  p=cmul(p,(I(0),t));v=p
  for d in range(185):
   for h in range(2):basis[2*j+h,s,d]=v[h]
   v=cmul(v,z)

def make_lp(groups,hi,forbid,order_cap,degree_cap,convex=True,N=None,Nmin=None,base=None):
 base=base or (lambda s:0)
 states=list(product(*(range(m+1) for m in groups)))[1:];good={s:sum(s[i] for i in forbid)<=1 for s in states}
 cols={};nv=0;L={};H={};mult={}
 for s in states:
  n=sum(s);L[s]=max(0,2-base(s),(n+1 if good[s] else 0)-base(s));H[s]=min(sum(x*y for x,y in zip(s,hi)),N if N is not None else order_cap);m=1
  if N is not None and tuple(groups)==s:L[s]=N
  for a,b in zip(groups,s):m*=comb(a,b)
  mult[s]=m
  assert L[s]<=H[s]
  for d in range(L[s],H[s]+1):cols[s,d]=nv;nv+=1
 atoms={s:nv+i for i,s in enumerate(states)};nv+=len(states)
 slack=None
 if Nmin is not None:slack=nv;nv+=1
 eq=[];eb=[];ub=[];ubv=[]
 def EQ(a,b):eq.append(a);eb.append(b)
 def UB(a,b):ub.append(a);ubv.append(b)
 def term(a,s,fun):
  for d in range(L[s],H[s]+1):
   x=fun(d)
   if x:a[cols[s,d]]=a.get(cols[s,d],0)+x
 for s in states:
  EQ({cols[s,d]:1 for d in range(L[s],H[s]+1)},1)
  m=mult[s];a={cols[s,d]:d*m for d in range(L[s],H[s]+1)}
  for t,col in atoms.items():
   miss=1
   for k,ss,tt in zip(groups,s,t):miss*=comb(k-tt,ss) if ss<=k-tt else 0
   a[col]=miss-m
  EQ(a,0)
 UB({i:1 for i in atoms.values()},order_cap)
 UB({i:sum(s) for s,i in atoms.items()},degree_cap)
 if N is not None:EQ({i:1 for i in atoms.values()},N)
 if Nmin is not None:
  UB({i:-1 for i in atoms.values()},-Nmin)
  for s in states:
   for r in states:
    if s>r or any(a+b<m for a,b,m in zip(s,r,groups)):continue
    inter=tuple(a+b-m for a,b,m in zip(s,r,groups))
    lower=L.get(inter,0)
    for k in range(L[s],H[s]+1):
     a={};term(a,s,lambda d:int(d<=k));term(a,r,lambda d:-int(d>=Nmin+lower-k));UB(a,0)
 for s in states:
  for i,m in enumerate(groups):
   if s[i]==m:continue
   t=list(s);t[i]+=1;t=tuple(t)
   for q in range(L[s],H[s]+1):
    a={};term(a,s,lambda d:int(d>=q));term(a,t,lambda d:-int(d>=q));UB(a,0)
   for q in range(L[t],H[t]+1):
    a={};term(a,t,lambda d:int(d>=q));term(a,s,lambda d:-int(d>=q-hi[i]));UB(a,0)
 if convex:
  # Conditional Jensen: a uniform subset S of a fixed T hits each
  # neighbor of T with probability at least min(s_i/t_i: t_i>0).
  for t in states:
   for s in states:
    if s==t or any(a>b for a,b in zip(s,t)):continue
    alpha=min(Fraction(a,b) for a,b in zip(s,t) if b)
    if not alpha:continue
    p,q=alpha.numerator,alpha.denominator
    for k in range(L[s],H[s]+1):
     a={};term(a,t,lambda d:max(0,p*d-q*k));term(a,s,lambda d:-q*max(0,d-k));UB(a,0)
  # Disjoint uniform partition T=S dotcup R. Union is subadditive.
  for t in states:
   for s in states:
    if s==t or any(a>b for a,b in zip(s,t)):continue
    r=tuple(b-a for a,b in zip(s,t))
    if r not in L or r<s:continue
    for j in range(L[s],H[s]+1):
     for k in sorted({max(L[r],min(H[r],j)),max(L[r],min(H[r],j*sum(r)//sum(s))),max(L[r],min(H[r],j*sum(r)//sum(s)+1))}):
      if j+k>=H[t]:continue
      a={};term(a,t,lambda d:max(0,d-j-k));term(a,s,lambda d:-max(0,d-j));term(a,r,lambda d:-max(0,d-k));UB(a,0)
 for j in range(4):
  for sign in [1,-1]:
   a={}
   for s in states:
    if not good[s]:continue
    for d in range(L[s],H[s]+1):a[cols[s,d]]=mult[s]*(times(sign,basis[j,sum(s),d+base(s)])[0]*10**6//S)
   if slack is not None:a[slack]=-1
   UB(a,-sign*10**6 if j%2==0 else 0)
 def matrix(rows):
  data=[];ii=[];jj=[]
  for i,row in enumerate(rows):
   for j,z in row.items():
    if z:ii.append(i);jj.append(j);data.append(z)
  return coo_matrix((data,(ii,jj)),shape=(len(rows),nv),dtype=np.int64).tocsr()
 return matrix(ub),np.array(ubv,dtype=np.int64),matrix(eq),np.array(eb,dtype=np.int64),cols,atoms

def certificate(A,b,E,f,c,cols,atoms,y,w,cap):
 # In the slack test this evaluates only genuine witnesses, with slack=0.
 Q=10**12
 assert len(y)==len(b) and len(w)==len(f) and all(t<=0 for t in y)
 dd=[-int(z)*Q for z in c]
 for M,dual in [(A,y),(E,w)]:
  for i,wi in enumerate(dual):
   if wi:
    for t in range(M.indptr[i],M.indptr[i+1]):dd[M.indices[t]]+=wi*int(M.data[t])
 pmax={}
 for (s,d),i in cols.items():pmax[s]=max(pmax.get(s,0),dd[i])
 err=sum(pmax.values())+cap*max(0,max(dd[i] for i in atoms.values()))
 obj=sum(wi*int(z) for wi,z in zip(y,b))+sum(wi*int(z) for wi,z in zip(w,f))-err
 return Fraction(obj,Q)

def solve(A,b,E,f,c,cols,atoms,cap):
 res=linprog(c,A_ub=A,b_ub=b,A_eq=E,b_eq=f,bounds=(0,None),method='highs')
 assert res.success,res.message
 y=[min(0,round(float(z)*10**12)) for z in res.ineqlin.marginals]
 w=[round(float(z)*10**12) for z in res.eqlin.marginals]
 return certificate(A,b,E,f,c,cols,atoms,y,w,cap)

def main():
 for groups,hi,forbid,order_cap,degree_cap,cap2,K in [
 ([8],[23],(),84,113,75,58),([2,6],[20,18],(0,),52,86,44,40)]:
  A,b,E,f,cols,atoms=make_lp(groups,hi,forbid,order_cap,degree_cap)
  c=np.zeros(A.shape[1],dtype=np.int64)
  for i in atoms.values():c[i]=-1
  val=solve(A,b,E,f,c,cols,atoms,order_cap)
  assert val>-(cap2+1),val
  print(groups,'certified upper bound',float(-val),'integer cap',cap2,flush=True)
  A,b,E,f,cols,atoms=make_lp(groups,hi,forbid,cap2,degree_cap,Nmin=K)
  c=np.zeros(A.shape[1],dtype=np.int64);c[-1]=1
  val=solve(A,b,E,f,c,cols,atoms,cap2)
  assert val>0,val
  print(groups,'exclude N >=',K,'exact margin',val,flush=True)
 print('PASS: isolate-free order caps 65 and 47, conditional on earlier structural hypotheses')
if __name__=='__main__':main()
