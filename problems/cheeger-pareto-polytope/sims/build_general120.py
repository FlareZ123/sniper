"""Discover exact certificates for the continuous equality quotient.
Numerical LP output is never accepted until the standard-library verifier passes.
"""
import importlib.util,itertools,json,math,sys
from fractions import Fraction
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
spec=importlib.util.spec_from_file_location('q',ROOT/'sims/check-equality-quotient-order30-director.py');q=importlib.util.module_from_spec(spec);spec.loader.exec_module(q)
source=(ROOT/'formal/CheegerFourSharpDirector.lean').read_bytes()
prior=(ROOT/'sims/cheeger-equality-duals-agent57.json').read_bytes()
p=q.parsed(source,prior)
old=json.loads((ROOT/'sims/equality-quotient-order30-director.json').read_text())
low=[a for a in q.MS if a.bit_count()<=2]
# Vectorized coefficient rows, used ONLY by the discovery engine.
ss=np.arange(1,32767,dtype=np.int64)
bits=((ss[:,None]>>np.arange(15))&1).astype(np.int8)
base=bits@np.array([4 if a.bit_count()==1 else 2 if a.bit_count()==2 else 0 for a in q.MS],dtype=np.int8)
hcnt=bits[:,[a-1 for a in q.HIGH]].sum(axis=1)
edges=list(itertools.combinations(range(15),2))
cb=np.array([bits[:,a]^bits[:,b] for a,b in edges],dtype=np.int8).T
allrows=np.zeros((len(ss),2,135),dtype=np.int8)
allrows[:,0,:15]=-2*bits;allrows[:,1,15:30]=-2*bits
allrows[:,:,30:]=2*cb[:,None,:]

def erows(leaf,physical=False):
 E=q.face(leaf,p);b=[0]*len(E)
 for a in low:E.append(q.unit(q.V.index((0,a))));b.append(4 if a.bit_count()==1 else 2)
 E.append([int(v[0]==0 and v[1] in q.HIGH) for v in q.V]);b.append(2)
 if physical:
  for k,v in enumerate(q.V):
   if v[0] in (0,1) and v[1]==15 or v[0]==2 and 15 in v[1:]:E.append(q.unit(k));b.append(0)
 return E,b

def irow(desc):
 if isinstance(desc[0],int):return q.row(*desc)
 sign=1 if desc[0]=='heavy' else -1;a=desc[1]
 return [sign*(30*int(v==(0,a))-q.n(v)) for v in q.V]

def model(leaf,chamber):
 known=q.KNOWN+p[2][leaf]
 allow=(base<=12)|((base==14)&(hcnt==0))
 for k in known:allow|=((ss&k)==ss)
 if chamber=='balanced':allow|=((base==14)&(hcnt<=1))
 else:allow|=((base==14)&(bits[:,chamber-1]==0))
 ids=np.flatnonzero(allow);cuts=ss[ids]
 names=[[t,int(s)] for s in cuts for t in (0,1)]+[[2,int(s)] for s in known]
 names+=([['light',a] for a in q.HIGH] if chamber=='balanced' else [['heavy',chamber]])
 R=np.concatenate((allrows[ids].reshape(-1,135),np.array([irow(d) for d in names[2*len(ids):]],dtype=np.int64)),axis=0).astype(float)
 E,b=erows(leaf);return names,R,np.array(E,dtype=float),np.array(b,dtype=float)

def pack(A,E,names):
 vals=[Fraction(float(x)).limit_denominator(10000000) for x in A]+[Fraction(float(x)).limit_denominator(10000000) for x in E]
 den=math.lcm(*(x.denominator for x in vals))
 aa=vals[:len(A)];ee=vals[len(A):]
 return {'denominator':den,'inequalities':[[names[i],int(x*den)] for i,x in enumerate(aa) if x], 'equalities':[[i,int(x*den)] for i,x in enumerate(ee) if x]}

def check(cert,E,b,target=None,value=0):
 ar=[0]*135
 for desc,w in cert['inequalities']:
  assert isinstance(w,int) and w>0
  ar=[a+w*x for a,x in zip(ar,irow(desc))]
 ee=q.add_rows(E,cert['equalities']);rhs=sum(w*b[j] for j,w in cert['equalities']);d=cert['denominator']
 if target is None:
  assert max(a+x for a,x in zip(ar,ee))<=0,(max(a+x for a,x in zip(ar,ee)),cert)
  assert rhs>0,rhs
 else:
  assert min(d*t-a-x for t,a,x in zip(target,ar,ee))>=0,(min(d*t-a-x for t,a,x in zip(target,ar,ee)),cert)
  assert rhs==d*value,(rhs,d*value)

def phase(names,R,E,b):
 z=np.zeros(135);AA=np.vstack([-R,E,-E]);BB=np.r_[np.zeros(len(R)),b,-b]
 AA=np.column_stack([AA,-np.ones(len(AA))]);rr=linprog(np.r_[z,1.],A_ub=AA,b_ub=BB,bounds=(0,None),method='highs')
 assert rr.success and rr.fun>1e-8,rr.message
 y=rr.ineqlin.marginals;cert=pack(-y[:len(R)],y[len(R):len(R)+len(E)]-y[len(R)+len(E):],names)
 check(cert,E.astype(int).tolist(),b.astype(int).tolist());return cert

out={'version':1,'normalization':30,'source_sha256':q.hashlib.sha256(source).hexdigest(),'prior_duals_sha256':q.hashlib.sha256(prior).hexdigest(),'shape':old['shape'],'cases':[],'quotient':next(c for c in old['cases'] if c['leaf']==48 and c['kind']=='quotient')}
for leaf in q.LEAVES:
 for chamber in ('balanced',)+q.HIGH:
  names,R,E,b=model(leaf,chamber)
  ishub=chamber==15
  target=[-int(v[0]==0 and (v[1] in q.HIGH and v[1]!=15 if ishub else v[1]==15)) for v in q.V]
  rr=linprog(target,A_ub=-R,b_ub=np.zeros(len(R)),A_eq=E,b_eq=b,bounds=(0,None),method='highs')
  case={'leaf':leaf,'chamber':chamber}
  if rr.status==2:
   case.update(kind='excluded',certificate=phase(names,R,E,b))
  else:
   assert rr.success and abs(rr.fun)<1e-7,(leaf,chamber,rr.message,rr.fun)
   cert=pack(-rr.ineqlin.marginals,rr.eqlin.marginals,names);check(cert,E.astype(int).tolist(),b.astype(int).tolist(),target)
   if ishub:
    assert leaf==48
    case.update(kind='canonical',zero_triples=cert)
   else:
    E2,b2=erows(leaf,True)
    case.update(kind='empty-h',zero_h=cert,physical_exclusion=phase(names,R,np.array(E2,dtype=float),np.array(b2,dtype=float)))
  out['cases'].append(case)
  print('CERTIFIED',leaf,chamber,case['kind'],flush=True)
  (HERE/'general-quotient120.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
print('COMPLETE',len(out['cases']),flush=True)
