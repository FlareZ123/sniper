#!/usr/bin/env python3
"""Full exact row-partition replay for the last degree-six/core-ten cases."""
import itertools
import pathlib
import subprocess
import tempfile
from verify6 import Oracle, B, L, dot

HERE=pathlib.Path(__file__).resolve().parent

def profiles(k):
    def c(n):
        return [tuple(reversed(p)) for p in itertools.combinations_with_replacement(range(10),n)]
    return c(7) if k==7 else [a+b for a in c(5) for b in c(2)]

def run():
    with tempfile.TemporaryDirectory() as td:
        d=pathlib.Path(td)
        for name,src in [('oracle','degree6.cpp'),('joint','joint7_replay.cpp')]:
            subprocess.run(['g++','-O3','-std=c++17',str(HERE/src),'-o',str(d/name)],check=True)
        O=Oracle(str(d/'oracle'))
        for k,np in [(7,11440),(8,110110)]:
            ds=[tuple(map(int,l.split())) for l in (HERE/f'joint{k}_directions.txt').read_text().splitlines() if l.strip()]
            assert len(ds)==len(set(ds)) and all(len(w)==4 and max(map(abs,w))<=10**7 and any(w) for w in ds)
            ps=profiles(k);assert len(ps)==np==len(set(ps))
            path=d/f'joint{k}.txt'
            with path.open('w') as f:
                print(k,len(ds),np,file=f)
                for w in ds:
                    base=L*dot(w,B(0,10))+9*O(10,w,D=6,cap=4,exact=1)
                    print(*w,base,file=f)
                for p in ps:print(*p,file=f)
            summary=[]
            p=subprocess.Popen([str(d/'joint'),str(path),'0',str(np),'48','0'],stdout=subprocess.PIPE,text=True)
            for l in p.stdout:
                if l.startswith('TOTAL '):summary.append(l.split());print(l,end='',flush=True)
                assert not l.startswith('LIVE '),l
            assert p.wait()==0 and len(summary)==1
            a=summary[0]
            assert a[:5]==['TOTAL','0',str(np),'closed',str(np)] and a[7:11]==['leaves','0','caps','0'],a
        O.close()
        print('EXACT PASS: 121550 profiles; no complete live assignments or caps; ordinary-root oracle nodes',O.nodes)

if __name__=='__main__':run()
