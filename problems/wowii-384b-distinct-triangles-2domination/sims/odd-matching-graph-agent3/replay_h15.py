"""Reproduce the eight h=15,m=3 graph-level exclusions; fail closed."""
import hashlib
from pathlib import Path
import subprocess as sp
import sys
import tempfile
from matching_cnf import Model
here=Path(__file__).resolve().parent
prior=here.parent/'odd-matching-switch-agent3'
sys.path.insert(0,str(prior))
from decode import records
expected=[
 (0,0,1,1,3,2),(0,0,1,1,4,2),(0,0,1,2,4,2),(1,0,0,0,4,2),
 (1,0,0,1,4,2),(1,0,1,1,3,3),(2,0,0,0,2,4),(2,0,0,0,3,4)]
_,opens=records(3,prior/'compact-m3.gz')
actual=sorted(p for h,m,p in opens if h==15 and m==3)
assert actual==expected,actual
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
with tempfile.TemporaryDirectory() as d:
 d=Path(d);cdcl=d/'cdcl';rup=d/'rup'
 sp.run(['g++','-O3','-std=c++17',str(here/'cdcl.cpp'),'-o',str(cdcl)],check=True)
 sp.run(['g++','-O3','-std=c++17',str(here.parent/'strict-cut-direct-agent18'/'rup.cpp'),'-o',str(rup)],check=True)
 for i,p in enumerate(actual):
  M=Model(15,3,p);cnf=d/f'p{i}.cnf';cert=d/f'p{i}.rup';M.F.dimacs(cnf)
  assert len(M.Sseen)==924
  print('PROFILE',p,'vars',M.F.n,'clauses',len(M.F.finish()),flush=True)
  out=sp.check_output([str(cdcl),str(cnf),str(cert),'180','107'],text=True);print(out,end='',flush=True)
  assert out.startswith('RESULT -1 '),out
  sp.run([str(rup),str(cnf),str(cert)],check=True)
  print('SHA256 CNF',sha(cnf),'RUP',sha(cert),flush=True)
 print('ALL EIGHT GRAPH-CNF REFUTATIONS CHECKED')
