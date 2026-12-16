#!/usr/bin/env python3
"""Replay the remaining P15 orders using the new paired-diameter reduction.
Run this AFTER diameter-profile-agent9.py 35 39 has passed.
One order / arbitrary contiguous split range per run; fresh graph-base cache.
"""
import argparse
import hashlib
from pathlib import Path
import re
import runpy
import subprocess
import sys
from tempfile import TemporaryDirectory
from math import comb,lcm

HERE=Path(__file__).resolve().parent
PINS={
    'geodesic-half-independent-agent32.cpp':'b07bf6fcb689940555884760f9a3800659e14dea',
    'make-fast32.py':'de8533c8d7a50baa13cdef67a59a9350f45fa449',
    'diameter-profile-agent9.py':'8d27ad8c74fc3d78b20afed13f454dd15d2ec755',
    'half-square-residual-agent9-filter.inc':'5bd394f75580f2e6530f9a406b0ebcb1c9fb5cd2',
}
def blob(data):
    return hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()

def build(work,baseline=False,sanitize=False):
    for name,pin in PINS.items():
        assert blob((HERE/name).read_bytes())==pin,name
    (work/'half32.cpp').write_bytes((HERE/'geodesic-half-independent-agent32.cpp').read_bytes())
    subprocess.check_call([sys.executable,str(HERE/'make-fast32.py')],cwd=work)
    b=(work/'half32fast.cpp').read_bytes()
    assert blob(b)=='3928d41a4b7554e0e619a1a54e1309be17e647d0'
    s=b.decode()
    needle='using I=int64_t;'
    assert s.count(needle)==1
    s=s.replace(needle,'''using I=__int128_t;
ostream& operator<<(ostream&out,I x){if(x==0)return out<<'0';if(x<0){out<<'-';x=-x;}char b[50];int n=0;while(x){b[n++]='0'+x%10;x/=10;}while(n)out<<b[--n];return out;}''')
    assert blob(s.encode())=='25ee05a8ce52f4cb3273f52a87eae9e46a261dc2'
    if not baseline:
        start=s.index(' bool filter(E f,int rem,vector<char>&allow)')
        end=s.index(' void leaf()',start)
        s=s[:start]+(HERE/'half-square-residual-agent9-filter.inc').read_text()+s[end:]
        assert blob(s.encode())=='3fa0efd11c802ce2f6f343d9cd6502eea06316a7'
    (work/'half9.cpp').write_text(s)
    flags=['-fsanitize=undefined','-fno-sanitize-recover=all'] if sanitize else []
    subprocess.check_call(['g++','-O3','-std=gnu++17',*flags,'half9.cpp','-o','half9'],cwd=work)
    return work/'half9'

def run(n,lo,hi,baseline=False,sanitize=False):
    assert 35<=n<=39 and 1<=lo<=hi<=n//2
    # Finite bound on all denominators at q<=19, D_H<=8.
    assert max(lcm(*(comb(q,k) for k in range(min(q,9)+1))) for q in range(1,20))==12252240<2**24
    cutoff=runpy.run_path(str(HERE/'diameter-profile-agent9.py'))['split_cutoff']
    ties=0
    with TemporaryDirectory() as td:
        work=Path(td)
        exe=build(work,baseline,sanitize)
        for p in range(lo,hi+1):
            D=cutoff(n,p)
            if D==0:
                print(n,p,'SKIP width',flush=True)
                continue
            H=min(p-1,D//2)
            assert H>=1 and H<=8
            last=''
            with subprocess.Popen([str(exe),str(n),str(p),str(H)],cwd=work,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True) as proc:
                for line in proc.stdout:
                    print(line,end='',flush=True)
                    last=line.strip()
                assert proc.wait()==0,(n,p)
            m=re.fullmatch(fr'{n} {p} PASS H=(\d+) nodes=(\d+) leaves=(\d+) ties=(\d+)',last)
            assert m,(n,p,last)
            ties+=int(m[4])
    if lo==1 and hi==n//2:
        assert ties>0,(n,ties)
    print('RESIDUAL PASS',n,lo,hi,'ties',ties,flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('n',type=int)
    ap.add_argument('lo',type=int,nargs='?',default=1)
    ap.add_argument('hi',type=int,nargs='?')
    ap.add_argument('--baseline',action='store_true')
    ap.add_argument('--sanitize',action='store_true')
    a=ap.parse_args()
    run(a.n,a.lo,a.hi if a.hi is not None else a.n//2,a.baseline,a.sanitize)
