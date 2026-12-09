"""Exact duals closing all three private-neighborhood templates at all orders."""
from pathlib import Path
import importlib.util
from math import comb
import numpy as np
from scipy.sparse import coo_matrix,vstack
from scipy.optimize import linprog
spec=importlib.util.spec_from_file_location('deletion',Path(__file__).with_name('golden-eight-deletion-agent3.py'))
w=importlib.util.module_from_spec(spec);spec.loader.exec_module(w)
v=w.v

def build(pattern,K,cap=37,fixed=False,extra=0):
 if pattern==7:
  groups=[1,4,3];baseN=11;hi=[19,21,22];degree_cap=98
  def base(s):vv,e,r=s;return e+r+(4 if vv else e)
  bans=[(0,1,0),(1,0,0)];fullsame=[(0,4,3),(1,3,3)]
 elif pattern==6:
  groups=[2,5,1];baseN=11;hi=[18,21,22];degree_cap=92
  def base(s):vv,e,r=s;return e+r+(5 if vv else e)
  bans=[(0,1,0),(1,0,0),(2,0,0),(1,1,0)];fullsame=[(1,5,1),(2,4,1)]
 else:
  assert pattern==-6
  groups=[2,5,1];baseN=16;hi=[18,20,22];degree_cap=87
  def base(s):vv,e,r=s;return e+r+5*vv+e*(2-vv)
  bans=[(0,1,0),(1,0,0),(2,0,0)];fullsame=[(1,5,1),(2,4,1)]
 K-=baseN;cap-=baseN
 A,b,E,f,cols,atoms=v.make_lp(groups,hi,(),cap,degree_cap,N=K if fixed else None,Nmin=K,base=base)
 slack=A.shape[1]-1
 ds={s:[] for s,d in cols}
 for s,d in cols:ds[s].append(d)
 F=[];fb=[]
 def EQ(row,rhs=0):F.append(row);fb.append(rhs)
 for t in bans:EQ({atoms[t]:1},0)
 full=tuple(groups)
 for t in fullsame:
  for d in set(ds[full])|set(ds[t]):
   a={}
   if (full,d) in cols:a[cols[full,d]]=1
   if (t,d) in cols:a[cols[t,d]]=-1
   EQ(a)
 def matrix(rows):
  ii=[];jj=[];dd=[]
  for i,row in enumerate(rows):
   for j,z in row.items():
    if z:ii.append(i);jj.append(j);dd.append(z)
  return coo_matrix((dd,(ii,jj)),shape=(len(rows),A.shape[1]),dtype=np.int64).tocsr()
 E=vstack([E,matrix(F)]).tocsr();f=np.concatenate([f,np.array(fb,dtype=np.int64)])
 qgroups=[]
 if extra:A,b,E,f,qgroups=w.extend(A,b,E,f,cols,atoms,groups,hi,True,True,True,extra)
 c=np.zeros(A.shape[1],dtype=np.int64);c[slack]=1
 return A,b,E,f,c,cols,atoms,qgroups,cap

def fixed_seven(N,extra=0):
 A,b,E,f,c,cols,atoms,qgroups,cap=build(7,N,N,True,extra)
 nr=N-11;groups=[1,4,3]
 def base(s):vv,e,r=s;return e+r+(4 if vv else e)
 F=[];fb=[];U=[];ub=[]
 def EQ(row,rhs=0):F.append(row);fb.append(rhs)
 def UB(row,rhs=0):U.append(row);ub.append(rhs)
 def co(j):
  row={}
  for (s,d),i in cols.items():
   k=sum(s);h=N-d-base(s);z=j-h
   if 0<=z<=k:
    M=1
    for a,b in zip(groups,s):M*=comb(a,b)
    row[i]=M*(-1)**(k-z)*comb(k,z)
  return row
 EQ({cols[(1,4,2),nr]:1,cols[(0,4,2),nr]:-1})
 EQ(co(0),0);EQ(co(1),-5)
 row=co(2);UB(row,60);UB({i:-x for i,x in row.items()},-35)
 def matrix(rows):
  ii=[];jj=[];dd=[]
  for i,row in enumerate(rows):
   for j,z in row.items():
    if z:ii.append(i);jj.append(j);dd.append(z)
  return coo_matrix((dd,(ii,jj)),shape=(len(rows),A.shape[1]),dtype=np.int64).tocsr()
 A=vstack([A,matrix(U)]).tocsr();b=np.concatenate([b,np.array(ub,dtype=np.int64)])
 E=vstack([E,matrix(F)]).tocsr();f=np.concatenate([f,np.array(fb,dtype=np.int64)])
 return A,b,E,f,c,cols,atoms,qgroups,cap

def certify(data):
 A,b,E,f,c,cols,atoms,qgroups,cap=data
 res=linprog(c,A_ub=A,b_ub=b,A_eq=E,b_eq=f,bounds=(0,None),method='highs')
 assert res.success,res.message
 y=[min(0,round(float(z)*10**12)) for z in res.ineqlin.marginals]
 v1=[round(float(z)*10**12) for z in res.eqlin.marginals]
 val=w.certificate(A,b,E,f,c,cols,atoms,qgroups,y,v1,cap)
 assert val>0,val
 return val
if __name__=='__main__':
 for pattern,K,cap in [(-6,23,37),(6,22,37),(6,19,21),(7,28,37)]:
  print('range',pattern,K,cap,certify(build(pattern,K,cap)),flush=True)
 for N,extra in [(19,0),(20,0),(21,6),(22,2),(23,2),(24,4),(25,0),(26,0),(27,0)]:
  print('fixed seven',N,extra,certify(fixed_seven(N,extra)),flush=True)
 print('PASS: all three private-neighborhood templates excluded under prior kernel and census hypotheses')
