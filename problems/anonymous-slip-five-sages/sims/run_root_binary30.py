#!/usr/bin/env python3
"""Generate and replay LRAT certificates for every high-pack residual case."""
import sys, subprocess, hashlib, re, tempfile, pathlib, os
from root_binary30 import cases,cnf

def digest(p):return hashlib.sha256(pathlib.Path(p).read_bytes()).hexdigest()
def main():
 src,lo,hi,solver,checker=sys.argv[1:6];lo,hi=int(lo),int(hi);cs=list(cases(src));assert 0<=lo<=hi<=len(cs)
 timeout=int(sys.argv[6]) if len(sys.argv)>6 else 120
 with tempfile.TemporaryDirectory(prefix='high-binary-') as tmp:
  a,b=pathlib.Path(tmp)/'case.cnf',pathlib.Path(tmp)/'case.lrat'
  for i in range(lo,hi):
   if b.exists():b.unlink()
   nv,nc=cnf(cs[i],a);ch=digest(a)
   try:r=subprocess.run([solver,'--quiet','--lrat','--binary',str(a),str(b)],capture_output=True,text=True,timeout=timeout)
   except subprocess.TimeoutExpired:print(i,'UNKNOWN_TIMEOUT',nv,nc,ch,flush=True);continue
   if r.returncode!=20:
    print(i,'SAT' if r.returncode==10 else 'SOLVER_ERROR',r.returncode,nv,nc,ch,flush=True)
    pathlib.Path(f'case-{i}.cnf').write_bytes(a.read_bytes());pathlib.Path(f'case-{i}.out').write_text(r.stdout+r.stderr);continue
   ph=digest(b)
   try:q=subprocess.run([checker,str(a),str(b)],capture_output=True,text=True,timeout=timeout)
   except subprocess.TimeoutExpired:print(i,'UNKNOWN_CHECK_TIMEOUT',nv,nc,ch,ph,flush=True);continue
   m=re.search(r'PASS streaming, at most (\d+) actions',q.stdout)
   if q.returncode or not m:print(i,'CHECK_ERROR',q.returncode,nv,nc,ch,ph,q.stderr.strip(),flush=True);continue
   print(i,'UNSAT_CHECKED',nv,nc,ch,ph,m.group(1),flush=True)
if __name__=='__main__':main()
