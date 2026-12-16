#!/usr/bin/env python3
"""Intersect the exact rank-block and signed derivative gates with A67's moment lifts."""
import struct
import numpy as np
from collections import Counter
DT=np.dtype([('r','<u4'),('rows','<u8',(32,))])
def load(p):
    with open(p,'rb') as f:
        n,m=struct.unpack('<II',f.read(8));assert m==32
        a=np.fromfile(f,dtype=DT,count=n)
        assert len(a)==n and not f.read(1) and np.all(a['r'][1:]>a['r'][:-1])
        return a
def write(p,a):
    with open(p,'wb') as f:
        f.write(struct.pack('<II',len(a),32));a.tofile(f)
def merge(a,b):
    x,ia,ib=np.intersect1d(a['r'],b['r'],return_indices=True)
    a=a[ia].copy();b=b[ib];keep=np.ones(len(a),bool)
    for j in range(len(a)):
        basis=a['rows'][j]
        for v in b['rows'][j]:
            v=int(v)
            while v&0xffffffff:
                p=(v&0xffffffff).bit_length()-1
                if basis[p]:v^=int(basis[p])
                else:basis[p]=v;v=0;break
            if v:keep[j]=False;break
    print('intersection',len(x),'joint lift compatible',int(keep.sum()),flush=True)
    return a[keep]
def report(a):
    R=np.load('parity_gate67.npz')['R']
    r=a['r'];Y=((r[:,None]>>np.arange(32,dtype=np.uint32))&1).astype(np.int64)
    m=(Y@R.T%2)@(1<<np.arange(15))
    print('parity',len(a),'macro',len(np.unique(m)),'ranks',dict(sorted(Counter(np.count_nonzero(a['rows'],axis=1)).items())),flush=True)
if __name__=='__main__':
    a=load('parity_moment_lifts67.bin');report(a)
    p=np.fromfile('parity_block80_15.bin',dtype='<u4')
    a=a[np.isin(a['r'],p)];print('S15 intersect:');report(a)
    for k in range(4,9):
        a=merge(a,load(f'signed_deriv_lifts80_{k}.bin'));print('through derivative',k);report(a)
    write('joint_signed_moment_lifts80_8.bin',a)
