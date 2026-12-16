#!/usr/bin/env python3
"""Exact scalar/mixed C5 census and triple-extra elementary C5^2 packing exclusion.
Run with Python 3 and g++ (C++17); no third-party packages required.
"""
from collections import Counter, defaultdict
from itertools import product
from pathlib import Path
from tempfile import TemporaryDirectory
from math import comb
import re, subprocess
from central39_c7_c14_agent52 import incidence, primary_lift

N=comb(78,39)
SCALARS=((18,15,15,15,15),(17,16,15,15,15),(16,16,16,15,15))
H=list(product(range(5),repeat=2))
FORMS=[(1,t) for t in range(5)]+[(0,1)]

def canonical(n):
    return min(tuple(n[(u*x+v)%5] for x in range(5)) for u in range(1,5) for v in range(5))

def signed_profiles(s):
    ans=defaultdict(list); raw=Counter()
    for line in s.splitlines():
        tag,*b=map(int,line.split()); a=SCALARS[tag-1]
        assert len(b)==5 and sum(b) in (15,31) and all(0<=x<=y for x,y in zip(b,a))
        n=[0]*10
        for x in range(5):
            n[x+5*(x%2)]=a[x]-b[x];n[x+5*(1-x%2)]=b[x]
        ids,D=incidence(n)
        raw[tag]+=1
        if primary_lift(n,ids,D,2,4):ans[tag,sum(b)].append(tuple(b))
    assert raw=={1:152,2:13,3:146}
    assert {k:len(v) for k,v in ans.items()}=={(1,15):36,(1,31):110,(2,15):1,(2,31):3,(3,15):32,(3,31):97}
    sym=lambda b:b[1]==b[4] and b[2]==b[3]
    assert all(sym(b) for b in ans[1,15])
    asym=[b for b in ans[1,31] if not sym(b)]
    assert sorted(asym)==[(9,5,5,6,6),(9,5,6,5,6),(9,6,5,6,5),(9,6,6,5,5)]
    # Any asymmetric elementary triple-extra array has precisely five asymmetric
    # directions by Parseval. The unique symmetric direction can be y=0.
    # Its central line sum is 31+5*b(0)-45; only 1,11 survive, and 1 is
    # impossible because b(0)>=3 in that case. Check remaining exact arrays.
    assert {b[0] for b in ans[1,31] if sym(b) and b[0] in (1,6,11,16)}=={1,11}
    sym11=[b for b in ans[1,31] if sym(b) and b[0]==11]
    triples=[]
    for rows in product(asym,repeat=5):
        for row in sym11:
            vals=[sum(b[(u*x+v*y)%5] for b,(u,v) in zip(rows+(row,),FORMS))-31 for x,y in H]
            if any(z%5 or z<0 or z>5*(6 if i==0 else 3) for i,z in enumerate(vals)):continue
            b=tuple(z//5 for z in vals)
            assert sum(b)==31 and sum(b[i]!=b[H.index((-x%5,-y%5))] for i,(x,y) in enumerate(H))==4
            triples.append(b)
    assert len(set(triples))==len(triples)==12
    print('C10 exact/lift survivors:',dict(raw),{k:len(v) for k,v in ans.items()},'; 12 normalized asymmetric elementary profiles')
    return ans

def rank_mod(A,p,d):
    A=[list(row) for row in A];k=0
    for j in range(d):
        i=next((i for i in range(k,len(A)) if A[i][j]%p),None)
        if i is None:continue
        A[i],A[k]=A[k],A[i];v=pow(A[k][j]%p,-1,p)
        A[k]=[x*v%p for x in A[k]]
        for i in range(k+1,len(A)):
            c=A[i][j]%p
            if c:A[i]=[(x-c*y)%p for x,y in zip(A[i],A[k])]
        k+=1
    return k

def residual_packing(s):
    labels=[(1,0),(2,0)]+[(x,y) for y in (1,2) for x in range(5)]
    X=list(product(range(2),repeat=12))
    xy=[tuple(sum(b[i]*labels[i][j] for i in range(12))%5 for j in (0,1)) for b in X]
    count=0;patterns=0
    for line in s.splitlines():
        if not line.startswith('PASS projection'):continue
        a=list(map(int,re.findall(r'\d+',line.replace('row1','row').replace('row2','row'))))
        assert len(a)==11 and all(0<=v<8 for v in a[:-1]) and 0<a[-1]<256
        patterns+=1
        for t in range(8):
            if not (a[-1]>>t&1):continue
            z=[1,2*t+1]+[2*i for i in a[:-1]]
            groups=defaultdict(list)
            for b,(x,y) in zip(X,xy):groups[x,y,sum(u*v for u,v in zip(b,z))%16].append(b)
            assert max(map(len,groups.values()))<=11
            eq=[[sum(b[j] for b in v)%11 for j in range(12)] for v in groups.values() if len(v)==11]
            assert rank_mod(eq,11,12)==12
            count+=1
    assert (patterns,count)==(52,100)
    print('Packing: 52 patterns, 100 projections; all full-fibre equations have rank 12 over F11. PASS')

def main():
    assert N==27217014869199032015600 and N%4400==0 and N%32 and N%125
    here=Path(__file__).resolve().parent
    with TemporaryDirectory() as d:
        def run(name):
            exe=Path(d)/name
            subprocess.run(['g++','-O3','-std=c++17',str(here/(name+'.cpp')),'-o',str(exe)],check=True)
            return subprocess.run([str(exe)],capture_output=True,text=True,check=True)
        a=run('central39_scalar5_agent52'); print(a.stderr,end='')
        ns=[tuple(map(int,l.split())) for l in a.stdout.splitlines()]
        assert len(ns)==3 and set(ns)=={canonical(n) for n in SCALARS}
        for n in ns:incidence(n)
        b=run('central39_c10_agent52'); print(b.stderr,end='');signed_profiles(b.stdout)
        c=run('central39_pack5_agent52');print(c.stdout,end='')
        assert c.stdout.strip()=='range 0 32768 rows 3344 tested 109576192 passes 52'
        residual_packing(c.stderr)
if __name__=='__main__':main()
