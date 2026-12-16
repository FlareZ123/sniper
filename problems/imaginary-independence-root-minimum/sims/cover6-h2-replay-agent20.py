#!/usr/bin/env python3
"""Rebuild the all-orders h=2 six-cover certificate. Run from any directory."""
import argparse
import concurrent.futures
import importlib.util
import pathlib
import subprocess
import tempfile

HERE=pathlib.Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('cover6',HERE/'cover6-residue-agent20.py')
cover6=importlib.util.module_from_spec(spec);spec.loader.exec_module(cover6)

def main():
    p=argparse.ArgumentParser();p.add_argument('--jobs',type=int,default=1);args=p.parse_args();assert args.jobs>=1
    with tempfile.TemporaryDirectory() as td:
        d=pathlib.Path(td)
        g=cover6.projection_table(2);t=cover6.interval_table(g)
        nodes,ds=cover6.degrees(2,t);assert len(ds)==5903
        print('degree boxes',nodes,'tuples',len(ds),flush=True)
        (d/'degrees').write_text(''.join(' '.join(map(str,row))+'\n' for row in ds))
        with (d/'projections').open('w') as f:
            print(len(cover6.DIRS),cover6.D,file=f)
            for u,v in cover6.DIRS: print(u,v,file=f)
            for j in range(len(cover6.DIRS)):
                for s in range(1,7):print(*map(int,g[j,s]),file=f)
        for name,src in [('filter','cover6-h2-filter-agent20.cpp'),('incidence','cover6-h2-incidence-agent20.cpp')]:
            subprocess.run(['g++','-std=c++17','-O3',str(HERE/src),'-o',str(d/name)],check=True)
        with (d/'keys').open('w') as f:
            subprocess.run([str(d/'filter'),str(d/'degrees'),str(d/'projections')],stdout=f,check=True)
        keys=(d/'keys').read_text().splitlines();assert len(keys)==1530
        bounds=[(0,400),(400,800),(800,1200),(1200,1530)]
        def run(ab):
            a,b=ab
            out=subprocess.run([str(d/'incidence'),str(d/'keys'),str(a),str(b)],capture_output=True,text=True,check=True)
            last=out.stderr.splitlines()[-1];assert last.startswith(f'PASS keys {b-a} '),last
            return last
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as ex:
            for ab,last in zip(bounds,ex.map(run,bounds)):print(ab,last,flush=True)
        print('PASS: no graph of cover number six has root i/sqrt(2)')
if __name__=='__main__': main()
