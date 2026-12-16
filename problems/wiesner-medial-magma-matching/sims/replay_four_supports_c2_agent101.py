#!/usr/bin/env python3
"""Replay the complete four-support C=2 D1 slice, with inherited D3 coverage.
Only new D1 CNFs are solved by default. Optional --d3 replays the prior
D3 joint projection directly on the same complete bounded D3 input.
"""
from pathlib import Path
from collections import Counter
import argparse, base64, gzip, hashlib, itertools as it, json, os, re, subprocess, tempfile
from c2_patterns_agent101 import patterns, check
from fixed_u_sat_general_agent101 import encode

HERE=Path(__file__).resolve().parent
S={
 322:(17,6,12,24,50,164,84,203),
 327:(17,6,12,40,148,50,100,203),
 354:(17,18,36,136,176,42,88,199),
 356:(17,6,132,40,28,176,100,203)}
PINS={
 "c2_patterns_agent101.py":"5ea2a2bd4e0ade0bd4ae548abc2a1289b7c9d083",
 "fixed_u_sat_general_agent101.py":"c0b077aadbb27763b23ea4f7bceea9e83ec04af7",
 "rank_sat19.py":"ffd12e3bc4f2fe6f1f0cc637d06df17f6bd4f85d",
 "CheckRankLRAT9.lean":"5b35df20fdfb5d457e88c86771504c9face7e35b",
 "d1_certificate_ledger_agent101.txt":"e4f04cd133ebb9c1b7611238b46cfa04c6a0c0bf",
 "c2_completed_prefix_agent101.json":"b6f7f81844ed07660b620125b6df71789fc6ef15",
 "c2_forest_joint_bound_agent101.cpp":"397b3a4f9ffb1e9d45553fbd9ac0ef6eca55b679",
 "c2_default_bound_agent101.cpp":"e0735b8f29acae1c302c6148db93938260675e6f"
}
def sha(b):return hashlib.sha256(b).hexdigest()
def blob(b):return hashlib.sha1(f"blob {len(b)}\0".encode()+b).hexdigest()
def req(v,msg):
 if not v:raise RuntimeError(msg)
def generate():
 data={d:[] for d in (1,2,3)}
 for i,s in S.items():
  for u in sorted(patterns(s)):
   check(s,u);d=u.count((1,)*8);data[d].append((i,s,list(u)))
 return data
def raw(data):
 return ''.join(' '.join(map(str,(i,*s,*it.chain.from_iterable(u))))+'\n' for i,s,u in data).encode()
def main():
 p=argparse.ArgumentParser();p.add_argument("--d3",action="store_true");p.add_argument("--generate-only",action="store_true");p.add_argument("--seconds",type=int,default=300);a=p.parse_args()
 for f,v in PINS.items():req(blob((HERE/f).read_bytes())==v,"source pin "+f)
 data=generate()
 req([len(data[d])for d in (1,2,3)]==[76,1275,6829],"slice counts")
 req(sha(raw(data[1]))=="042475f6a4a667f1458646ec5a94d15033c959f2f596b2f8cc3c7ddd9616fd66","D1 bytes")
 req(sha(raw(data[3]))=="26de6d668ebebcec243dced8d53177a5e9762bc03b3d8681c05e7cd11a6e97c2","D3 bytes")
 prefix=json.loads((HERE/"c2_completed_prefix_agent101.json").read_text())
 req(prefix["input_census_sha256"]=="96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81","census pin")
 st=prefix["stages"]["joint_d3"];records=gzip.decompress(base64.b64decode(st["gzip_base64"]))
 req(sha(records)==st["record_sha256"]=="53db96ccad78912655c7ec5130356bc2a044b089dc0a8db3ad39da76297420f5","D3 survivor bytes")
 rows=records.splitlines();req(len(rows)==501==st["survivor_records"],"D3 record count")
 req(st["support_index_exclusive"]==845 and prefix["known_excluded_supports_omitted"]=="0..639 except322,327,354,356","D3 scope")
 req(not any(int(l.split()[0])in S for l in rows),"unexpected D3 residual")
 for d in (1,2,3):print("D",d,dict(Counter(i for i,s,u in data[d])),flush=True)
 if a.generate_only:return
 ledger=(HERE/"d1_certificate_ledger_agent101.txt").read_text().splitlines()[1:]
 req(len(ledger)==len(data[1]),"ledger coverage")
 with tempfile.TemporaryDirectory() as td:
  td=Path(td)
  if a.d3:
   exe=td/"joint";subprocess.run(["g++","-O3","-std=c++17",str(HERE/"c2_forest_joint_bound_agent101.cpp"),"-o",str(exe)],check=True)
   q=subprocess.run([str(exe)],input=raw(data[3]),capture_output=True,check=True)
   req(not q.stdout.strip() and b"DEFAULTS 3 tested 6829 survivors 0" in q.stderr,"D3 direct replay")
   print("Inherited D3 projection reproduced",flush=True)
  hashes=[]
  for j,((i,s,u),line)in enumerate(zip(data[1],ledger)):
   jj,ii,n,m,actions,v=line.split();req((j,i)==(int(jj),int(ii)),"ledger order")
   cnf=td/"case.cnf";lrat=td/"case.lrat";c=encode(s,u);c.write(cnf)
   req((c.n,len(c.clauses),sha(cnf.read_bytes()))==(int(n),int(m),v),"CNF mismatch")
   hashes.append(v+"\n")
   q=subprocess.run([os.environ.get("CADICAL","cadical"),"--lrat","--no-binary","--checkproof=2","-t",str(a.seconds),str(cnf),str(lrat)],stdout=subprocess.DEVNULL,timeout=a.seconds+30)
   req(q.returncode==20,"solver did not certify UNSAT")
   q=subprocess.run([os.environ.get("LEAN","lean"),"--run",str(HERE/"CheckRankLRAT9.lean"),str(cnf),str(lrat)],capture_output=True,text=True,check=True)
   req(re.search(r"LRAT check PASS: "+m+r" clauses, \d+ proof actions",q.stdout),"checker did not accept")
   lrat.unlink();cnf.unlink();print("PASS",j,i,flush=True)
  req(sha(''.join(hashes).encode())=="1575aa9f955babb6fdc47873193142aef84fbf57a49844dbc9f0a3cc711f7e4b","CNF ordered digest")
 print("D1 ALL 76 LRAT CHECKS PASS",flush=True)
if __name__=="__main__":main()
