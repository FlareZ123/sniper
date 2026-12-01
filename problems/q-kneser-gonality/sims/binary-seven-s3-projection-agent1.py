#!/usr/bin/env python3
"""Exhaustive b=2,4 projected-cell normalization and exact local checker."""
from collections import Counter
from itertools import product, permutations
from pathlib import Path
import os
import re
import subprocess
import tempfile

U = [t+8*a for t in range(2,8) for a in range(2)]
idx = {u:i for i,u in enumerate(U)}
def lin(v,b):
    return (b[0] if v&1 else 0)^(b[1] if v&2 else 0)^(b[2] if v&4 else 0)
perms=[]
for b1 in range(2,8):
    for b2 in range(2,8):
        b=(1,b1,b2)
        if len({lin(t,b) for t in range(8)})<8: continue
        for shift,ell,c in product(range(2),range(8),range(2)):
            perms.append([idx[lin(u&7,b)^shift^((((u>>3)^((ell&u).bit_count()&1)^c)&1)<<3)] for u in U])
assert len(perms)==768 and len({tuple(p) for p in perms})==768
def mixed(mask):
    return sum(((mask>>(2*i))^(mask>>(2*i+1)))&1 for i in range(6))
def transform(mask,p):
    return sum(((mask>>i)&1)<<p[i] for i in range(12))
seen=set()
reps=[]
for m in range(4096):
    if mixed(m) not in [2,4] or m in seen: continue
    orb={transform(m,p)^s for p in perms for s in [0,4095]}
    assert all(mixed(x)==mixed(m) for x in orb)
    seen|=orb
    reps.append((m,len(orb),mixed(m)))
assert seen=={m for m in range(4096) if mixed(m) in (2,4)}
assert len(seen)==1920 and len(reps)==15
configs=[]
for m,orb,b in reps:
    free=[]
    for s in range(2):
        ix=[i for i in range(12) if (m>>i)&1==s]
        basis={}
        pivot=[]
        for i in ix:
            v=1|(U[i]<<1)
            while v:
                j=v.bit_length()-1
                if j in basis:v^=basis[j]
                else:
                    basis[j]=v
                    pivot.append(i)
                    break
        free.extend(i for i in ix if i not in pivot)
    print(m,orb,b,'free',len(free),'configs',4**len(free))
    for a in product(range(4),repeat=len(free)):
        off=[0]*12
        for i,x in zip(free,a):off[i]=x
        configs.append((m,tuple(off)))
assert len(configs)==3024 and len(set(configs))==3024
source=Path(__file__).with_suffix('.cpp')
with tempfile.TemporaryDirectory() as d:
    p=Path(d)
    f=p/'configs.txt'
    f.write_text(''.join(str(m)+' '+' '.join(map(str,o))+'\n' for m,o in configs))
    exe=p/'local'
    subprocess.run([os.environ.get('CXX','g++'),'-O3','-std=c++17',str(source),'-o',str(exe)],check=True)
    run=subprocess.run([str(exe),str(f)],check=True,stdout=subprocess.PIPE,text=True)
stats=Counter()
excluded=Counter()
rows=[]
pairs=0
four=0
six=0
nine=0
universal=Counter()
residual=Counter()
by=Counter()
for l in run.stdout.splitlines():
    m=re.fullmatch(r'(\d+):([0-3]{12}) u=(\d+),(\d+) shapes=(\d+),(\d+),(\d+),(\d+), union=(\d+) v=([\d,]*) both=([\d,]*) usedboth=([\d,]*)',l)
    assert m,l
    mask,o,u2,u3,s1,s2,s3,s4,nu,v,both,usedboth=m.groups()
    mask=int(mask)
    rows.append((mask,tuple(map(int,o))))
    u2,u3,s1,s2,s3,s4=map(int,(u2,u3,s1,s2,s3,s4))
    vs=[int(k) for k in v.split(',') if k]
    pairs+=u2+u3
    if not u2+u3:
        stats['no kernel']+=1
        continue
    by[mask]+=1
    if not u3 and vs and len(vs)<=3 and all(not x&8 for x in vs) and (len({x>>4&3 for x in vs})==1 or len({x>>6&3 for x in vs})==1):
        assert all((x>>4&3) and (x>>6&3) for x in vs)
        stats['grid excluded']+=1
        excluded[len(vs)]+=1
        continue
    if u2 and not u3 and len(vs) in (4,6,9) and all(not x&8 for x in vs):
        grid=[((x>>4&3)-1,(x>>6&3)-1) for x in vs]
        orb={sum(1<<(3*p[i]+q[j]) for i,j in ([(b,a) for a,b in grid] if t else grid))
             for p in permutations(range(3)) for q in permutations(range(3)) for t in (0,1)}
        assert not(s2+s3+s4)
        if len(vs)==4:
            assert min(orb)==78
            four+=1
        elif len(vs)==6:
            assert min(orb)==63
            six+=1
        else:
            assert min(orb)==511
            nine+=1
    # Universal-direction obstruction, applied only after previous exclusions.
    if u3 or any(x&8 for x in vs):
        bs=[int(k) for k in both.split(',') if k]
        us={int(k) for k in usedboth.split(',') if k}
        good=[x for x in bs if x not in us and (x&7 or x&8 or (x&15==0 and x>>4 in (1,2,3,4,8,12)))]
        if good:
            x=good[0]
            universal['high' if x&7 else 'layer1' if x&8 else 'slope']+=1
        else:
            assert not bs and not(s2+s3+s4)
            residual[mask]+=1
            residual['layer1' if any(x&8 for x in vs) else 'no layer1']+=1
    stats['remain']+=1
    stats['no intersect' if not s2 else 'intersect']+=1
    stats[('layer1' if any(x&8 for x in vs) else 'no layer1','unit only' if not (s2+s3+s4) else 'other')]+=1
assert rows==configs
assert pairs==4593744
assert by==dict(zip((5,17,23,53,85,86,95,119,275,277,311,343,821,853,854),(1012,1024,64,64,240,64,256,64,64,64,16,16,16,16,15)))
assert excluded=={2:36,3:45}
assert universal=={'high':2005,'slope':105,'layer1':16}
assert residual=={23:58,53:30,86:30,275:64,277:64,'layer1':152,'no layer1':94}
print('Universal-direction exclusions:',universal,'Residual:',residual)
assert four==108 and six==330 and nine==104
print('Nine-direction survivors excluded by coupled Schur-affine certificate:',nine)
print('Six-direction survivors excluded by the separate rectangular cover certificate:',six)
print('Four-direction survivors excluded by the separate rank certificate:',four)
assert stats=={'no kernel':29,'grid excluded':81,'remain':2914,'no intersect':2530,'intersect':384,('no layer1','unit only'):859,('no layer1','other'):510,('layer1','unit only'):345,('layer1','other'):1200}
print(stats)
print('All exact counts passed.')
