#!/usr/bin/env python3
"""Replay enlarged capped204 plane-blocking tests for the mass221 e2 triple rechart."""
from pathlib import Path
import tempfile, hashlib, subprocess, sys
HERE=Path(__file__).resolve().parent
PINS={
'SliceProfiles221Agent9.cpp':'4151c125e0fd964b2216cf63ee5e039ccfad9e9d',
'CoupledSlice221Agent9.cpp':'8ccada2203011724adb6dcea35cbb4c1209ed7d9',
'SliceLightCosts221Agent9.py':'19b3c64a895c879887ca37b8bd5d569bfa21b5da',
'Capped204Heavy74.cpp':'904fcd8c430a01dd6d30d5ac91af4eb59a74cc66'}
def pin(name):
    b=(HERE/name).read_bytes()
    assert hashlib.sha1(f'blob {len(b)}\0'.encode()+b).hexdigest()==PINS[name]
    return b.decode()
def change(s,a,b):
    assert s.count(a)==1,(a,s.count(a))
    return s.replace(a,b)
with tempfile.TemporaryDirectory() as td:
    d=Path(td)
    for name in PINS: (d/name).write_text(pin(name))
    for src,out in [('SliceProfiles221Agent9.cpp','profiles'),('CoupledSlice221Agent9.cpp','couple')]:
        subprocess.run(['g++','-O3','-std=c++17',str(d/src),'-o',str(d/out)],check=True)
    with (d/'unsigned.txt').open('w') as f:
        p=subprocess.run([str(d/'profiles'),'unsigned'],stdout=f,stderr=subprocess.PIPE,text=True,check=True)
        assert 'joins 237797' in p.stderr,p.stderr
    for t,top,h,limit,expected in [(11,10,1,144,539),(12,10,0,167,25),(12,11,0,154,25)]:
        p=subprocess.run([str(d/'couple'),str(d/'unsigned.txt'),str(t),str(top),str(h),str(limit)],check=True,text=True,capture_output=True)
        assert not p.stdout.strip() and p.stderr.strip().endswith(f'FINAL {expected} passed 0'),p.stderr
        print(t,top,h,limit,expected,'PASS')
    p=subprocess.run([sys.executable,str(d/'SliceLightCosts221Agent9.py'),'12'],check=True,text=True,capture_output=True)
    cases={}
    for line in p.stdout.splitlines():
        a=list(map(int,line.split()));t,h=a[:2];z=a[2:2+t];heavy=a[2+t:];light=[i for i in range(t) if i not in heavy]
        cases.setdefault((t,h),[]).append('t '+str(t)+' z '+' '.join(map(str,z))+' light '+' '.join(map(str,light))+' vectors unweighted 1')
    assert {k:len(v) for k,v in cases.items()}=={(9,1):1,(9,2):9,(9,3):35,(10,2):2}
    for (t,h),v in cases.items(): (d/f'pairs{t}-{h}.out').write_text('\n'.join(v)+'\n')
    s=pin('Capped204Heavy74.cpp')
    s=change(s,'capMass=residue?12:14;maxCi=residue==2?13:10+residue','capMass=15;maxCi=22')
    s=change(s,'int totalBudget=10+residue*h+(residue==2);','int totalBudget=22;')
    s=change(s,'assert((residue==0&&tested==56&&surv==1)||(residue==1&&tested==10&&surv==0)||(residue==2&&tested==19&&surv==0));','assert(tested==56&&surv==1);')
    (d/'heavy.cpp').write_text(s)
    subprocess.run(['g++','-O3','-std=c++17',str(d/'heavy.cpp'),'-o',str(d/'heavy')],check=True)
    p=subprocess.run([str(d/'heavy'),'0'],cwd=d,check=True,text=True,capture_output=True)
    assert p.stdout.strip()=='SURV t 9 z 0 1 2 3 4 6 10 11 15 heavy 2:68 minC A 10 split 6\n  heavy 0 mass 68\n   type 0: 102/0\n   type 1: 138/0\n   type 2: 230/0',p.stdout
    print(p.stdout,end='')
    print('CAPPED204 TRIPLE RECHART PLANE BLOCKING PASS')
