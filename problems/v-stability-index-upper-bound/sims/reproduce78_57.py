"""Reproduce the exact E=7,8 sieve and cap-profile certification.
Run in the sims directory, with C++17 compiler g++ and Python 3.
"""
import pathlib, subprocess, tempfile, re, collections
from itertools import product
def run(args, **kw):
 return subprocess.run(list(map(str,args)),check=True,text=True,capture_output=True,**kw)
with tempfile.TemporaryDirectory() as T:
 bins={}
 for stem in ('rank3_gcd57','moddiff_dep_rank57','align_dep57','lattice_align57','profile78_57'):
  path=pathlib.Path(T)/stem
  run(['g++','-std=c++17','-O3',stem+'.cpp','-o',path])
  bins[stem]=path
 raw=''
 for n,E in product((5,6),(7,8)):
  res=run([bins['rank3_gcd57'],n,E]);raw+=res.stdout;print(res.stderr.strip(),flush=True)
 print(run(['python3','planar78_57.py'],input=raw).stdout)
 all_candidates=set()
 for E in (7,8):
  cases=[]
  for p,hi in ((2,2*(E+1)),(3,23*(E+2)//22),(5,6),(7,5)):
   res=run([bins['moddiff_dep_rank57'],E,p,5,hi])
   for line in res.stdout.splitlines():
    print(line,flush=True)
    n=int(re.search(r'n=(\d+)',line)[1])
    ds=line.split(' d=')[1].strip().strip(',')
    if ds:cases.extend((n,int(d),p) for d in ds.split(','))
  assert len(cases)=={7:54,8:83}[E]
  visits=[]
  for n,d,p in cases:
   cmd=[bins['align_dep57'],n,d,E,p] if d<=18 else [bins['lattice_align57'],n,E,p,d]
   q=run(cmd);print(q.stderr.strip(),flush=True)
   visits.extend(q.stdout.splitlines())
  assert len(visits)=={7:39,8:471}[E]
  all_candidates.update(visits)
 assert len(all_candidates)==482
 q=run([bins['profile78_57'],8],input='\n'.join(sorted(all_candidates))+'\n')
 lines=q.stdout.splitlines()
 print(q.stdout,q.stderr,sep='')
 assert collections.Counter(x.split()[-1] for x in lines)=={'PASS':475,'prior':1}
