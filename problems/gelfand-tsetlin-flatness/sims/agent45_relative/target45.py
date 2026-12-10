#!/usr/bin/env python3
# Restrict a full plan to entire unresolved final residue sectors, then restore row alignment.
from pathlib import Path
from sys import argv
import os
import struct

def read(path):
    with open(path) as f:
        np,no,ns=map(int,next(f).split());s=[next(f).split() for _ in range(ns)];rows=[tuple(map(int,line.split())) for line in f]
    assert len(rows)==no
    return np,no,s,rows

def write(path,np,s,rows):
    with open(path,'w') as f:
        print(np,len(rows),len(s),file=f)
        for row in s:print(*row,file=f)
        for row in rows:print(*row,file=f)

cmd=argv[1]
if cmd=='select':
    n=int(argv[2]);root=Path(argv[3]).resolve();out=Path(argv[4]).resolve();out.mkdir(exist_ok=True,parents=True)
    words={line.split()[1] for line in open(argv[5]) if line.startswith('BAD ')}
    if len(argv)>6 and argv[6]=='all':words=None
    np,no,s,p=read(root/f'plan{n+1}.dat');qp,qo,t,q=read(root/f'plan{n+2}.dat');assert no==qp
    valid={i for i,(w,c) in enumerate(t) if words is None or w in words};assert valid
    target=[i for i,e in enumerate(q) if e[3] in valid];ancestor=sorted({q[i][0] for i in target});remap={i:j for j,i in enumerate(ancestor)}
    entries=[((remap[q[i][0]],*q[i][1:]),i) for i in target];entries.sort(key=lambda t:(t[0][0]//64,t[0][1],t[0][2],t[0][0]%64))
    write(out/f'plan{n+1}.dat',np,s,[p[i] for i in ancestor]);write(out/f'plan{n+2}.dat',len(ancestor),t,[row for row,i in entries])
    (out/'map.txt').write_text(str(qo)+'\n'+'\n'.join(str(i) for _,i in entries)+'\n')
    link=out/f'basis{n}.bin'
    if not link.exists():link.symlink_to(root/f'basis{n}.bin')
    print('target',len(valid),'sectors',len(target),'rows',len(ancestor),'ancestors',len({p[i][0]//64 for i in ancestor}),'left batches')
elif cmd=='restore':
    root=Path(argv[2]);out=Path(argv[3]);seed=int(argv[4]);P=int(argv[5]);lines=list(map(int,(out/'map.txt').read_text().split()));total,rows=lines[0],lines[1:];size=P//64*16
    data=bytearray(total*size)
    with (out/f'proj{seed}.bin').open('rb') as f:
        for i in rows:
            a=f.read(size);assert len(a)==size;data[i*size:(i+1)*size]=a
        assert not f.read(1)
    (root/f'proj{seed}.bin').write_bytes(data)
else:raise ValueError(cmd)
