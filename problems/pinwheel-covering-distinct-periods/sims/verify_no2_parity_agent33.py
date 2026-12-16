#!/usr/bin/env python3
"""Replay Agent33's parity-aware bounded bridge, standard Python + g++/Boost."""
from fractions import Fraction as Q
from pathlib import Path
import hashlib, subprocess, sys, tempfile

T=Q(303,250)
PIN='ac11d2c4b7623eb34cb3e6396de762159305692f'
src=Path(__file__).with_name('verify_no2_parity_agent33.cpp')
data=src.read_bytes()
assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==PIN
# The already independently reviewed cap-20 lemma uses modified target
# 28919/25000. Its exact source is verify_no_period_two_agent14.cpp.
assert T-Q(1,19)>Q(28919,25000)
J8=Q(2,3)+sum(Q(1,3*2**j+1) for j in range(6))+Q(1,3*2**6)
assert J8-T==Q(184211,494312000)>Q(1,96*97)
assert Q(32,9)+1+Q(16,49)-4*T==Q(1879,55125)>0
assert Q(25,9)-Q(25,16)+sum(Q(25,(3*2**j+1)**2) for j in range(1,5))-5*(T-Q(5,6))==Q(44538607,1460768400)>0

caps=list(map(int,sys.argv[1:])) or list(range(11,20))
with tempfile.TemporaryDirectory() as td:
    exe=Path(td)/'verify'
    subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
    for m in caps:
        assert 11<=m<=19
        t=T-min(Q(1,10),Q(1,m-1))
        p=subprocess.run([str(exe),'10',str(m),str(t.numerator),str(t.denominator)],capture_output=True,text=True)
        print(p.stdout,end='',flush=True)
        if p.stderr: print(p.stderr,file=sys.stderr,end='',flush=True)
        assert p.returncode==0 and 'failures 0\n' in p.stdout and 'FAIL ' not in p.stdout
print('PASS PARITY-AWARE NO2 BRIDGE',flush=True)
