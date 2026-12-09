#!/usr/bin/env python3
"""Propose symmetric equilateral-triangle measures and verify exact rational energy bounds."""
from itertools import permutations
from math import isqrt
from pathlib import Path
import argparse,json

def orbit(v):return sorted(set(permutations(v)))
def reps(m):return [(a,b,m-a-b) for a in range(m+1) for b in range(a,m+1) if b<=m-a-b]
def propose(m,D):
    import numpy as np
    from scipy.linalg import solve
    p=np.asarray(reps(m));K=np.zeros((len(p),len(p)))
    for perm in permutations(range(3)):
        x=p[:,None,0]-p[None,:,perm[0]];y=p[:,None,1]-p[None,:,perm[1]]
        K+=np.sqrt(3*(x*x+y*y+x*y))/m
    K/=6
    w=solve(K,np.ones(len(p)),assume_a='sym');w/=w.sum();sizes=[len(orbit(v)) for v in p]
    q=[int(round(x*D/s)) for x,s in zip(w,sizes)]
    if 1 in sizes:
        i=sizes.index(1);q[i]+=D-sum(s*x for s,x in zip(sizes,q))
    else:
        i=sizes.index(3);r=D-sum(s*x for s,x in zip(sizes,q));assert r%3==0;q[i]+=r//3
    print('proposal',m,'orbits',len(p),'energy',w@K@w,'TV',sum(abs(w)),flush=True)
    return {'m':m,'denominator':D,'weights':q}
def certify(data):
    m,D,q=data['m'],data['denominator'],data['weights'];p=reps(m)
    assert type(m)==int and m>=1 and type(D)==int and D>0 and len(q)==len(p) and all(type(x)==int for x in q)
    O=[orbit(v) for v in p];size=list(map(len,O));assert sum(s*x for s,x in zip(size,q))==D
    A=[0]*(3*m*m+1)
    for i,(x,y,z) in enumerate(p):
        for j in range(i,len(p)):
            c=q[i]*q[j]*size[i]*(1 if i==j else 2)
            if not c:continue
            for u,v,w in O[j]:
                d=x-u;e=y-v;A[3*(d*d+e*e+d*e)]+=c
    assert sum(A)==D*D
    B=10**30;lo=hi=0
    for n,c in enumerate(A):
        if not c:continue
        z=isqrt(n*B*B);Z=z if z*z==n*B*B else z+1
        lo+=c*(z if c>0 else Z);hi+=c*(Z if c>0 else z)
    den=D*D*m*B;scale=10**12
    l=lo*scale//den;h=-((-hi*scale)//den);fmt=lambda x:f'{x//scale}.{x%scale:012d}'
    print(f'certified m={m}, orbits={len(p)}, TV={sum(s*abs(x) for s,x in zip(size,q))/D:.8g}, energy in [{fmt(l)}, {fmt(h)}]')
    return l,h
def main():
    p=argparse.ArgumentParser();p.add_argument('file',type=Path);p.add_argument('--propose',type=int);a=p.parse_args()
    if a.propose:
        v=propose(a.propose,6*10**12);a.file.write_text(json.dumps(v,separators=(',',':'))+'\n')
    else:v=json.loads(a.file.read_text())
    certify(v)
if __name__=='__main__':main()
