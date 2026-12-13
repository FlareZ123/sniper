#!/usr/bin/env python3
"""Decode the exact rational calendar certificates; run an integer-only replay."""
from pathlib import Path
import base64,zlib,subprocess,tempfile
from fractions import Fraction as Q
import math,sys
S=1<<40
Z=(100*S+426)//427
NAMES=[('static',0,0,1),('binary_edge',1,1,5),('binary_middle',1,1,7),('triple',1,2,6),('nested_edge',2,2,139),('nested_middle',2,2,255),('disjoint',2,2,3963)]
BITS=[8,10,12,14,16,20,24,32,40]
RATES=[12,40,120,20,60,180,600,1800]

def lower():
    k=Q(449049,10**6); h=1-k
    A=sum(h**j/math.factorial(j)*(k/(k+j+1)+h/(k+j+2)) for j in range(21))
    A+=h**21/math.factorial(21)/(1-h/22)
    E=sum((-h)**j/math.factorial(j) for j in range(41))
    R=h*h*E*A+k*k/2
    assert R<Q(10000,42493)
    print('EXACT lower C6 > 42493/10000; diagnostic upper R',float(R))

def decode(blob):
    buf=zlib.decompress(base64.b64decode(blob,validate=True));pos=0
    def var():
        nonlocal pos
        x=0;shift=0
        while True:
            assert pos<len(buf);b=buf[pos];pos+=1;x+=(b&127)<<shift;shift+=7
            if b<128:return -(x//2+1) if x&1 else x//2
            assert shift<=49
    for name,k,live,n in NAMES:
        todo=[([0]*k,[Z]*k,0)];last=[0]*live;lines=[]
        for _ in range(n):
            depth,code=buf[pos:pos+2];pos+=2;B=BITS[code//8];rate=RATES[code%8];step=S>>B
            b=[]
            for i in range(live):
                v=((last[i]+step//2)//step+var())*step;assert 0<v<S;b.append(v);last[i]=v
            while True:
                lo,hi,d=todo.pop()
                if sum(lo)>Z:continue
                if d==depth:break
                assert d<depth and k
                j=max(range(k),key=lambda j:hi[j]-lo[j]);mid=(lo[j]+hi[j])//2;assert lo[j]<mid<hi[j]
                hi0=hi[:];hi0[j]=mid;lo1=lo[:];lo1[j]=mid
                todo.extend([(lo1,hi[:],d+1),(lo[:],hi0,d+1)])
            lines.append(' '.join(map(str,[depth]+lo+hi+b+[rate])))
        assert all(sum(lo)>Z for lo,hi,d in todo)
        yield name,'\n'.join(lines)+'\n'
    assert pos==len(buf)

if __name__=='__main__':
    root=Path(__file__).resolve().parent
    lower()
    encoded=''.join((root/'cap7_witness_agent36.b64').read_text().split())
    with tempfile.TemporaryDirectory() as td:
        td=Path(td);exe=td/'replay'
        subprocess.run(['g++','-O3','-std=c++17',str(root/'cap7_cover_agent36.cpp'),'-o',str(exe)],check=True)
        for name,certificate in decode(encoded):
            p=td/(name+'.cert');p.write_text(certificate)
            subprocess.run([str(exe),name,'100','427','30',str(p),'verify'],check=True)
    print('EXACT upper C6 < 427/100')
