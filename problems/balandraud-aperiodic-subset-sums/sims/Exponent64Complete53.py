#!/usr/bin/env python3
"""Replay the exact exponent-64 finite reduction and grouped signed census.
Requires Python 3 and g++ C++17; default runs every surviving profile.
Dependencies are in relative-derivative-agent53.md and exponent-sixty-four-agent53.md.
"""
from HigherPowerFast53 import run, extraction, census_args
from Exponent64Reduction53 import cutoff64
from collections import Counter
from pathlib import Path
import subprocess,tempfile,sys

def weighted(x,j):
    r,m,M,f,p=x;e=1<<f[0];Q=M//(1<<r[0]);P=1<<sum(r[1:j+1]);L=Q//P
    n,s=divmod(m,L)
    W=(L-s)*n*(n-1)//2+s*n*(n+1)//2
    old=1;U=0;A=0
    for i in range(1,j+1):
        cur=old*(1<<r[i]);ni=cur-old;allow=old*((1<<f[i])-1)
        A+=allow;U+=(ni-allow)*((1<<i)-1);old=cur
    # Integer floor of each removed-pair upper bound is still an upper bound.
    return W-(e-1)*m//2-m*e*A//2>e*U

def reduce():
    cutoff64()
    xs=run(6,22000)
    assert len(xs)==48
    ys=[];c=Counter()
    for x in xs:
        r,m,M,f,p=x;rr=f[0]
        for j in range(1,len(r)):
            cost=2*(1<<j)
            if weighted(x,j) and p>cost+2*(rr-1) and extraction(x,cost+2*rr,rr+1):
                c[j]+=1;break
        else:ys.append(x)
    assert c==Counter({2:11}) and len(ys)==37
    zs=[]
    for i,x in enumerate(ys):
        r,m,M,f,p=x
        if f[0]==2:continue # A94 all-cardinality E<=2
        if M==2048:
            assert r==(2,2,2,2,2,1) and f==(1,1,1,1,1,0,0)
            assert (m,p) in ((89,40),(90,39))
            continue # strict slack-three theorem, including derivative equality exclusion
        zs.append((i,x))
    assert len(zs)==18
    return zs

def args(x):
    r,m,M,f,p=x
    flags=[int(p>2*q+2*(f[0]-1) and extraction(x,2*q+2*f[0],f[0]+1)) for q in (2,4)]
    return census_args(x)+list(map(str,flags))

def main():
    rows=reduce()
    with tempfile.TemporaryDirectory() as d:
        src=Path(__file__).with_name('Grouped64Self53.cpp')
        executables={}
        for i,x in rows:
            if len(sys.argv)>1 and i not in set(map(int,sys.argv[1:])):continue
            maxg=max(512,x[2])
            if maxg not in executables:
                exe=str(Path(d)/('census'+str(maxg)))
                subprocess.run(['g++','-std=c++17','-O3','-march=native','-DMAXG='+str(maxg),str(src),'-o',exe],check=True)
                executables[maxg]=exe
            a=args(x)
            print('profile',i,*a,flush=True)
            out=subprocess.check_output([executables[maxg]]+a,text=True)
            print(out,end='',flush=True)
            assert 'found=0' in out
    print('All requested grouped profiles excluded.',flush=True)
if __name__=='__main__':main()
