#!/usr/bin/env python3
"""Independent exhaustive literal-queue oracle for the cyclic grouped board."""
import argparse
import itertools
import math
import re
import struct
import subprocess
import tempfile
from fractions import Fraction
from pathlib import Path

CAP=65520

def records(text):
    return [dict((k,int(v)) for k,v in re.findall(r'(\w+)=(-?\d+)',l)) for l in text.splitlines()]

def check(exe,caps,t,sign,horizon):
    n=sum(caps)
    label=tuple(j for j,c in enumerate(caps) for _ in range(c))
    def project(q): return tuple(label[i] for i in q)
    rows=[]
    for p in range(t+1):
        data=[]
        for q in itertools.permutations(range(n),p):
            outputs=[]
            for preference in range(n):
                available=[i for i in range(preference+1) if i not in q]
                if available:
                    r=(q[1:] if p==t else q)+(max(available),)
                    outputs.append(project(r))
            data.append((project(q),outputs))
        rows.append(data)
    def apply(f,p):
        out={}
        for q,outputs in rows[p]:
            x=sum(f[r] for r in outputs)
            if q in out: out[q]=(min if sign>0 else max)(out[q],x)
            else: out[q]=x
        return out
    def prefix(f):
        for p in range(t-1,-1,-1): f=apply(f,p)
        return f[()]
    f={q:CAP for q,_ in rows[t]}
    old=f.copy(); scale=1
    with tempfile.TemporaryDirectory() as tmp:
        snapshot=Path(tmp)/'snapshot.bin'
        proc=subprocess.run([exe,str(t),str(horizon),str(sign),'1',str(snapshot),*map(str,caps)],text=True,capture_output=True,check=True,env={**__import__('os').environ,'OMP_NUM_THREADS':'3'})
        data=records(proc.stdout)
        header=data.pop(0)
        assert header['state']==len(f) and header['tails']==len(set(q for q,_ in rows[t-1]))
        assert data.pop(0)==dict(h=0,min=CAP,max=CAP,divisor=1,orientation=0,prefix=prefix(f))
        for h in range(1,horizon+1):
            d=max(1,(n*max(f.values())+CAP-1)//CAP);scale*=d
            raw=apply(f,t)
            f={q:(x//d if sign>0 else (x+d-1)//d) for q,x in raw.items()}
            assert data.pop(0)==dict(h=h,min=min(f.values()),max=max(f.values()),divisor=d,orientation=(-h)%t,prefix=prefix(f)),(caps,t,sign,h)
            if h%t==0:
                c=data.pop(0);assert c['cycle']==h and c['scale']==scale
                r=(min if sign>0 else max)(Fraction(f[q],old[q]) for q in f)
                assert Fraction(c['ratio_num'],c['ratio_den'])==r
                old=f.copy();scale=1
        assert not data
        # All entries in the last phase-zero snapshot, not merely extrema.
        values=struct.unpack('<'+'H'*len(old),snapshot.read_bytes())
        assert values==tuple(old[q] for q in sorted(old))
    return sum(len(x) for x in rows)

def compositions(n):
    if n==0: yield ()
    else:
        for i in range(1,n+1):
            for tail in compositions(n-i): yield (i,)+tail

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('exe');p.add_argument('--quick',action='store_true');a=p.parse_args()
    count=literal=0
    for n in range(3,8):
        for caps in compositions(n):
            if n>5 and len(caps) not in (2,3,n): continue
            for t in range(1,min(4,n-1)+1):
                if a.quick and (len(caps)>3 or t==1):continue
                for sgn in (-1,1):
                    literal+=check(a.exe,caps,t,sgn,2*t+1);count+=1
    print('PASS',count,'literal configurations;',literal,'literal queue rows; every phase and signed prefix, cycle ratio, and snapshot entry checked')
