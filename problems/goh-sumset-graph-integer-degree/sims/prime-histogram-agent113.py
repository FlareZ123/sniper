#!/usr/bin/env python3
"""General odd-prime exact histogram and normalized-set census.
python prime-histogram-agent113.py 67 --generate cert67.json --jobs 5
python prime-histogram-agent113.py 67 --verify cert67.json --jobs 5
Generation uses SciPy/HiGHS for certificate discovery only; verification does not.
No solver result is itself a proof. A failed discovery aborts.
"""
import argparse, importlib.util, json, math, subprocess, tempfile
from fractions import Fraction
from multiprocessing import Pool
from pathlib import Path
import numpy as np

HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('h',HERE/'ordinary-prime-59-agent113.py')
h=importlib.util.module_from_spec(spec);spec.loader.exec_module(h)
P=0

def init(p):
 global P
 assert 3<=p<128 and all(p%i for i in range(2,math.isqrt(p)+1))
 P=h.P=p;m=(p+1)//2
 target=max(Fraction(e*(m-2*e),p-2*e) for e in range(1,m//3+1))
 h.NUM,h.DEN=target.numerator,target.denominator;h.mass_bound.cache_clear()
 return target

def certify_bounds(M,N,b,k,names,prof):
 from scipy.optimize import linprog
 from scipy.sparse import csr_matrix
 D,L,Q=prof;nd=len(D);n=M.shape[1]
 support=np.r_[(D[:,1]>0).astype(np.int32),np.zeros(n-nd,dtype=np.int32)]
 opt=linprog(-support.astype(float),A_ub=csr_matrix(-N),b_ub=-k,A_eq=csr_matrix(M),b_eq=b,bounds=(0,None),method='highs',options={'time_limit':60})
 assert opt.status==0,'no certified residual bounds'
 supp=int(np.floor(-opt.fun+1e-6));assert 1<=supp<(P-1)//2
 cc=h.certify(M,np.vstack([N,support]),b,np.r_[k,supp+1],names+['support_at_least'],prof)
 assert cc is not None,'support certificate discovery failed'
 lo=0;hi=int(max(D[:,1]));best=None
 while lo<hi:
  r=(lo+hi+1)//2;mask=np.r_[D[:,1]<=r,np.ones(n-nd,dtype=bool)]
  mc=h.certify(M[:,mask],N[:,mask],b,k,names,(D[D[:,1]<=r],L,Q))
  if mc is not None:
   h.exact_check(M[:,mask],N[:,mask],b,k,mc);lo=r;best=mc
  else:hi=r-1
 if best is None:
  mask=np.r_[D[:,1]<=lo,np.ones(n-nd,dtype=bool)]
  best=h.certify(M[:,mask],N[:,mask],b,k,names,(D[D[:,1]<=lo],L,Q))
 assert best is not None,'correlation certificate discovery failed'
 return {'support':supp,'support_cert':cc,'mr':lo+1,'correlation_cert':best}

def check_bounds(row,M,N,b,k,prof,data):
 D,L,Q=prof;nd=len(D);n=M.shape[1];supp,mr=data['support'],data['mr']
 assert type(supp)==type(mr)==int and 1<=supp<(P-1)//2 and 1<=mr<row[1]
 support=np.r_[(D[:,1]>0).astype(np.int32),np.zeros(n-nd,dtype=np.int32)]
 h.exact_check(M,np.vstack([N,support]),b,np.r_[k,supp+1],data['support_cert'])
 mask=np.r_[D[:,1]<mr,np.ones(n-nd,dtype=bool)]
 h.exact_check(M[:,mask],N[:,mask],b,k,data['correlation_cert'])

def one(args):
 row,proper,old=args;M,N,b,k,names,prof=h.model(row,proper,True)
 if not len(prof[0]):
  assert old in (None,'empty');return h.key(row,proper),'empty'
 if old is None:
  cc=h.certify(M,N,b,k,names,prof)
  if cc is not None:data={'cert':cc}
  else:
   assert proper,(row,'full-support certificate discovery failed')
   data=certify_bounds(M,N,b,k,names,prof)
 else:data=old
 assert isinstance(data,dict)
 if 'cert' in data:h.exact_check(M,N,b,k,data['cert'])
 else:
  assert proper
  check_bounds(row,M,N,b,k,prof,data)
 return h.key(row,proper),data

def run_search(res,target):
 inp=''.join(' '.join(map(str,[i,*row,2*data['support']+1,data['mr']]))+'\n' for i,(row,data) in enumerate(res))
 with tempfile.TemporaryDirectory() as td:
  binary=Path(td)/'search';subprocess.run(['g++','-std=c++17','-O3',f'-DPVAL={P}',str(HERE/'prime-histogram-search113.cpp'),'-o',str(binary)],check=True)
  out=subprocess.run([str(binary)],input=inp,text=True,capture_output=True,check=True).stdout
 print(out,end='');done=[x for x in out.splitlines() if x.startswith('DONE ')];w=[x for x in out.splitlines() if x.startswith('WITNESS ')]
 assert len(done)==len(res) and {int(x.split()[1]) for x in done}==set(range(len(res)))
 assert sum(int(x.split('solutions=')[1].split()[0]) for x in done)==len(w)
 m=(P+1)//2;want=set()
 for e in range(1,m//3+1):
  b=m-2*e
  if Fraction(b*e,P-2*e)==target:want.add(canon(tuple(range(b)),tuple(range(m-e-1,m))))
 got=set()
 for x in w:
  i=int(x.split()[1]);row=res[i][0]
  B=tuple(map(int,x.split(' B={')[1].split('}')[0].split(',')));C=tuple(map(int,x.split(' C={')[1].split('}')[0].split(',')));S=set(map(int,x.split(' S={')[1].split('}')[0].split(',')))
  assert len(B)==len(set(B))==row[0] and len(C)==len(set(C))==row[1] and not set(B)&set(C)
  actual={(a+b)%P for a in B+C for b in B};assert actual==S and len(S)==row[2]
  d=min(sum((x+y)%P not in S for y in C if y!=x) for x in C)
  assert d>=row[3] and Fraction(len(B)*d,len(S))==target,(B,C,d,S)
  got.add(canon(B,C))
 assert got==want,(got,want)
 print('PASS',P,target,'affine equality orbits',len(got),flush=True)

def canon(B,C):
 # Simultaneous affine orbits, with a member of C translated to zero.
 return min((tuple(sorted((a*(b-c))%P for b in B)),tuple(sorted((a*(x-c))%P for x in C))) for a in range(1,P) for c in C)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('prime',type=int);g=ap.add_mutually_exclusive_group(required=True);g.add_argument('--generate',type=Path);g.add_argument('--verify',type=Path);ap.add_argument('--jobs',type=int,default=1);args=ap.parse_args()
 target=init(args.prime);rr=list(h.simple_rows());old=json.loads(args.verify.read_text()) if args.verify else None
 keys={h.key(r,p) for r in rr for p in (True,False)}
 if old is not None:assert set(old)==keys
 jobs=[(r,p,None if old is None else old[h.key(r,p)]) for r in rr for p in (True,False)]
 result={}
 with Pool(args.jobs) as pool:
  for i,(k,v) in enumerate(pool.imap_unordered(one,jobs,chunksize=1)):
   assert k not in result;result[k]=v
   if (i+1)%200==0:print('checked',i+1,flush=True)
 assert set(result)==keys
 empty=sum(v=='empty' for v in result.values());res=[(r,result[h.key(r,True)]) for r in rr if isinstance(result[h.key(r,True)],dict) and 'support' in result[h.key(r,True)]]
 print('PROFILES',P,len(rr),len(keys),empty,len(keys)-empty-len(res),len(res),flush=True)
 if args.generate:args.generate.write_text(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n')
 run_search(res,target)
if __name__=='__main__':main()
