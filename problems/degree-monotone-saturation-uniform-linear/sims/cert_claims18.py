#!/usr/bin/env python3
"""Check all 70 consequences in one LRAT refutation of their disjunctive negation."""
from itertools import combinations
from pathlib import Path
import subprocess,sys,hashlib
from joint_closure18 import E4,E5,ENG
p=Path(sys.argv[1]);out=Path(sys.argv[2]);check=Path(__file__).with_name('CheckCut141.lean')
lines=p.read_text().splitlines();_,_,nv,nc=lines[0].split();nc=int(nc);body='\n'.join(lines[1:])+'\n'
offset=(0,E4.n,2*E4.n,2*E4.n+E5.n)
claims=[]
def claim(s,ports,pairs,truth):
    sg=(sum(1<<i for i in ports),tuple(sorted(tuple(sorted(e)) for e in pairs)))
    i=ENG[s].si[sg];claims.append((s,sg,(offset[s]+i+1)*(1 if truth else -1)))
for s in (0,1):
    for pair in combinations(range(4),2):claim(s,range(4),(pair,),True)
    for pair in combinations(range(4),2):claim(s,pair,(),True)
for pair in combinations((0,1,3),2):claim(0,(0,1,3),(pair,),True)
for pair in ((0,2),(1,2)):claim(0,(0,1,2),(pair,),False)
for pair in ((2,3),(3,4)):claim(2,pair,(pair,),False)
for s in (2,3):
    for i,(mask,pairs) in enumerate(ENG[s].sigs):
        if mask.bit_count()!=2*len(pairs):continue
        if s==2 and (mask.bit_count()!=4 or (mask,pairs)==(27,((0,1),(3,4)))):continue
        claims.append((s,(mask,pairs),-(offset[s]+i+1)))
assert len(claims)==70,len(claims)
cnf=out.with_suffix('.cnf');lrat=out.with_suffix('.lrat')
cnf.write_text(f'p cnf {nv} {nc+1}\n'+body+' '.join(str(-x[2]) for x in claims)+' 0\n')
r=subprocess.run(['cadical','-q','--lrat','--no-binary',str(cnf),str(lrat)],capture_output=True,text=True)
assert r.returncode==20,(r.returncode,r.stdout,r.stderr)
subprocess.run(['lean','--run',str(check),str(cnf),str(lrat)],check=True)
print('PASS',len(claims),'simultaneous implications',hashlib.sha256(cnf.read_bytes()).hexdigest())
