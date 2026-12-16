"""Conditional deletion and singleton-law exact LP certificates."""
from pathlib import Path
import importlib.util
from fractions import Fraction
import numpy as np
from scipy.sparse import hstack,vstack,coo_matrix,csr_matrix
from scipy.optimize import linprog
spec=importlib.util.spec_from_file_location('convex',Path(__file__).with_name('golden-eight-convex-agent3.py'))
v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)

def extend(A,b,E,f,cols,atoms,groups,hi,all_thresholds=True,singleton=True,dominance=False,min_size=2):
 old=A.shape[1]; nv=old; U=[]; ub=[]; F=[]; fb=[]; qgroups=[]
 def UB(row,rhs=0):U.append(row);ub.append(rhs)
 def EQ(row,rhs=0):F.append(row);fb.append(rhs)
 qs={}
 ds={s:[] for s,d in cols}
 for s,d in cols:ds[s].append(d)
 # Each q is a full joint law of T and T-v.  For any fixed T the exclusive
 # vertices lost by deleting different v are disjoint.
 for t in ds:
  if sum(t)<min_size:continue
  q={}
  for i,ti in enumerate(t):
   if not ti:continue
   s=list(t);s[i]-=1;s=tuple(s)
   this=[]
   for a in ds[t]:
    row={cols[t,a]:-1}
    for z in ds[s]:
     if 0<=a-z<=hi[i]:
      q[i,a,z]=nv;row[nv]=1;this.append(nv);nv+=1
    EQ(row)
   for z in ds[s]:
    row={cols[s,z]:-1}
    for a in ds[t]:
     if (i,a,z) in q:row[q[i,a,z]]=1
    EQ(row)
   qgroups.append(this)
   qs[t,i]={(a,z):j for (ii,a,z),j in q.items() if ii==i}
  for a in ds[t]:
   row={cols[t,a]:-a}
   for (i,d,z),j in q.items():
    if d==a and d>z:row[j]=t[i]*(d-z)
   UB(row)
   if all_thresholds:
    for ell in range(1,min(max(hi),a)+1):
     row={cols[t,a]:-(a//ell)}
     for (i,d,z),j in q.items():
      if d==a and d-z>=ell:row[j]=t[i]
     UB(row)
  # Conditional singleton law, linked to each deletion law and the
  # degree-count bounds for singly/multiply covered A vertices.
  if singleton and sum(t)>=3 and (len(t)==1 or sum(t)>=6):
   R={}
   for i,ti in enumerate(t):
    if not ti:continue
    s=tuple(int(j==i) for j in range(len(t)));this=[]
    for a in ds[t]:
     row={cols[t,a]:-1}
     for z in ds[s]:
      if z<=a and a-z<=sum((x-int(j==i))*hi[j] for j,x in enumerate(t)):
       R[i,a,z]=nv;row[nv]=1;this.append(nv);nv+=1
     EQ(row)
    for z in ds[s]:
     row={cols[s,z]:-1}
     for a in ds[t]:
      if (i,a,z) in R:row[R[i,a,z]]=1
     EQ(row)
    qgroups.append(this)
   for a in ds[t]:
    rowlo={cols[t,a]:2*a};rowhi={cols[t,a]:-sum(t)*a}
    for (i,d,z),j in q.items():
     if d==a and d>z:rowlo[j]=-t[i]*(d-z);rowhi[j]=t[i]*(sum(t)-1)*(d-z)
    for (i,d,z),j in R.items():
     if d==a:rowlo[j]=-t[i]*z;rowhi[j]=t[i]*z
    UB(rowlo);UB(rowhi)
    for i,ti in enumerate(t):
     if not ti:continue
     for ell in range(1,min(hi[i],a)+1,1 if len(t)==1 else 3):
      row={}
      for (j,d,z),k in q.items():
       if j==i and d==a and d-z>=ell:row[k]=1
      for (j,d,z),k in R.items():
       if j==i and d==a and z>=ell:row[k]=-1
      UB(row)
 if dominance:
  # Under deletion of another vertex, the retained marked vertex's exclusive loss increases.
  for (t,i),qt in qs.items():
   for j,tj in enumerate(t):
    if not tj:continue
    s=list(t);s[j]-=1;s=tuple(s)
    if s[i]==0:continue
    if sum(s)==1:
     for ell in range(1,hi[i]+1):
      row={k:1 for (a,z),k in qt.items() if a-z>=ell};row.update({cols[s,d]:-1 for d in ds[s] if d>=ell});UB(row)
     continue
    if (s,i) not in qs:continue
    qsm=qs[s,i]
    for ell in range(1,hi[i]+1):
     row={k:1 for (a,z),k in qt.items() if a-z>=ell};row.update({k:-1 for (a,z),k in qsm.items() if a-z>=ell});UB(row)
 def matrix(rows):
  ii=[];jj=[];dd=[]
  for i,row in enumerate(rows):
   for j,z in row.items():
    if z:ii.append(i);jj.append(j);dd.append(z)
  return coo_matrix((dd,(ii,jj)),shape=(len(rows),nv),dtype=np.int64).tocsr()
 A=vstack([hstack([A,csr_matrix((A.shape[0],nv-old),dtype=np.int64)]),matrix(U)]).tocsr()
 E=vstack([hstack([E,csr_matrix((E.shape[0],nv-old),dtype=np.int64)]),matrix(F)]).tocsr()
 return A,np.concatenate([b,np.array(ub,dtype=np.int64)]),E,np.concatenate([f,np.array(fb,dtype=np.int64)]),qgroups

def certificate(A,b,E,f,c,cols,atoms,qgroups,y,w,cap):
 Q=10**12
 assert len(y)==len(b) and len(w)==len(f) and all(t<=0 for t in y)
 dd=[-int(z)*Q for z in c]
 for M,dual in [(A,y),(E,w)]:
  for i,wi in enumerate(dual):
   if wi:
    for t in range(M.indptr[i],M.indptr[i+1]):dd[M.indices[t]]+=wi*int(M.data[t])
 pmax={}
 for (s,d),i in cols.items():pmax[s]=max(pmax.get(s,0),dd[i])
 err=sum(pmax.values())+cap*max(0,max(dd[i] for i in atoms.values()))+sum(max(0,max(dd[j] for j in g)) for g in qgroups)
 obj=sum(wi*int(z) for wi,z in zip(y,b))+sum(wi*int(z) for wi,z in zip(w,f))-err
 return Fraction(obj,Q)

def solve(branch,n,singleton):
 groups,hi,forbid,order_cap,degree_cap=([8],[23],(),45 if singleton else 57,113) if branch==0 else ([2,6],[20,18],(0,),37 if singleton else 39,86)
 A,b,E,f,cols,atoms=v.make_lp(groups,hi,forbid,order_cap,degree_cap,Nmin=n)
 slack=A.shape[1]-1
 A,b,E,f,qgroups=extend(A,b,E,f,cols,atoms,groups,hi,True,singleton)
 print('LP',branch,n,A.shape,E.shape,A.nnz,E.nnz,flush=True)
 c=np.zeros(A.shape[1],dtype=np.int64);c[slack]=1
 res=linprog(c,A_ub=A,b_ub=b,A_eq=E,b_eq=f,bounds=(0,None),method='highs')
 assert res.success,res.message
 y=[min(0,round(float(z)*10**12)) for z in res.ineqlin.marginals];w=[round(float(z)*10**12) for z in res.eqlin.marginals]
 val=certificate(A,b,E,f,c,cols,atoms,qgroups,y,w,order_cap)
 assert val>0,val
 print('exact positive margin',branch,n,val,flush=True)
 return val
if __name__=='__main__':
 for branch,n,singleton in [(0,46,False),(1,38,False),(0,41,True),(1,37,True)]:solve(branch,n,singleton)
 print('PASS: isolate-free order caps 48 and 44 under prior hypotheses')
