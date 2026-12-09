#!/usr/bin/env python3
"""Independent runner and completeness check for the pinned k<=7 certificates.
The three C++ sources are exact reviewed author blobs; the driver is independent.
Usage: python penney_finite_replay_agent36.py [directory with author sources].
"""
from pathlib import Path
from itertools import permutations
from hashlib import sha1
from tempfile import TemporaryDirectory
import subprocess,sys

PINS={'short':'e897cbc2d9321cde773587ef89dd94a4a9cdac35','poset':'44d871641e3461888900236b03e5812bca84a980','k3':'e4024d68b6e299b953de9818da2d15dfe19acf88'}

def gitblob(p):
    b=p.read_bytes();return sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()

def pred(a,r):
    t=list(a[:-1]);last=a[-1];t=[i-(i>last) for i in t]
    return (r,)+tuple(i+(i>=r) for i in t)

def opt(a):
    k=len(a)
    flip=lambda x:tuple(k-1-i for i in x)
    exceptions={'132':'213','213':'321','2341':'2134','14253':'12435','23451':'21345'}
    for x,rev in ((a,False),(flip(a),True)):
        s=''.join(str(i+1) for i in x)
        b=None
        if s in exceptions:b=tuple(int(i)-1 for i in exceptions[s])
        elif x==tuple(range(1,k))+(0,):b=pred(x,k-1)
        elif k%2:
            h=k//2
            if x==tuple(i for j in range(h) for i in (j,h+1+j))+(h,):b=pred(x,h+1)
        if b is not None:return flip(b) if rev else b
    return a[-1:]+a[:-1]

def run(exe,args,data=None):
    p=subprocess.run([str(exe),*map(str,args)],input=data,text=True,capture_output=True,check=True)
    if p.stderr:print(p.stderr.strip(),flush=True)
    return p.stdout.splitlines()

def main(home):
    with TemporaryDirectory() as d:
        exe={}
        for name,pin in PINS.items():
            p=home/f'penney_best_response_{name}_agent27.cpp'
            if not p.exists():p=home/f'{name}.cpp'
            assert gitblob(p)==pin,(name,gitblob(p),pin)
            exe[name]=Path(d)/name
            subprocess.run(['g++','-O3','-std=c++17',str(p),'-o',str(exe[name])],check=True)
        n_total=0
        for k in range(3,8):
            pats=list(permutations(range(k)));idx={a:i for i,a in enumerate(pats)}
            reps={i for i,a in enumerate(pats) if a<tuple(k-1-j for j in a)}
            winners={}
            if k==3:
                rows=[l for l in run(exe['k3'],[40]) if l.startswith('S ')]
            elif k==4:
                rows=['U '+str(i)+' '+' '.join(str(j) for j in range(len(pats)) if i!=j) for i in sorted(reps)]
            else:rows=run(exe['short'],[k])
            def ingest(rows,old=None):
                seen=set();new={}
                for line in rows:
                    tag,i,*cs=line.split();i=int(i);cs=list(map(int,cs))
                    assert i in reps and i not in seen and i not in winners
                    seen.add(i);assert cs and len(set(cs))==len(cs) and i not in cs and all(0<=j<len(pats) for j in cs)
                    if old is not None:assert set(cs)<=old[i]
                    if tag=='S':assert len(cs)==1;winners[i]=cs[0]
                    else:assert tag=='U';new[i]=set(cs)
                assert seen==(reps if old is None else set(old)),(k,len(seen))
                assert set(winners)|set(new)==reps and not(set(winners)&set(new))
                return new
            pending=ingest(rows)
            for h in range(1,{3:0,4:7,5:6,6:1,7:2}[k]+1):
                if not pending:break
                data=''.join('U '+str(i)+' '+' '.join(map(str,sorted(cs)))+'\n' for i,cs in sorted(pending.items()))
                pending=ingest(run(exe['poset'],[k,h],data),pending)
            assert not pending and set(winners)==reps
            for i,j in winners.items():assert j==idx[opt(pats[i])],(k,pats[i],pats[j],opt(pats[i]))
            print('PASS k',k,len(reps),'representatives, exact explicit winner for each',flush=True)
            n_total+=len(reps)
        assert n_total==2955
        print('All 2955 finite cases passed with exact reviewed C++ blobs.',flush=True)
if __name__=='__main__':main(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).parent)
