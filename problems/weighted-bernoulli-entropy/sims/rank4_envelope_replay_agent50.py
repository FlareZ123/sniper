#!/usr/bin/env python3
"""Replay the stronger rank-four envelopes without modifying the original source."""
from pathlib import Path
import hashlib, subprocess, tempfile
sims=Path(__file__).resolve().parent
src=(sims/'rank4_full_agent50.cpp').read_bytes()
assert hashlib.sha1(b'blob '+str(len(src)).encode()+b'\0'+src).hexdigest()=='405035ec0d2482fedcfc26998a8fd7b93f6ef595'
s=src.decode()
assert s.count('int N=7;')==1 and s.count('target=N*unit')==2 and s.count('if(argc>2)out.open(argv[2]);')==1
s=s.replace('int N=7;','int N=7,LIMIT=11;').replace('target=N*unit','target=LIMIT*unit').replace('if(argc>2)out.open(argv[2]);','if(argc>4)LIMIT=atoi(argv[4]);if(argc>2)out.open(argv[2]);')
with tempfile.TemporaryDirectory() as d:
    p=Path(d); (p/'replay.cpp').write_text(s)
    subprocess.run(['g++','-O3','-std=c++17',str(p/'replay.cpp'),'-o',str(p/'replay')],check=True)
    for n in (12,13):
        for first in (0,8,24,36):
            out=p/f'{n}-{first}.txt'
            r=subprocess.run([str(p/'replay'),str(n),str(out),str(first),'11'],check=True,capture_output=True,text=True)
            print(r.stdout.strip(),flush=True)
            assert out.read_bytes()==b'' and r.stdout.rstrip().endswith('residual 0')
