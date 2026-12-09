#!/usr/bin/env python3
"""Verify the explicit 89916-vertex tree using only Python integer arithmetic."""
import base64
import sys
import zlib
from pathlib import Path

def mul(a,b):
    z=[0]*7
    for i,x in enumerate(a):
        for j,y in enumerate(b):z[i+j]+=x*y
    for i in range(6,3,-1):z[i-2]-=3*z[i];z[i-4]-=z[i]
    return tuple(z[:4])

def mx(a):return (-a[3],a[0],a[1]-3*a[3],a[2])

fn=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('golden-tree-witness-agent25.b64')
data=zlib.decompress(base64.b64decode(''.join(fn.read_text().split()),validate=True))
assert len(data)==11878
pos=0

def varint():
    global pos
    v=shift=0
    while True:
        assert pos<len(data) and shift<=28
        x=data[pos];pos+=1;v|=(x&127)<<shift
        if x<128:return v
        shift+=7

A=[];B=[];S=[]
while pos<len(data):
    n=varint();j=0;size=1;b=c=(1,0,0,0)
    for _ in range(n):
        j+=varint();assert 0<=j<len(A)
        size+=S[j];b=mul(b,A[j]);c=mul(c,B[j])
    a=tuple(u+v for u,v in zip(b,mx(c)))
    A.append(a);B.append(b);S.append(size)
assert pos==len(data) and len(S)==1512 and S[-1]==89916
assert A[-1]==(0,0,0,0) and B[-1]!=(0,0,0,0)
print('PASS: types',len(S),'tree order',S[-1],'root deletion residue nonzero, root residue zero')
