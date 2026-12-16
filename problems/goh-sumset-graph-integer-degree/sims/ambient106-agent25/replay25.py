#!/usr/bin/env python3
"""Exact new stage3 filter, reconstructing (not re-solving) the archived A19 stage2 frontier.
Usage: python replay25.py /path/to/extracted/goh106-transversal-frontier
"""
import hashlib,io,json,sys,tarfile
from pathlib import Path
from collections import Counter
from transhist25 import solve_profile
sha=lambda b:hashlib.sha256(b).hexdigest()
raw=lambda R:(''.join(' '.join(map(str,r))+'\n' for r in R)).encode()
here=Path(__file__).resolve().parent
parent=Path(sys.argv[1])
x=(parent/'promote19-surv.rows').read_bytes()
y=(parent/'transversal19-surv.rows').read_bytes()
assert sha(x)=='4a28a6788f5197820704d07518685f0aa2dde35060f33146d9fd12222b7f1159'
assert sha(y)=='5fb52d0e55c19351220701face2a60649e7235d1758e6f5055a04fce08e7d82e'
F=[tuple(map(int,l.split())) for l in x.splitlines() if int(l.split()[10])];assert len(F)==5930
T=[tuple(map(int,l.split())) for l in y.splitlines()];assert len(T)==24363
archive=b''.join((here.parent/'ambient106-agent19'/('stage2.part0'+str(i))).read_bytes() for i in range(3))
assert sha(archive)=='d4eb1b2613ed09c63b1dc99bf631003c003c44c74dc38d2ee33229c9a6e15e3e'
with tarfile.open(fileobj=io.BytesIO(archive),mode='r:gz') as f:
    certs={tuple(json.loads(l)[0]) for l in f.extractfile('basic-certs.jsonl')}
assert len(certs)==328 and certs<=set(T)
T=[r for r in T if r not in certs];assert len(T)==24035
assert sha(raw(T))=='c91d5e7c8d193fcf808e026ac2bd0635862ef39fa95e61e66162634c9ad3202d'
def runclosed(r):
    b,c,s,d=r[:4];m=r[12]+r[13];u=106-s;h=53-b-c+m;k=s-53-b
    return 2<=m<=3 and m-1<=k<=3 and b-k>h and u-k>h and b+u-2*k>2*h+2
T=[r for r in T if not runclosed(r)];assert len(T)==18668
assert sha(raw(T))=='95781fa479c3bc13765678b6ac2d7493ed1aea944f138bda389247576af9d190'
for extra,count,digest,name in [(False,12969,'31f935a8734b0d73a0ac23584fb815344d2bfa53010c0abbc9a0266a006abc89','stage3-base.rows'),(True,11209,'dc6dc4deeaaa1c79cadef479eed5b1200c4dbe981b22c6f41ec9168f8f24d226','stage3-inj.rows')]:
    E=Counter();S=[]
    for r in T:
        z=solve_profile(r,53,extra);E[z]+=1
        if z not in ('mixed_support','histogram'):S.append(r)
    assert len(S)==count and sha(raw(S))==digest
    Path(name).write_bytes(raw(S))
    print(extra,E,'remaining',len(S),'combined',len(S)+len(F),'combined groups',len({r[:4] for r in S+F}),flush=True)
