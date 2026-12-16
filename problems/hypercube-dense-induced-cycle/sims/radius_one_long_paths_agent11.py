#!/usr/bin/env python3
"""Exact certificate for radius-one induced cycles in Q_n, n >= 36.
The payload encodes 209 explicitly given paths by coordinate transitions and
768 pairs (prototype index, automorphism index). All paths are reconstructed
and independently checked. No heuristic search or solver is needed.
"""
from itertools import permutations
from collections import defaultdict
import base64,zlib,hashlib
from radius_one_combined_agent11 import verify
import radius_one_combined_agent11 as combined

M=28
C=(0,85,102,51,120,45,30,75)
A=(0,102)
B=(85,51,120,45,30,75)
PAYLOAD=(
    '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'
    'NpAkQ+KgBOmh/h9+BkSe'
)

def maps():
    out=defaultdict(list)
    for perm in permutations(range(7)):
        def move(v):
            return sum(((v>>i)&1)<<perm[i] for i in range(7))
        if set(map(move,C))!=set(C):
            continue
        for shift in C:
            f=tuple(move(v)^shift for v in range(128))
            for rev in (0,1):
                a,b=(f[85],f[0]) if rev else (f[0],f[85])
                if a not in A or b not in B:
                    continue
                out[a,b,0].append((f,rev))
                if f[102]==A[1-A.index(a)]:
                    out[a,b,1].append((f,rev))
    return out

def check(path,q,a,b):
    assert path[0]==a and path[-1]==b and len(set(path))==len(path)
    S=set(path)
    assert all(0<=v<128 for v in S)
    assert all(((v^w).bit_count()==1)==(j==i+1)
               for i,v in enumerate(path) for j,w in enumerate(path) if i<j)
    assert all(v in S or any(v^(1<<i) in S for i in range(7)) for v in range(128))
    assert (set(B)|{a}<=S) if q else (S&set(C)=={a,b})
    return sum(1<<v for v in S)

def masks():
    raw=zlib.decompress(base64.b64decode(PAYLOAD,validate=True))
    assert hashlib.sha256(raw).hexdigest()=="98ceadb089cb52411de04c659e57bf19a6259aa36065515ec752a60493ee1a99"
    assert all((u^v).bit_count()==4 for i,u in enumerate(C) for v in C[i+1:])
    n=tuple(raw[:2]);assert n==(111,98)
    pos=2;protos=[[],[]]
    for q in (0,1):
        for _ in range(n[q]):
            k=raw[pos];pos+=1;size=(3*k+7)//8
            bits=int.from_bytes(raw[pos:pos+size],'little');pos+=size
            p=[0]
            for i in range(k):
                j=(bits>>(3*i))&7;assert j<7
                p.append(p[-1]^(1<<j))
            check(p,q,0,85);protos[q].append(tuple(p))
    F=maps();P=[];lengths=[]
    for q in (0,1):
        for a in A:
            for b in B:
                R=[]
                for _ in range(32):
                    i,j=raw[pos:pos+2];pos+=2
                    f,rev=F[a,b,q][j];p=protos[q][i]
                    path=tuple(f[v] for v in (p[::-1] if rev else p))
                    R.append(check(path,q,a,b));lengths.append(len(path))
                P.append(R)
    assert pos==len(raw)
    print('PASS: 209 prototypes, 768 reconstructed paths; path lengths',min(lengths),max(lengths))
    return P

if __name__=='__main__':
    # The earlier exact finite-state verifier is parameterized by the base threshold.
    combined.M=M
    verify(masks())
