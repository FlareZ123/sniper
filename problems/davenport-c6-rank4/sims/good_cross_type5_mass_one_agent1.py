#!/usr/bin/env python3
"""All five type-5 mass-one / one-large-good defect placements.

Exact rational branches and every exceptional prime >=7. Initial H-labels
are arbitrary. Requires the adjacent standalone engine
 good_cross_small_good_defects_agent1.py (standard library only).
"""
from good_cross_small_good_defects_agent1 import (
    F, Solver, V, add, const, scale, var, serialize)
from pathlib import Path
import argparse,hashlib,json,time

CASES=((4,1,0),(4,1,1),(8,1,0),(8,0,1),(8,1,1))
EXPECTED=((51,36,(2,3,5,7,11,13)),(12,10,(2,3,5,7,11,13,17)),
          (46,32,(2,3,5,7,11,13)),(31,22,(2,3,5,7,11)),
          (12,10,(2,3,5,7,11,13,17)))

def build_case(index):
 large,a,b=CASES[index];small=tuple(g for g in (4,8,12) if g!=large);h=a+b
 one=const(3,1);u,A,B=[var(3,i) for i in range(3)]
 v=add(one,scale(u,-1))
 C=add(const(3,2*a),scale(u,-2*(a-b)),scale(A,-1),scale(B,-1))
 variants=[]
 for split in (0,1,2):
  groups=[(5,1,A),(5,1,B),(5,1,C),(small[0],2*a+1,u),
          (small[1],2*b+1,v),(large,2*split+1,one)]
  variant=V((4,5,8,12),groups,h+1+split)
  total=tuple(sum(n*f[j] for _,n,f in variant.groups) for j in range(4))
  assert total==const(3,2*variant.target)
  variants.append(variant)
 forbidden=(u,v,add(A,B),add(A,C),add(B,C))
 return tuple(variants),forbidden

def run(index,p=0):
 variants,forbidden=build_case(index)
 if p:
  for v in variants:
   assert 1<=p-v.target<p
   assert max(n for _,n,f in v.groups)<p
   # If the pool has fewer than four positions, its Boolean monomials
   # use at most that many distinct bits; no nonexistent moment is divided.
 s=Solver(variants,forbidden,p,20000)
 assert s.solve() and not s.leaves
 if not p:assert (s.nodes,len(s.certdata),tuple(sorted(s.exceptions)))==EXPECTED[index]
 raw=json.dumps(serialize(s.certdata),separators=(',',':'))
 return {'p':p,'nodes':s.nodes,'duals':len(s.certdata),'leaves':0,
         'exceptional_primes':sorted(s.exceptions),
         'certificate_sha256':hashlib.sha256(raw.encode()).hexdigest()}

def main():
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('--case',type=int,choices=range(5));parser.add_argument('--report',type=Path)
 args=parser.parse_args();started=time.monotonic();reports=[]
 for i in ([args.case] if args.case is not None else range(5)):
  q=run(i)
  result={'case':i,'large_type':CASES[i][0],'small_masses':CASES[i][1:],
          'rational':q,'finite':[run(i,p) for p in q['exceptional_primes'] if p>=7]}
  reports.append(result);print('PASS',json.dumps(result,separators=(',',':')),flush=True)
 here=Path(__file__).resolve().parent
 report={'date_utc':'2026-12-14','result':'all selected type5 mass-one one-large-good defect cases excluded for every prime p>=7',
         'cases':reports,'seconds':round(time.monotonic()-started,3),
         'source_sha256':{name:hashlib.sha256((here/name).read_bytes()).hexdigest() for name in
                          ('good_cross_type5_mass_one_agent1.py','good_cross_small_good_defects_agent1.py')},
         'scope':'Conditional family-B theorem; arbitrary initial H-labels, ordinary nonsingular pair-pool averages. Characteristic five supplied by the existing four-type theorem. No original Davenport count change.'}
 if args.report:args.report.write_text(json.dumps(report,indent=2)+'\n')
 return report
if __name__=='__main__':main()
