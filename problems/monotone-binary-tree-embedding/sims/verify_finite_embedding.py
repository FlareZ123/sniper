#!/usr/bin/env python3
"""Regenerate and independently verify finite weak/oriented tree embeddings."""
import hashlib
import pathlib
import struct
import subprocess
import tempfile
from prefix_cones import lower, leaf_min

# n, depth, seed, oriented?, SHA-256 of explicit little-endian uint64 certificate
ROWS = [
 (2,1,1,True,'ab25350e3e65efebe24584461683ecda68725576e825e550038b90e7b1479946'),
 (3,2,1,False,'d40dbdd69183e2e3f0898d55927b7c872a3d40e74ebe3a62291e75ac629381de'),
 (5,3,1,True,'d0abf16fd97494cbe6036df63c6113cc1fd2e4bb214f24d1ed7ca47065c56934'),
 (6,4,1,False,'8deaeb13882134816824b386d5671a619584d0983a9a08c7fa92d571fad43f16'),
 (8,5,2,True,'3780817234407f9bf11cece4849543371375e3c9c96fe04b9c9946e22ab10094'),
 (9,6,1,True,'f6725008c2f92018203584d2a9134caa0563d620ae079427ada7efe4fed7c87e'),
 (10,7,1,False,'f09a48e4de7367666bab39a1d5b10fcf9acfca51af9775f9557dffc4152b98c5'),
 (12,8,1,True,'629bb2b007dd63d3a00738df928499f32eca43beebc27692865bacafcf2801de'),
 (13,9,1,False,'a9501f2ce175471b637404de87f7b725f181c3981711dffa1b4458823c99b16a'),
 (14,10,1,False,'064658954aff1dcf0a71537b6e6056f42832bbaf1193adf087459003c6eae67c'),
 (16,11,1,True,'47b5b1e62562242e536b5116f906e280e6c70f5d0c2b9d34e5121ee0636af6d9'),
 (17,12,2,True,'84689de43e27b9eaeb8a367ffdea8ee68ec40647e424a565bac80ed773f73d7b'),
 (18,13,1,False,'24fc0dff20d9299b2f7e86dd14788d28d8a3f8673eb189c06f013c9f157246ae'),
 (20,14,1,True,'fcca93ea018d8fe35d69128b8eb74f8fe1a5cb650aff2aba7388edeb061981bb'),
 (21,15,3,True,'280de687041981e78ae66f24bf2eb52fd76ef90d17bc728834245b7759052e26'),
 (22,16,1,False,'d339109254e717ca3df21f165fd417a19b9b1c5553986ee5d3fd7caca900f037'),
]

def verify(data, n, d, oriented):
    assert len(data) == 8*((1 << (d+1))-1)
    a = [u[0] for u in struct.iter_unpack('<Q',data)]
    assert a[0]==0 and len(set(a))==len(a)
    for i,c in enumerate(a[1:],1):
        p = a[(i-1)//2]
        assert p != c and p&c == p and c < 1<<n
        if oriented:
            assert c.bit_count() == (i+1).bit_length()-1

if __name__ == '__main__':
    source = pathlib.Path(__file__).with_name('finite_embedding.cpp')
    with tempfile.TemporaryDirectory() as td:
        exe = pathlib.Path(td)/'construct'
        out = pathlib.Path(td)/'certificate.bin'
        subprocess.run(['g++','-std=c++17','-O3',str(source),'-o',str(exe)],check=True)
        for n,d,seed,oriented,sha in ROWS:
            subprocess.run([str(exe),str(n),str(d),str(seed),
                            'oriented' if oriented else 'weak-final',str(out)],
                           check=True,stderr=subprocess.DEVNULL)
            data = out.read_bytes()
            assert hashlib.sha256(data).hexdigest() == sha
            verify(data,n,d,oriented)
            assert lower(d)==n
            if oriented:
                assert lower(d,oriented=True)==n
            print(f'PASS d={d} exact weak dimension {n}; oriented={oriented}; sha256={sha}')
