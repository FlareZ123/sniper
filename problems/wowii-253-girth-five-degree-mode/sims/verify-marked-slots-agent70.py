#!/usr/bin/env python3
"""Solver-independent verifier for the finite girth-six marked-slot proof.
Compile the companion C++17 source, then run this script. Only stdlib is used.
All coefficients, multipliers and inequalities are exact integers.
"""
import argparse
import gzip
import json
from math import comb, isqrt
from pathlib import Path
import subprocess

HERE=Path(__file__).resolve().parent

def k4(k,j,r):
    q=j-r
    if 2*j<=k:
        return q*(4*j-3*k+2*k*(r>=2))-q*max(0,k-4*q)
    return q*(4*j-k+k*(r>=2))-q*max(0,2*k-4*q)

def check_case(k,t,c,weights):
    """Rows are A*x + a*F <= b, with F=F_H; x>=0."""
    assert 2<=k<=1023 and 2<=t<=k
    assert 1<=c<=min((k-1)//3,(t-2)//2)
    B=t-1
    fmax=min(k+comb(t,2),t+isqrt(t*k*(k-1)),t*(k-1))
    cols=[(j,r,m) for j in range(1,k-c+1)
          for r in range(1,min(c,j,k-j)+1)
          for m in range(min(r,t)+1)]
    rhs=af=0
    ac=[0]*len(cols)
    assert weights
    for name,y in weights.items():
        assert type(y) is int and y>0
        if name=='marklower':
            a,b=-1,-k*t
            coeff=lambda j,r,m:-m
        elif name=='numlower':
            a,b=0,-(B*k-B*t//2)
            coeff=lambda j,r,m:-1
        elif name=='moment':
            a,b=0,0
            coeff=lambda j,r,m:k4(k,j,r)
        elif name.startswith('hall'):
            d=int(name[4:]); assert 1<=d<=k
            a,b=0,0
            coeff=lambda j,r,m:(j-r)*(int(j+r-1>=d)-int(j+r-1<=k-d))
        elif name=='quadcover':
            a,b=0,(k-1)*(c*(k*t-t)-max(0,t-c)**2)
            coeff=lambda j,r,m:c*(m*(j-1)+(k-2)*m*(m-1))
        elif name.startswith('quadratic'):
            s=int(name[9:]); assert s>=0
            a,b=4*(k-1)*s,4*(k-1)*(k*t-t)+(k-1)*k*s*s
            coeff=lambda j,r,m:4*(m*(j-1)+(k-2)*m*(m-1))
        elif name.startswith('deadline'):
            h,z,s=map(int,name[8:].split(','));assert h>=1 and 0<=z<=t and s>=0
            C=B*t*(k+h)-k*t*(t+1)//2+comb(z+1,3)-t*(t-1)//2-B*t
            a,b=4*(B*s-t),4*C+B*k*s*s
            coeff=lambda j,r,m:4*((2*B-t+z)*comb(m,2)-t*(m>h))
        else: raise ValueError(f'unknown row {name}')
        af+=y*a;rhs+=y*b
        for i,col in enumerate(cols):ac[i]+=y*coeff(*col)
    mins=[0]*(k-c+1)
    for (j,r,m),a in zip(cols,ac):mins[j]=min(mins[j],a)
    lower=B*sum(mins)+fmax*min(0,af)
    gap=lower-rhs
    assert gap>0,(k,t,c,gap)
    return gap

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--binary',type=Path,required=True,help='compiled finite marked-slot checker')
    p.add_argument('--certs',type=Path,default=HERE/'residual-marked-slots-agent70.json.gz')
    a=p.parse_args()
    lines=subprocess.check_output([str(a.binary.resolve())],text=True).splitlines()
    cheap,dual,left=map(int,lines[0].split())
    residual=[tuple(map(int,l.split())) for l in lines[1:]]
    assert (cheap,dual,left)==(300269,222415,69)
    assert cheap+dual+left==sum(k-1 for k in range(2,1024))
    assert len(residual)==left and len(set(residual))==left
    assert all(2<=t<=k<=1023 for k,t in residual)
    expected={(k,t,c) for k,t in residual
              for c in range(1,min((k-1)//3,(t-2)//2)+1)}
    with gzip.open(a.certs,'rt') as f: data=json.load(f)
    keys=[tuple(row[:3]) for row in data]
    assert len(keys)==len(set(keys))==len(expected)==154
    assert set(keys)==expected
    margins=[check_case(k,t,c,w) for k,t,c,w in data]
    print('PASS',cheap,'cheap pairs,',dual,'dual pairs,',left,'residual pairs;',
          len(margins),'exact positive residual gaps; min',min(margins))
if __name__=='__main__':main()
