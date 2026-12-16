"""Replay all 32 graph-level h=17 and h=19,m=3 refutations."""
import argparse,hashlib,subprocess as sp,sys,tempfile
from pathlib import Path
from sparse_model import Sparse as Exact
from rank_sparse import Sparse as Rank
here=Path(__file__).resolve().parent
prior=here.parent/'odd-matching-switch-agent3'
sys.path.insert(0,str(prior))
from decode import records
parser=argparse.ArgumentParser()
parser.add_argument('--h',type=int,choices=(17,19))
parser.add_argument('--seconds',type=int,default=600)
args=parser.parse_args()
_,opens=records(3,prior/'compact-m3.gz')
actual={h:sorted(p for hh,m,p in opens if hh==h and m==3) for h in (17,19)}
expected={
17:['0,0,1,1,4,2','0,0,1,2,4,2','0,0,1,2,5,2','0,0,2,1,3,4','0,0,2,2,4,3','1,0,0,1,4,2','1,0,0,1,5,2','1,0,1,0,4,3','1,0,1,1,3,3','1,0,1,1,3,4','1,0,1,1,4,3','1,0,1,1,4,4','2,0,0,0,2,4','2,0,0,0,3,4','2,0,0,0,4,3','2,0,0,0,4,4'],
19:['0,0,1,2,5,2','0,0,1,2,6,2','0,0,2,1,3,4','0,0,2,2,4,3','0,0,2,2,5,3','1,0,0,1,5,2','1,0,0,1,6,2','1,0,1,1,3,4','1,0,1,1,4,3','1,0,1,1,4,4','1,0,1,1,5,3','2,0,0,0,3,4','2,0,0,0,4,3','2,0,0,0,4,4','2,0,0,0,5,3','2,0,0,0,5,4']}
for h,ps in expected.items():assert actual[h]==[tuple(map(int,p.split(','))) for p in ps]
def sha(p):
 with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
with tempfile.TemporaryDirectory() as d:
 d=Path(d);rup=d/'rup';solvers={}
 for name in ('cdcl','cdcl_min'):
  solvers[name]=d/name
  sp.run(['g++','-O3','-std=c++17',str(here/(name+'.cpp')),'-o',str(solvers[name])],check=True)
 sp.run(['g++','-O3','-std=c++17',str(here.parent/'strict-cut-direct-agent18'/'rup.cpp'),'-o',str(rup)],check=True)
 for h in (17,19):
  if args.h and args.h!=h:continue
  for i,p in enumerate(actual[h]):
   rank=h==19 and i in (5,6,12,13,14,15)
   minimize=rank or (h==17 and i in (5,14)) or (h==19 and i in (7,11))
   mode='cdcl_min' if minimize else 'cdcl'
   M=(Rank if rank else Exact)(h,3,p,near=1,flips=2)
   assert len(M.Sseen)==(632 if h==17 else 1026)
   assert len(M.cutseen)==(66 if h==17 else 91)
   cnf=d/'case.cnf';cert=d/'case.rup';M.F.dimacs(cnf)
   print('CASE',h,i,p,'rank',rank,'producer',mode,'vars',M.F.n,'clauses',len(M.F.finish()),flush=True)
   out=sp.check_output([str(solvers[mode]),str(cnf),str(cert),str(args.seconds),str(2+h*(h-1)//2)],text=True)
   assert out.startswith('RESULT -1 '),out
   print(out,end='',flush=True);sp.run([str(rup),str(cnf),str(cert)],check=True)
   print('SHA256 CNF',sha(cnf),'RUP',sha(cert),flush=True)
  print('ALL 16 CHECKED FOR h=',h,flush=True)
