#!/usr/bin/env python3
"""Exact replay of the first two odd-clearing extremal layers.
Requires Python 3 and a C++17 compiler. Pass path to original pinned checker.
All group successes use sufficient signed certificates; remaining vectors are
classified by exact output, not by treating a failed recipe as an obstruction.
"""
from functools import lru_cache
from hashlib import sha1
from pathlib import Path
import re
import subprocess
import sys
import tempfile

PIN = 'cced5c867c3950392915af48f63d623f81ca9c07'
STATS = {
    1: {2:(154,6,6,0),3:(15926,8,55,0),4:(266657,2,16800,0),5:(4201148,0,0,0)},
    2: {2:(106,7,7,3),3:(13114,12,63,2),4:(241555,6,21064,2),5:(3990202,2,4,2)},
}

@lru_cache(None)
def clear(c):
    if sum(c)==1: return True
    N=len(c)
    for i,x in enumerate(c):
        if x>=2:
            for j in ((i-1)%N,(i+1)%N):
                d=list(c);d[i]-=2;d[j]+=1
                if clear(tuple(d)): return True
    return False

def expected(n,d):
    if d==1: return set()
    U=3*(1<<n)-4;N=2*n+1
    bad={(U-1,1)+(0,)*(N-2),(U-1,)+(0,)*(N-2)+(1,)}
    if n==2: bad.add((4,1,1,1,1))
    return bad

def parse_fail(line,n):
    l,u,v=line.removeprefix('EXACT FAIL ').split('|')
    x,a,b=map(int,l.split());u=list(map(int,u.split()));v=list(map(int,v.split()))
    assert len(u)==len(v)==n-1
    return (x,*u,a,b,*reversed(v))

def weak(total,N):
    if N==1:
        yield (total,);return
    for x in range(total+1):
        for v in weak(total-x,N-1):yield (x,*v)

def main():
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('odd-clearing-finite-agent19.cpp')
    data=path.read_bytes();assert sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==PIN
    s=data.decode();assert s.count('T=3*B-2;cap=')==1
    for d in (1,2):
        variant=s.replace('T=3*B-2;cap=',f'T=3*B-{2+d};cap=')
        if d==1:
            target='int qA=mA-a,qD=mD-b;';assert variant.count(target)==1
            variant=variant.replace(target,target+'\n   if(x==T)continue; // the unique pure-stack orbit is known nonclearable')
        with tempfile.TemporaryDirectory() as tmp:
            p=Path(tmp)/'variant.cpp';p.write_text(variant);exe=Path(tmp)/'check'
            subprocess.run(['g++','-std=c++17','-O3','-Wall','-Wextra',str(p),'-o',str(exe)],check=True)
            for n in range(2,6):
                r=subprocess.run([str(exe),str(n)],text=True,capture_output=True)
                lines=r.stdout.splitlines()
                match=re.fullmatch(r'groups (\d+) residual groups (\d+) exact residual configurations (\d+) exact failures (\d+) hits(?: \d+){7}',lines[-1]);assert match
                stat=tuple(map(int,match.groups()));assert stat==STATS[d][n],(d,n,stat)
                fails=[parse_fail(line,n) for line in lines if line.startswith('EXACT FAIL ')]
                assert len(fails)==stat[-1] and set(fails)==expected(n,d),(d,n,fails)
                assert r.returncode==int(bool(fails)),r.stderr
                print('deficit',d,'n',n,'stats',stat,'PASS',flush=True)
    # Independent exhaustive legal-move verification of the two small cycles.
    for n in (1,2):
        N=2*n+1;B=1<<n;M=3*B-3
        for d in (1,2):
            U=3*B-2-d;count=0
            for c in weak(U,N):
                pure=any(x==U for x in c)
                child=any(c[i]==U-1 and (c[(i-1)%N]==1 or c[(i+1)%N]==1) for i in range(N))
                bad=(pure or (n==1 and c==(1,1,1))) if d==1 else (child or (n==2 and sorted(c)==[1,1,1,1,4]))
                assert clear(c)!=bad,(n,d,c,bad)
                count+=bad
            print('literal cycle',N,'deficit',d,'obstructions',count,'PASS',flush=True)
    print('All exact group and literal checks passed.')

if __name__=='__main__':main()
