#!/usr/bin/env python3
"""Check puncture-domain affine ranks.
Usage: python3 MajorityDomains41.py /path/to/puncture47-results-directory
Input artifact: run 48985274660, artifact 16621053298 (A47).
"""
from collections import Counter
from hashlib import sha256
from pathlib import Path
import sys

DIGESTS = {
    'zero': ('4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376',710),
    'one': ('4db7383d4cb20555e451cd28fc0d2f02f0f72915c8d9052eaad9503178865f82',256),
    'aligned': ('0ae71157d7827539346b557b779ae9afd76e145866d86f30a4bcc9a52cb17628',31),
}
coords = [tuple(v//5**i%5 for i in range(4)) for v in range(625)]

def diff(a,b):
    return [(x-y)%5 for x,y in zip(coords[a],coords[b])]

def rank(rows):
    piv = {}
    for row in rows:
        a = list(row)
        for i in range(4):
            if not a[i]:
                continue
            if i not in piv:
                c = pow(a[i],-1,5)
                piv[i] = [c*t%5 for t in a]
                break
            c = a[i]
            a = [(x-c*y)%5 for x,y in zip(a,piv[i])]
    return len(piv)

def read_domains(path):
    for line in path.read_text().splitlines():
        a=list(map(int,line.split())); y=a[:12]; p=12; ds=[]
        for g in range(12):
            n=a[p];p+=1;d=a[p:p+n];p+=n
            assert n==len(d)>0 and y[g] in d and len(set(d))==n
            ds.append(d)
        assert p==len(a)
        assert all(0<=v<625 for v in y+sum(ds,[]))
        yield y,ds

if __name__=='__main__':
    root=Path(sys.argv[1])
    for kind,(digest,expected) in DIGESTS.items():
        path=root/(kind+'-domains.txt');assert sha256(path.read_bytes()).hexdigest()==digest
        local,glob=Counter(),Counter();n=0
        for y,ds in read_domains(path):
            n+=1
            for g,d in enumerate(ds):
                local[len(d),rank(diff(v,y[g]) for v in d)]+=1
            glob[rank(diff(v,y[g]) for g,d in enumerate(ds) for v in d)]+=1
        assert n==expected
        if kind=='zero':
            assert local=={(5,1):4926,(1,0):3591,(2,1):3} and glob=={1:709,2:1}
        if kind=='one':
            assert local=={(5,1):2472,(1,0):600} and glob=={1:256}
        if kind=='aligned':
            assert local=={(5,1):240,(1,0):96,(9,2):30,(7,2):4,(8,2):2}
            assert glob=={1:23,0:4,2:3,4:1}
        print(kind,n,'local',sorted(local.items()),'global',sorted(glob.items()))
