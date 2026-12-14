#!/usr/bin/env python3
"""Enumerate all finite abelian isomorphism types in the stated order window.

Run the exact C++ target filter only for noncyclic types not already removed
by the stated analytic bounds. This script makes no occupation-search claim.
"""
import argparse
import itertools
import json
from pathlib import Path
import subprocess

def partitions(n,lo=1):
    if not n:
        yield ()
    for first in range(lo,n+1):
        for tail in partitions(n-first,first):
            yield (first,)+tail

def factors(n):
    out=[];p=2
    while p*p<=n:
        e=0
        while n%p==0:n//=p;e+=1
        if e:out.append((p,e))
        p+=1
    if n>1:out.append((n,1))
    return out

def types(n):
    fac=factors(n)
    for parts in itertools.product(*(list(partitions(e)) for _,e in fac)):
        rank=max(map(len,parts));mods=[1]*rank
        for (p,_),part in zip(fac,parts):
            padded=(0,)*(rank-len(part))+part
            for i,e in enumerate(padded):mods[i]*=p**e
        assert all(mods[i+1]%mods[i]==0 for i in range(len(mods)-1))
        yield mods

def analytic_reason(n,mods):
    if n<121:return 'signed-packing-121'
    if len(mods)==1:return 'cyclic-census-separate'
    rank2=sum(m%2==0 for m in mods)
    if rank2 and n<128:return 'even-collision-128'
    if rank2==3 and n<160:return 'rank3-collision-160'
    if rank2>=4 and n<19*(2**rank2):return 'high-rank-collision-bound'
    if mods[-1]==5:return 'exponent5-mass4-reduction'
    return None

def main():
    p=argparse.ArgumentParser();p.add_argument('--lo',type=int,default=121);p.add_argument('--hi',type=int,default=148)
    p.add_argument('--binary',type=Path,default=Path(__file__).with_name('abelian_targets129'))
    p.add_argument('--out',type=Path,default=Path(__file__).with_name('abelian_census129'))
    args=p.parse_args();args.out.mkdir(parents=True,exist_ok=True)
    records=[]
    for n in range(args.lo,args.hi+1):
        for mods in types(n):
            reason=analytic_reason(n,mods)
            row={'n':n,'mods':mods,'analytic_reason':reason}
            if reason is None:
                target=args.out/('targets_'+'_'.join(map(str,mods))+'.jsonl')
                result=subprocess.run([str(args.binary.resolve()),','.join(map(str,mods)),str(target)],text=True,capture_output=True,check=True)
                row.update(json.loads(result.stdout));row['candidate_file']=target.name
            records.append(row);print(json.dumps(row,sort_keys=True),flush=True)
    (args.out/'manifest.json').write_text(json.dumps(records,indent=2)+'\n')

if __name__=='__main__':main()
