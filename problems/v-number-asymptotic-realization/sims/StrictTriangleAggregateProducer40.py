#!/usr/bin/env python3
"""Degree-colored triangle-union count relaxation. SciPy finds candidates;
all accepted Farkas certificates are checked with exact Python integers.
StrictTriangleAggregate40.lean provides the independent kernel checker."""
import itertools as it,math,json,sys,time
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
import numpy as np
from scipy.sparse import coo_matrix,csc_matrix
from scipy.optimize import linprog
C=math.comb

@lru_cache(None)
def comps(k,d):
 if d==1:return ((k,),)
 return tuple((a,)+q for a in range(k+1) for q in comps(k-a,d-1))
def choose2(k):return k*(k-1)//2
def choose3(k):return k*(k-1)*(k-2)//6

def moments(a,b,n,c,e,q,ds):
 w=n-2-a-b+c;S=min(w*(c-2),sum((d-6)*x for d,x in zip(ds,q))+2*e-2*w)
 if S<0:return None
 i=max(0,choose3(c)-(c-2)*e+max(0,2*e-c))
 if c==2:return -6*i
 m=c-2;F=(S//m)*m*(m-1)+(S%m)*(S%m-1)
 return F-6*i

def build(n,counts,triangle=True):
 ds=tuple(d for d,k in counts.items() if k);D=len(ds);pcnt=tuple(counts[d] for d in ds);pairs=list(it.combinations_with_replacement(ds,2));ind={d:i for i,d in enumerate(ds)}
 m=sum(d*counts[d] for d in ds)//2;Q=m-3*n+3
 cols=[];R=defaultdict(dict);B={};equal=set()
 def var(name):j=len(cols);cols.append(name);return j
 def setrow(name,rhs,eq=True):B[name]=rhs;equal.add(name) if eq else None
 def add(name,j,c):
  if c:R[name][j]=R[name].get(j,0)+c
 def Eadd(j,a,b,k,q):
  add(('pair',a,b),j,1)
  for d,t in zip(ds,q):
   add(('path',a,b,d),j,t)
   if triangle:add(('tric',a,b,k,d),j,t)
  for d in (a,b):add(('deg',d),j,1)
  add(('neighbors',a,b),j,1);add(('neighbors',b,a),j,1)
  for u,v in pairs:
   i,l=ind[u],ind[v];add(('forest',u,v),j,-(q[i]*q[l] if i!=l else choose2(q[i])))
  add(('Euler',),j,k)
  add(('I3',),j,-4*k+3*choose3(k)-3*k*(2*k-a-b+2))
  add(('moment',),j,-6*k*(2*k-a-b+2)-6*k+6*choose3(k))
  for d,t in zip(ds,q):
   G=-(int(a==d)*(b-1-k)*(b-6-k)+int(b==d)*(a-1-k)*(a-6-k)+t*(2*(k-1)-choose2(k-1)))
   add(('cross',d),j,G)
  add(('triunion',),j,k*(3*(a+b)-2*n-6*k))
  add(('Mantel',a),j,k);add(('Mantel',b),j,k)
 for a,b in pairs:
  setrow(('pair',a,b),choose2(counts[a]) if a==b else counts[a]*counts[b])
  for d in ds:setrow(('path',a,b,d),0)
  setrow(('forest',a,b),0)
  for k in range(2,min(6,a-2,b-2)+1):
   for q in comps(k,D):
    if any(t>counts[d]-int(a==d)-int(b==d) for d,t in zip(ds,q)):continue
    j=var(('E',a,b,k,q));Eadd(j,a,b,k,q)
  for c in range(2,min(a,b)):
   w=n-2-a-b+c
   if w<=0:continue
   for e in range(c):
    if c==2 and e:continue
    if c==min(a,b)-1 and e<c-c//3:continue
    for q in comps(c,D):
     if any(t>counts[d]-int(a==d)-int(b==d) for d,t in zip(ds,q)):continue
     B0=moments(a,b,n,c,e,q,ds)
     if B0 is None:continue
     j=var(('N',a,b,c,e,q));add(('pair',a,b),j,1);add(('forest',a,b),j,e)
     for d,t in zip(ds,q):add(('path',a,b,d),j,t);add(('cross',d),j,-2*(int(a==d)*b+int(b==d)*a))
     add(('moment',),j,-B0)
 for d in ds:
  setrow(('count',d),counts[d]);setrow(('deg',d),d*counts[d]);setrow(('Mantel',d),2*(d*d//4)*counts[d],False)
  setrow(('cross',d),-2*counts[d]*(n-1-d)*(n-2-d),False)
  for z in ds:setrow(('neighbors',d,z),0)
  for q in comps(d,D):
   if any(t>counts[a]-int(a==d) for a,t in zip(ds,q)):continue
   j=var(('V',d,q));add(('count',d),j,1)
   for a,t in zip(ds,q):add(('neighbors',d,a),j,-t)
   for a,b in pairs:
    x,y=q[ind[a]],q[ind[b]];add(('path',a,b,d),j,-(choose2(x) if a==b else x*y))
 if triangle:
  for a,b,c in it.combinations_with_replacement(ds,3):
   if any((a,b,c).count(d)>counts[d] for d in ds):continue
   for k,l,p in it.product(range(2,min(6,a-2,b-2)+1),range(2,min(6,a-2,c-2)+1),range(2,min(6,b-2,c-2)+1)):
    if k+l+p<a+b+c-n:continue
    if a==b and l>p:continue
    if b==c and k>l:continue
    j=var(('T',a,b,c,k,l,p));add(('tric',a,b,k,c),j,-1);add(('tric',a,c,l,b),j,-1);add(('tric',b,c,p,a),j,-1)
  for key in list(R):
   if key[0]=='tric':setrow(key,0)
 H0=C(n,3)-(n-2)*m+sum(C(d,2)*counts[d] for d in ds);R0=sum(C(d,3)*counts[d] for d in ds)
 setrow(('I3',),6*R0-12*H0,False);setrow(('moment',),12*R0-18*H0,False)
 setrow(('Euler',),3*(m-n+1),False);setrow(('triunion',),0,False)
 names=[];b=[];row=[];col=[];vals=[];raw=[]
 for name,rhs in B.items():
  for s in (1,-1) if name in equal else (1,):
   i=len(names);names.append((s,)+name);b.append(s*rhs);raw.append({j:s*v for j,v in R[name].items() if v})
   for j,v in raw[-1].items():row.append(i);col.append(j);vals.append(v)
 A=csc_matrix(coo_matrix((vals,(row,col)),shape=(len(names),len(cols)),dtype=np.int64));return cols,names,A,np.asarray(b,dtype=np.int64),raw

def exact_cert(A,b):
 from scipy.sparse import vstack,csr_matrix
 N,M=A.shape
 res=linprog(c=b,A_ub=vstack([-A.T,csr_matrix(np.ones((1,N)))]),b_ub=np.array([0]*M+[1]),bounds=(0,None),method='highs')
 if not res.success or res.fun>=-1e-8:return None
 for den in (1000,100000,10000000):
  y=[Fraction(float(v)).limit_denominator(den) for v in res.x]
  if not all(v>=0 for v in y):continue
  scale=math.lcm(*(z.denominator for z in y));Y=[int(z*scale) for z in y]
  if sum(int(z)*w for z,w in zip(b,Y))>=0:continue
  if all(sum(int(A.data[p])*Y[A.indices[p]] for p in range(A.indptr[j],A.indptr[j+1]))>=0 for j in range(M)):
   g=math.gcd(*Y);return [(i,z//g) for i,z in enumerate(Y) if z]
 import sympy as sp
 supp=[i for i,v in enumerate(res.x) if v>1e-9]
 mat=A[supp,:].T.toarray();ys=res.x[supp];active=np.flatnonzero(abs(mat@ys)<1e-8)
 rows=[list(map(int,mat[j])) for j in active]+[[1]*len(supp)];rhs=[0]*len(active)+[1]
 mat=sp.Matrix(rows);r=sp.Matrix(rhs)
 try:
  y=mat.gauss_jordan_solve(r)[0]
  if any(t.free_symbols for t in y):return None
  if any(t<0 for t in y):return None
  D=math.lcm(*(int(t.q) for t in y));Y=[0]*N
  for i,t in zip(supp,y):Y[i]=int(t*D)
  if sum(int(z)*w for z,w in zip(b,Y))<0 and all(sum(int(A.data[p])*Y[A.indices[p]] for p in range(A.indptr[j],A.indptr[j+1]))>=0 for j in range(M)):
   g=math.gcd(*Y);return [(i,z//g) for i,z in enumerate(Y) if z]
 except (ValueError,TypeError):pass
 return None

def run(n):
 out={};feas=[];unk=[];t0=time.time()
 for n7 in range(n+1) if n!=20 else [0]:
  for n8 in range(n-n7+1):
   n9=n-n7-n8;co={7:n7,8:n8,9:n9}
   if not n9 or (n7+n9)%2:continue
   cols,names,A,b,raw=build(n,co)
   res=linprog(c=np.zeros(len(cols)),A_ub=A,b_ub=b,bounds=(0,None),method='highs')
   key=f'{n7},{n8},{n9}'
   if res.success:feas.append(key)
   elif res.status==2:
    ce=exact_cert(A,b)
    if ce:out[key]=[[names[i],v] for i,v in ce]
    else:unk.append(key)
   else:unk.append(key)
   print(n,key,res.status,'cert',key in out,'cols',len(cols),'elapsed',round(time.time()-t0,1),flush=True)
 print('SUMMARY',n,'feas',len(feas),'exclude',len(out),'unknown',len(unk),feas,unk,flush=True)
 json.dump({'certs':out,'feasible':feas,'unknown':unk},open(f'triagg{n}.json','w'),separators=(',',':'))
if __name__=='__main__':
 for n in map(int,sys.argv[1:] or [20,19,18,17]):run(n)
