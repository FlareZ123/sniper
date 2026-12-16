#!/usr/bin/env python3
"""Reproduce new finite weak/oriented embeddings and composition lower bounds."""
import hashlib
import pathlib
import struct
import subprocess
import tempfile
from prefix_cones import lower, leaf_min
from verify_finite_embedding import ROWS as PREVIOUS, verify

# n, depth, oriented, SHA-256 of little-endian uint64 BFS certificate.
ROWS = [
 (23,17,False,'8b5267fbdc6d59e71368c986b0a3e73b7b44101594c2a46dac841a2f2fb9b203'),
 (24,17,True,'cc1135620545f125e291e6d033cf2c37c620ded330dba6c95c997e67425989fb'),
 (25,18,True,'93d0b4a5d25717069a4fdcf6ad6c06b39519163f75c2a28b4541640fca379cfd'),
 (26,19,True,'142f45e63aa3d89beac4445c5f2262ccb91801226228da51eec70f65ca9821d0'),
 (27,20,False,'01b722e1994acac3b8badcbdecaf3ae2294aa5c3eccdf2cc11a30df67e84b51c'),
]
COMPOSITIONS = [(21,20,1),(22,20,2),(24,22,2),(27,20,7),(34,17,17),(37,20,17)]

def check_compositions():
    weak = {d:n for n,d,*_ in PREVIOUS}
    for n,d,o,_ in ROWS:
        weak[d] = min(weak.get(d,n),n)
    for d,a,b in COMPOSITIONS:
        assert d == a+b and weak[a]+weak[b] == lower(d)
        weak[d] = weak[a]+weak[b]
        print(f'PASS composition d={d} n={weak[d]} = {weak[a]}+{weak[b]}')
    for d in range(1,43):
        if d > 1:
            weak[d] = min(weak.get(d,2*d), min(weak[a]+weak[d-a] for a in range(1,d)))
        assert weak[d] <= leaf_min(d)+1
    print('PASS finite +1 upper bound for every depth 1 through 42')

if __name__ == '__main__':
    source = pathlib.Path(__file__).with_name('coverage_construct.cpp')
    with tempfile.TemporaryDirectory() as td:
        exe = pathlib.Path(td)/'construct'
        out = pathlib.Path(td)/'certificate.bin'
        subprocess.run(['g++','-std=c++17','-O3',str(source),'-o',str(exe)],check=True)
        for n,d,o,sha in ROWS:
            subprocess.run([str(exe),str(n),str(d),'1','1','0',
                            'oriented' if o else 'weak-final',str(out)],
                           check=True,stderr=subprocess.DEVNULL)
            data = out.read_bytes()
            assert hashlib.sha256(data).hexdigest() == sha
            verify(data,n,d,o)
            assert lower(d,oriented=o) == n
            print(f'PASS d={d} n={n} oriented={o} sha256={sha}')
    check_compositions()
