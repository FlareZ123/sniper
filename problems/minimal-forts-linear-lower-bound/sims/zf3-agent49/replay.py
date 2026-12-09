#!/usr/bin/env python3
"""Reconstructed exact three-chain counter diagnostic, not inequality proof."""
from pathlib import Path
import random,subprocess,tempfile
HERE=Path(__file__).resolve().parent
OPS=[(r,e) for r in range(3) for e in range(8) if e>>r&1]
def main():
    with tempfile.TemporaryDirectory() as d:
        w=Path(d);q=w/'quot';exe=w/'build'
        subprocess.run(['g++','-O3','-std=c++17',HERE/'build.cpp','-o',exe],check=True)
        subprocess.run([exe,'2000000',q],check=True)
        it=iter(map(int,q.read_text().split()));K,O=next(it),next(it);assert (K,O)==(48467,12)
        for _ in range(6*K+6*O):next(it)
        acc=[next(it) for _ in range(K)];assert sum(acc)==3999
        init=[[next(it) for _ in range(8)] for _ in range(8)]
        T=[tuple(next(it) for _ in range(24)) for _ in range(K)];assert next(it,None) is None
        rng=random.Random(49);checks=0
        for n in range(3,13):
            for _ in range(150):
                edges=rng.randrange(8);a=[0]*n;slots=[0,1,2]
                def edge(u,v):a[u]|=1<<v;a[v]|=1<<u
                j=0
                for x in range(3):
                    for y in range(x):
                        if edges>>j&1:edge(x,y)
                        j+=1
                row={}
                for x in init[edges]:
                    if x>=0:row[x]=row.get(x,0)+1
                for v in range(3,n):
                    op=rng.randrange(12);r,e=OPS[op]
                    for j in range(3):
                        if e>>j&1:edge(v,slots[j])
                    slots[r]=v;out={}
                    for i,x in row.items():
                        for b in (0,1):
                            k=T[i][2*op+b]
                            if k>=0:out[k]=out.get(k,0)+x
                    row=out
                f=sum(x for i,x in row.items() if acc[i]);fs=[]
                for F in range(1,1<<n):
                    if any(F&g==g for g in fs):continue
                    if all(F>>v&1 or (N&F).bit_count()!=1 for v,N in enumerate(a)):fs.append(F)
                assert f==len(fs),(n,edges,f,len(fs));checks+=1
        print('DIRECT PASS',checks)
if __name__=='__main__':main()
