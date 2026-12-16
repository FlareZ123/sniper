#!/usr/bin/env python3
"""Exact collinear E tomography and necessary C16 incidence, central r=39."""
from collections import defaultdict, Counter
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
from central39_c7_c14_agent52 import incidence, primary_lift

SCALARS=((18,15,15,15,15),(17,16,15,15,15),(16,16,16,15,15))

def line_rows(exe):
    z=subprocess.run([str(exe)],capture_output=True,text=True,check=True)
    ans=defaultdict(list)
    for line in z.stdout.splitlines():
        tag,*b=map(int,line.split());a=SCALARS[tag-1]
        assert len(b)==5 and sum(b) in (15,31) and all(0<=x<=y for x,y in zip(b,a))
        n=[0]*10
        for x in range(5):
            n[x+5*(x%2)]=a[x]-b[x]
            n[x+5*(1-x%2)]=b[x]
        ids,D=incidence(n)  # checks literal exact uniformity of all surviving root-sieve profiles
        if primary_lift(n,ids,D,2,4):ans[tag,sum(b)].append(tuple(b))
    assert {k:len(v) for k,v in ans.items()}=={(1,15):36,(1,31):110,(2,15):1,(2,31):3,(3,15):32,(3,31):97}
    for B in (15,31):
        a=[b for b in ans[3,B] if b[0]!=b[2] or b[3]!=b[4]]
        assert len(a)==(0 if B==15 else 2)
        assert all(abs(b[0]-b[2])==1 and b[3]==b[4] for b in a)
        a=[b for b in ans[1,B] if b[1]!=b[4] or b[2]!=b[3]]
        assert len(a)==(0 if B==15 else 4)
        assert all(abs(b[1]-b[4])==abs(b[2]-b[3])==1 for b in a)
    return ''.join(' '.join(map(str,(tag,B,*b)))+'\n' for (tag,B),v in sorted(ans.items()) for b in sorted(v))

def analyze(s):
    out=Counter();reps=Counter();asym=Counter()
    for line in s.splitlines():
        tag,B,w,*b=line.split();B=int(B);w=int(w);b=list(map(int,b))
        assert tag=='REP' and len(b)==25 and sum(b)==B
        assert all(0<=z<=3+(i%5==0 and i//5<=2) for i,z in enumerate(b))
        d=[b[5*x+y]-b[5*((2-x)%5)+(-y)%5] for x in range(5) for y in range(5)]
        if any(d):
            assert B==31 and abs(d[0])==1 and d[10]==-d[0] and sum(abs(x) for x in d)==2
            asym[B]+=w
        out[B]+=w;reps[B]+=1
    return dict(out),dict(reps),dict(asym)

def main():
    here=Path(__file__).resolve().parent
    with TemporaryDirectory() as d:
        exes=[]
        for name in ('central39_c10_agent52','central39_collinear_tomo_agent52','central39_collinear_lift_agent52'):
            exe=Path(d)/name
            subprocess.run(['g++','-O3','-std=c++17',str(here/(name+'.cpp')),'-o',str(exe)],check=True)
            exes.append(exe)
        rows=line_rows(exes[0])
        z=subprocess.run([str(exes[1])],input=rows,capture_output=True,text=True,check=True)
        print(z.stderr,end='')
        assert analyze(z.stdout)==({15:34633,31:2553473},{15:1926,31:130070},{31:10})
        assert '1934306' in z.stderr and '1312419655' in z.stderr
        v=subprocess.run([str(exes[2])],input=z.stdout,capture_output=True,text=True,check=True)
        print(v.stderr,end='')
        assert analyze(v.stdout)==({15:30690,31:2498282},{15:1698,31:127125},{31:10})
    print('PASS: exact labeled collinear tomography and C16 incidence; ten asymmetric arrays')
if __name__=='__main__':main()
