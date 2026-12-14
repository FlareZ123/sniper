#!/usr/bin/env python3
"""Compact integer-only certificate decoder and replay. No solver required.
Records store profile, positive gap, and sparse integer weight vector indexed by
canonical resource enumeration (or an empty compulsory row class). Format A11C1.
"""
from verify_and11 import Case,verify,shapes
from itertools import product
from collections import Counter
from functools import lru_cache
from pathlib import Path
import base64,lzma,sys,json

STRINGS=('mixed-Q','unmarked-Q','marked-Q','B0-offowner','B1-marked-offowner',
'B0-owner-c','B0-owner-c-reverse','B1-owner-d-exact','B1-owner-d-reverse')+tuple(
    prefix+group for prefix in ('total-','A0-B1-','B1-support-','B0-support-')
    for group in ('c','rest0','d','rest1'))+tuple(
    'B0-owner-'+group+'-'+str(cohort) for group in ('support','c','rest0') for cohort in (-1,0,1))+tuple(
    'B1-owner-'+group for group in ('marked-support','d','rest1'))

@lru_cache(None)
def vectors(t,p,b):
    return tuple(x+y for s in range(t+1) for x,y in product(shapes(t-s,p),shapes(s,b)))

@lru_cache(None)
def names(n,m,b):
    p=m-b;R=(n-1)//2;d=R-m
    return tuple(('sub',v) for v in vectors(R+1,p,b))+tuple(
        ('mixed',kind,t,v) for kind,t in ((2,d+1),(3,d+1),(4,d+b+1)) for v in vectors(t,p,b))+STRINGS

def vint(x):
    assert type(x)is int and x>=0
    out=bytearray()
    while x>=128:out.append((x&127)|128);x>>=7
    out.append(x);return out

def tup(x):return tuple(tup(z)for z in x)if isinstance(x,list)else x

def encode(records):
    out=bytearray(b'A11C1');out+=vint(len(records))
    for x in sorted(records,key=lambda z:tuple(z[k]for k in ('n','m','b','k'))):
        n,m,b,k=(x[t]for t in ('n','m','b','k'));assert x.get('level',1)==1
        out+=bytes((n,m,b,k))
        if x['status']=='empty':out+=bytes((0,x['j']));continue
        out+=bytes((1,));out+=vint(x['gap']);ix={z:i for i,z in enumerate(names(n,m,b))}
        ws=sorted((ix[tup(z)],w)for z,w in x['weights']);out+=vint(len(ws));last=0
        for i,w in ws:out+=vint(i-last);out+=vint(w);last=i
    return base64.b64encode(lzma.compress(bytes(out),preset=9))+b'\n'

def decode(blob):
    raw=lzma.decompress(base64.b64decode(blob));assert raw[:5]==b'A11C1';pos=5
    def get():
        nonlocal pos
        x=0;s=0
        while True:
            b=raw[pos];pos+=1;x|=(b&127)<<s
            if b<128:return x
            s+=7
    count=get()
    for _ in range(count):
        n,m,b,k,status=raw[pos:pos+5];pos+=5
        x=dict(n=n,m=m,b=b,k=k)
        if status==0:x.update(status='empty',j=raw[pos]);pos+=1
        else:
            assert status==1;gap=get();num=get();ix=names(n,m,b);ws=[];i=0
            for _ in range(num):i+=get();w=get();ws.append((ix[i],w))
            x.update(status='excluded',gap=gap,weights=ws)
        yield x
    assert pos==len(raw)

def main(path):
    seen=set();counts=Counter();gaps=[]
    for x in decode(Path(path).read_bytes()):
        key=tuple(x[k]for k in ('n','m','b','k'));assert key not in seen;seen.add(key);gap=verify(x);counts[key[:2]]+=1
        if gap is not None:gaps.append(gap)
    print('PASS',len(seen),'exactly excluded profiles;',dict(sorted(counts.items())),'minimum positive gap',min(gaps))

if __name__=='__main__':
    if len(sys.argv)>2 and sys.argv[1]=='encode':Path(sys.argv[3]).write_bytes(encode(json.loads(Path(sys.argv[2]).read_text())))
    else:main(sys.argv[1])
