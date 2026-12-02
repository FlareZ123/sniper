#!/usr/bin/env python3
"""All-order 2f+2 >= n certificate for zero forcing number <=2.
Imports the prior Agent49 exact fort/subfort automaton; uses only ZF2 grammar.
"""
from pathlib import Path
import importlib.util, sys
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('base', HERE/'pathwidth-two-agent49.py')
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
import subprocess,tempfile

def export(c,path):
    with open(path,'w') as f:
        def line(a):f.write(' '.join(map(str,a))+'\n')
        line([c.K,len(c.ops),len(c.B),len(c.vi)])
        line(c.perm);line(c.a)
        for ts in c.mt:
            for t in ts:line([len(t),*t])
        for b in c.B:line(b)
        for v in c.vi:line(v)

def main():
    c=base.Certificate(base.ZF2)
    print('automaton',c.stats,'backward',c.backward_certificate(),flush=True)
    assert c.stats==(611,269,99,30)
    assert c.backstats==(42,169,4)
    visits=c.brute_check(6)
    assert visits==682
    print('direct count checks',visits,flush=True)
    with tempfile.TemporaryDirectory() as d:
        p=Path(d)/'input';e=Path(d)/'verifier';export(c,p)
        subprocess.run(['g++','-O3','-std=c++17',str(HERE/'strong_zf2_agent26.cpp'),'-o',str(e)],check=True)
        subprocess.run([str(e),str(p),sys.argv[1] if len(sys.argv)>1 else '30'],check=True)
if __name__=='__main__':main()
