#!/usr/bin/env python3
"""Reconstruct all rational rank-one affine classes from exact modular patterns."""
from collections import Counter, defaultdict
from fractions import Fraction
from math import gcd,lcm
from pathlib import Path
import sys
P=65521

def canonical(a):
    a=sorted(a);a=[x-a[0] for x in a];g=gcd(*a);a=tuple(x//g for x in a)
    return min(a,tuple(a[-1]-x for x in reversed(a)))

def partition(a,p=None):
    z={};ans=[]
    for i,x in enumerate(a):
        for j in range(i,len(a)):
            y=x+a[j]; y=y if p is None else y%p
            if y not in z:z[y]=len(z)
            ans.append(z[y])
    return tuple(ans)

def modclass(a):
    return min(tuple(sorted((x-u)*pow((v-u)%P,-1,P)%P for x in a)) for u in a for v in a if u!=v)

def reconstruct(z):
    n=len(z);rep={};rows=[]
    for i in range(n):
        for j in range(i,n):
            v=(z[i]+z[j])%P
            if v not in rep:rep[v]=(i,j);continue
            r,s=rep[v];row=[0]*n
            row[i]+=1;row[j]+=1;row[r]-=1;row[s]-=1
            rows.append([Fraction(x) for x in row[1:]])
    pivot=[];r=0
    for c in range(n-1):
        q=next((k for k in range(r,len(rows)) if rows[k][c]),None)
        if q is None:continue
        rows[r],rows[q]=rows[q],rows[r];a=rows[r][c];rows[r]=[x/a for x in rows[r]]
        for k in range(len(rows)):
            if k!=r and rows[k][c]:
                b=rows[k][c];rows[k]=[x-b*y for x,y in zip(rows[k],rows[r])]
        pivot.append(c);r+=1
    assert len(pivot)==n-2, (z,pivot)
    free=next(c for c in range(n-1) if c not in pivot);a=[Fraction(0)]*n;a[free+1]=1
    for i,c in enumerate(pivot):a[c+1]=-rows[i][free]
    L=lcm(*(x.denominator for x in a));v=[int(x*L) for x in a]
    assert len(set(v))==n
    assert partition(v)==partition(z,P)
    b=canonical(v)
    assert modclass(b)==tuple(z)
    ns=len({x+y for x in b for y in b});nd=len({x-y for x in b for y in b});assert ns>nd
    return b,ns,nd

def main(path,require_exhausted=True):
    lines=Path(path).read_text().splitlines();data=[]
    for line in lines:
        if not line.startswith('CLASS '):continue
        parts=line.split();z=list(map(int,parts[1:-2]));assert len(z) in (9,10)
        data.append(reconstruct(z))
    assert len(data)==len(set(data))
    if require_exhausted:
        assert lines[-1].startswith('EXHAUSTED '),lines[-1]
        assert int(lines[-1].split('classes=')[1])==len(data)
    for a,s,d in sorted(data,key=lambda x:(x[0][-1],x[0])):print(a,s,d)
    print('CLASSES',len(data),'DIAMETERS',dict(sorted(Counter(a[-1] for a,s,d in data).items())))
    print('SURPLUS',dict(sorted(Counter(s-d for a,s,d in data).items())))
    return data
if __name__=='__main__':main(sys.argv[1], '--partial' not in sys.argv[2:])
