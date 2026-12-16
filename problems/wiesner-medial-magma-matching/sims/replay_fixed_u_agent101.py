#!/usr/bin/env python3
"""Regenerate the five fixed-mixed CNFs and check fresh LRAT proofs in Lean.
Run with Python 3, CaDiCaL 2.1.2 and Lean 4.36.0-rc2 on PATH.
No solver return code alone is treated as a proof.
"""
import argparse, hashlib, subprocess, tempfile
from pathlib import Path

HERE=Path(__file__).resolve().parent
PINS={
 "rank_sat19.py":"ffd12e3bc4f2fe6f1f0cc637d06df17f6bd4f85d",
 "CheckRankLRAT9.lean":"5b35df20fdfb5d457e88c86771504c9face7e35b",
 "pre640_d2_residual_five.txt":"cad66186855d694fdc7caef7d83b7e05ee3ffe9a",
 "fixed_u_sat_agent101.py":"bdddadf8c4fa053b094d57c3a2b66329c308e51f",
}
HASHES=(
 "9cb2d0577661bc7d5c69290cce4157b28ace89cd19fddda87b01a568b737c57d",
 "8b7c380f84bf0f73ac4ada6611e780d2e6cd782f84771ae3d6d94228365e22dc",
 "69923e8c4d838a15dcc626c953615882f3e376b2094973a819bdcf3d53789e8d",
 "0ff3e202e1e63abf0c1bb211f12abdd9619b1bb5d57a0921c29736872ff31879",
 "330c977521a35ec435e7c24246411b250d8bb227a18099b3a7ebf688595ae9f6",
)
def blob(path):
 data=path.read_bytes()
 return hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()
def main():
 p=argparse.ArgumentParser()
 p.add_argument("indices",nargs="*",type=int,default=list(range(5)))
 p.add_argument("--seconds",type=int,default=600)
 a=p.parse_args()
 if not a.indices or len(set(a.indices))!=len(a.indices) or any(i not in range(5) for i in a.indices):
  raise ValueError("use distinct indices in 0..4")
 for name,expected in PINS.items():
  if blob(HERE/name)!=expected:raise RuntimeError("input pin mismatch: "+name)
 with tempfile.TemporaryDirectory() as td:
  for i in a.indices:
   cnf=Path(td)/f"case{i}.cnf";proof=Path(td)/f"case{i}.lrat"
   subprocess.run(["python3",str(HERE/"fixed_u_sat_agent101.py"),str(HERE/"pre640_d2_residual_five.txt"),str(i),str(cnf)],check=True)
   actual=hashlib.sha256(cnf.read_bytes()).hexdigest()
   if actual!=HASHES[i]:raise RuntimeError(f"CNF hash mismatch {i}: {actual}")
   result=subprocess.run(["cadical","--lrat","--no-binary","-t",str(a.seconds),str(cnf),str(proof)])
   if result.returncode!=20:raise RuntimeError(f"not UNSAT {i}: {result.returncode}")
   subprocess.run(["lean","--run",str(HERE/"CheckRankLRAT9.lean"),str(cnf),str(proof)],check=True)
   print(f"VERIFIED {i} {actual}",flush=True)
   cnf.unlink();proof.unlink()
if __name__=="__main__":main()
