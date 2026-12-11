#!/usr/bin/env python3
"""Replay H19 disjoint covers using the pinned A9 affine-17 certificates."""
import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile

root=Path(__file__).resolve().parent

def read(name,sha):
    data=(root/name).read_bytes()
    assert hashlib.sha1(f"blob {len(data)}\0".encode()+data).hexdigest()==sha
    return data.decode()

def change(s,pairs):
    for a,b in pairs:
        assert a in s,a
        s=s.replace(a,b)
    return s

with tempfile.TemporaryDirectory() as d:
    p=Path(d)
    source=read('disjoint-affine-boxes9.py','054164583fb84ce30e93a6121b91794082b9895e')
    source=change(source,[('range(17,M+1)','range(19,M+1)'),('15015','255255'),('Q0,34,100','Q0,38,100'),('NUM=4*Q0-17;DEN=68*Q0','NUM=12*Q0-57;DEN=209*Q0'),('D//17','D//19'),('D//34','D//38')])
    (p/'boxes.py').write_text(source)
    subprocess.run([sys.executable,str(p/'boxes.py'),'1824','14','100'],check=True)
    source=read('disjoint-affine-finite9.cpp','02d955a3e656fac4cb03aa46fb6005fe556369af')
    source=change(source,[('int q,n;','int q,n,num,den;'),('68LL','(I)den'),('68*product','(I)den*product'),('(4*q-17)','num'),('(68*T)','((I)den*T)'),('(68*b)','((I)den*b)'),('n/17','n/19'),('17*b<=q','19*b<=q'),('15015','255255'),('n=q/2;','n=q/2;num=q%19==0?12*q-57:72*q-209;den=q%19==0?209:1254;')])
    (p/'finite.cpp').write_text(source)
    subprocess.run(['g++','-O3','-std=c++17',str(p/'finite.cpp'),'-o',str(p/'finite')],check=True)
    subprocess.run([str(p/'finite'),'1824','60'],check=True)
