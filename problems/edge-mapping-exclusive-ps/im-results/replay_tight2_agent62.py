#!/usr/bin/env python3
"""Replay 15 generic and 62 fixed-pattern LRAT refutations (fail closed)."""
import argparse, hashlib, subprocess, tempfile
from pathlib import Path
from itertools import combinations
from oddstar_tight2_agent62 import make, cases
from oddstar_pairpatterns_agent62 import patterns, instantiate

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--solver',default='cadical')
    p.add_argument('--checker',required=True)
    p.add_argument('--only',default='')
    args=p.parse_args()
    checker=str(Path(args.checker).resolve())
    hard={(3,'B',0,1),(3,'B',13,14)}
    counts=[0,0]
    with tempfile.TemporaryDirectory(prefix='oddstar62-') as tmp:
        tmp=Path(tmp)
        def run(name,C,binary):
            if args.only and args.only!=name:return
            f=tmp/'case.cnf';pr=tmp/'case.lrat'
            C.write(f)
            sha=hashlib.sha256(f.read_bytes()).hexdigest()
            cmd=[args.solver,'--lrat','--quiet']
            if not binary:cmd.append('--no-binary')
            res=subprocess.run(cmd+[str(f),str(pr)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            if res.returncode!=20:raise RuntimeError((name,res.returncode,res.stdout))
            res=subprocess.run([checker,str(f),str(pr)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            if res.returncode or 'LRAT=true' not in res.stdout:raise RuntimeError((name,res.returncode,res.stdout))
            print(name,len(C.names),len(C.cl),sha,res.stdout.strip(),flush=True)
            counts[int(binary)]+=1
            f.unlink();pr.unlink()
        for g in (1,3):
            for bt in ('R','B'):
                for a,c in cases(g,bt):
                    name=f'{g}_{bt}_{a}_{c}'
                    if (g,bt,a,c) not in hard:
                        if not args.only or args.only==name:run(name,make(g,bt,a,c,strong=False),False)
                        continue
                    if args.only and not args.only.startswith(name+'_p'):continue
                    C=make(g,bt,a,c,strong=True)
                    n=8+5*g;b=0 if bt=='R' else 8
                    pv={ij:C.names[('pair',*ij)] for ij in combinations([i for i in range(n) if i!=b],2)}
                    base=len(C.cl)
                    for i,pat in enumerate(patterns(g,bt,a,c)):
                        edges=instantiate(g,bt,a,c,pat)
                        for ij,var in pv.items():C.add(var if ij in edges else -var)
                        run(f'{name}_p{i:03}',C,True)
                        del C.cl[base:]
    if not args.only:assert counts==[15,62],counts
    else:assert sum(counts)==1,counts
    print('VERIFIED',counts,flush=True)

if __name__=='__main__':main()
