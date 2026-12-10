#!/usr/bin/env python3
"""Golden quartic biregular bipartite obstruction: exact replayable certificate.
Default: propose certificates using SciPy/HiGHS, check every one with Python
integers or Fraction, and save a complete JSON certificate. --verify uses only
the standard library and the saved certificate. No LP status is accepted.
"""
from math import comb,gcd
from fractions import Fraction as F
import argparse,json,sys
def C(n,k):return comb(n,k) if 0<=k<=n else 0

def xx(a):return (-a[3],a[0],a[1]-3*a[3],a[2])
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mulsmall(a,k):return tuple(k*x for x in a)
def pre(n):
 p=[(1,0,0,0)]
 for _ in range(n):p.append(xx(p[-1]))
 return {(s,k):tuple(sum(C(k,i)*p[s+i][j] for i in range(k+1)) for j in range(4)) for s in range(n+1) for k in range(n+1-s)}

class Model:
 def __init__(self):self.U=[];self.names=[];self.rows=[];self.b=[];self.rnames=[]
 def var(self,name,u):i=len(self.U);self.U.append(int(u));self.names.append(name);return i
 def le(self,terms,b,name):
  row={}
  for i,v in terms:
   if v:row[i]=row.get(i,0)+int(v)
  self.rows.append({i:v for i,v in row.items() if v});self.b.append(int(b));self.rnames.append(name)
 def eq(self,terms,b,name):
  terms=list(terms);self.le(terms,b,name+'+');self.le([(i,-v) for i,v in terms],-b,name+'-')
 def form(self):
  from scipy.sparse import csr_matrix
  ri=[];ci=[];val=[]
  for j,row in enumerate(self.rows):
   for i,a in row.items():ri.append(j);ci.append(i);val.append(float(a))
  return csr_matrix((val,(ri,ci)),shape=(len(self.rows),len(self.U)))
 def verify(self,y):
  assert len(y)==len(self.rows) and all(v>=0 and isinstance(v,int) for v in y)
  coeff=[0]*len(self.U);rhs=0
  for row,b,w in zip(self.rows,self.b,y):
   if w:
    rhs+=w*b
    for i,a in row.items():coeff[i]+=w*a
  minimum=sum(min(0,a)*u for a,u in zip(coeff,self.U))
  return minimum-rhs

def dual(M):
 import numpy as np
 from scipy.optimize import linprog
 from scipy.sparse import csr_matrix
 A=M.form();b=np.array(M.b,dtype=float);U=np.array(M.U,dtype=float)
 # Normalize by a positive scale; common nonnegative slack gives a feasible phase I.
 scales=np.maximum(1,np.maximum(np.abs(b),np.array(abs(A)@U).ravel()))
 from scipy.sparse import hstack
 As=hstack([A.multiply(1/scales[:,None]),csr_matrix(-np.ones((len(b),1)))],format='csr')
 rs=linprog(np.r_[np.zeros(len(U)),1],A_ub=As,b_ub=b/scales,bounds=[(0,int(u)) for u in U]+[(0,None)],method='highs',options={'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-9})
 if not rs.success:return None,None,('solver-error',rs.message)
 if rs.fun<=1e-10:return None,rs.x[:-1],('open',rs.fun)
 yy=np.maximum(0,-rs.ineqlin.marginals/scales);mx=max(yy)
 if mx<=0:return None,None,('no-dual',rs.fun)
 for p in (8,10,12,14,16,18,20):
  y=[int(round(float(t/mx)*10**p)) for t in yy];margin=M.verify(y)
  if margin>0:return y,None,('closed',str(margin),rs.fun)
 return None,None,('uncertified',rs.fun)

def params(a,b,d,e):
 c=b-d;cb=a-e;P=pre(a+b);rows=[]
 for s in range(1,a+1):
  lo=max(0,b-s*d);hi=min(c,b-(s*d+e-1)//e)
  if s==1:lo=hi=c
  if s>cb:lo=hi=0
  T=C(a,s);J=b*C(cb,s)
  assert lo*T<=J<=hi*T,(a,b,d,e,s,lo,hi,T,J)
  rows.append((s,T,J,[(t,P[s,t]) for t in range(lo,hi+1)]))
 return P[0,b],rows

def margin(data,ell):
 base,rows=data;tot=F(sum(x*y for x,y in zip(base,ell)))
 for s,T,J,R in rows:
  vals=[(t,sum(x*y for x,y in zip(v,ell)))for t,v in R]
  options=[]
  for i,(l,x) in enumerate(vals):
   if l*T==J:options.append(F(T*x))
   if l*T<J:
    for h,y in vals[i+1:]:
     if h*T>=J:options.append(F((h*T-J)*x+(J-l*T)*y,h-l))
  assert options
  tot+=min(options)
 return tot

def direction(a,b,d,e):
 import numpy as np
 from scipy.optimize import linprog
 base,rows=params(a,b,d,e);N=len(rows);obj=np.zeros(4+2*N);obj[:4]=-np.array(base,dtype=float);A=[]
 for j,(s,T,J,vals) in enumerate(rows):
  obj[4+2*j]=-T;obj[5+2*j]=-J
  for t,v in vals:
   x=np.zeros(len(obj));x[:4]=-np.array(v,dtype=float);x[4+2*j]=1;x[5+2*j]=t;A.append(x)
 scale=max(1,max(abs(obj)));obj/=scale
 rs=linprog(obj,A_ub=np.array(A),b_ub=np.zeros(len(A)),bounds=[(-1,1)]*4+[(None,None)]*(2*N),method='highs',options={'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-9})
 if not rs.success or rs.fun>=-1e-11:return None,('open',rs.fun if rs.success else rs.message)
 x=rs.x[:4];m=max(abs(x));
 for k in (3,4,5,6,8,10,12,14):
  v=[int(round(t/m*10**k))for t in x];g=__import__('math').gcd(*v);v=[t//g for t in v];M=margin((base,rows),v)
  if M>0:return v,('closed',str(M))
 return None,('uncertified',rs.fun)
def construct(r,q,d,e,transition=True):
 assert r>0 and q>0 and 1<=d<=q and 1<=e<=r and r*d==q*e
 n=r+q;P=pre(n);M=Model()
 # G bipartite, left r vertices of degree d, right q of degree e.
 # H=complement has present cross degrees q-d and r-e.
 def side(a,b,da,db,label):
  A={};c=b-da;cb=a-db
  for s in range(1,a+1):
   # Biregular Hall: |N(S)|*db >= |S|*da; union bound <=s*da.
   lo=max(0,b-s*da);hi=min(c,b-(s*da+db-1)//db)
   if s==1:lo=hi=c
   if s>cb:lo=hi=0
   for t in range(lo,hi+1):A[s,t]=M.var((label,s,t),C(a,s))
   M.eq(((i,1) for (ss,t),i in A.items() if ss==s),C(a,s),f'{label}-total-{s}')
  for s in range(1,cb+1) if transition else ():
   Z={}
   for ss,t in A:
    if ss!=s:continue
    for s1,u in A:
     if s1!=s+1 or not max(0,t-da)<=u<=t:continue
     Z[t,u]=M.var((label,'z',s,t,u),C(a,s)*(a-s))
    M.eq([(i,1) for (tt,u),i in Z.items() if tt==t]+[(A[s,t],-(a-s))],0,f'{label}-zparent-{s}-{t}')
    M.eq([(i,u) for (tt,u),i in Z.items() if tt==t]+[(A[s,t],-(cb-s)*t)],0,f'{label}-zsum-{s}-{t}')
   for ss,u in A:
    if ss==s+1:M.eq([(i,1) for (t,uu),i in Z.items() if uu==u]+[(A[s+1,u],-(s+1))],0,f'{label}-zchild-{s}-{u}')
  return A
 A=side(r,q,d,e,'A');B=side(q,r,e,d,'B')
 for s in range(1,r+1):
  for j in range(1,q+1):
   M.eq([(i,C(t,j)) for (ss,t),i in A.items() if ss==s]+[(i,-C(t,s)) for (ss,t),i in B.items() if ss==j],0,f'cross-{s}-{j}')
 for j in range(4):M.eq(((i,P[s,t][j]) for (s,t),i in A.items()),-P[0,q][j],f'root-{j}')
 return M,A,B


def cases(N):
 for n in range(2,N+1):
  for r in range((n+1)//2,n):
   q=n-r
   for d in range(1,q+1):
    if r*d%q==0:yield (r,q,d,r*d//q)

def analytic(r,q,d,e):return d==1 or e==1 or d==q

def canonical(r,q,d,e):return (r,q,d,e) if r>=q else (q,r,e,d)

def verify(data,N,verbose=True):
 expected=set(cases(N));got=set();counts={'analytic':0,'direction':0,'small':0,'full':0}
 for k in expected:
  if analytic(*k):got.add(k);counts['analytic']+=1
 for kind,records in data.items():
  assert kind in ('direction','small','full')
  for key,sp in records.items():
   k=tuple(map(int,key.split(',')));c=canonical(*k)
   assert c in expected and c not in got
   if kind=='direction':
    assert len(sp)==4 and all(isinstance(z,int) for z in sp)
    assert margin(params(*k),sp)>0
   else:
    M,*_=construct(*k,transition=kind=='full');y=[0]*len(M.rows)
    for i,z in sp:
     assert 0<=i<len(y) and not y[i]
     y[i]=int(z)
    assert M.verify(y)>0
   got.add(c);counts[kind]+=1
 assert got==expected,(len(got),len(expected),expected-got)
 if verbose:print('EXACT PASS',N,len(expected),counts,flush=True)
 return counts

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--max-order',type=int,default=34);ap.add_argument('--out',default='golden-biregular-agent72-cert.json');ap.add_argument('--verify',action='store_true');args=ap.parse_args()
 N=args.max_order
 if args.verify:
  verify(json.load(open(args.out)),N);return
 data={'direction':{},'small':{},'full':{}}
 for k in cases(N):
  if analytic(*k):continue
  r,q,d,e=k;rev=(q,r,e,d);orient=[rev,k] if r!=q else [k];done=False
  for kk in orient:
   v,st=direction(*kk)
   if v is not None:
    data['direction'][','.join(map(str,kk))]=v;done=True;break
  if done:continue
  for trans in (False,True):
   for kk in orient:
    M,*_=construct(*kk,transition=trans);y,x,st=dual(M)
    if y is not None:
     assert M.verify(y)>0;kind='full' if trans else 'small';data[kind][','.join(map(str,kk))]=[(i,str(z)) for i,z in enumerate(y) if z];done=True;break
   if done:break
  if not done:raise RuntimeError(('UNCLOSED',k,st))
  print('CERT',k,kind if done else '',flush=True)
 json.dump(data,open(args.out,'w'),separators=(',',':'));verify(data,N)
if __name__=='__main__':main()
