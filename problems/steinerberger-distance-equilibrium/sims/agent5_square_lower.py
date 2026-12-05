#!/usr/bin/env python3
"""Propose D4-invariant square measures with NumPy and certify rational weights.
Verification uses only integers, including outward square-root bounds.
"""
from math import isqrt
from pathlib import Path
import argparse,json

def orbit(i,j):return sorted({(s*a,t*b) for a,b in [(i,j),(j,i)] for s in (-1,1) for t in (-1,1)})
def reps(m):return [(i,j) for i in range(m+1) for j in range(i+1)]
def propose(m,D):
    import numpy as np
    from scipy.linalg import solve
    p=np.asarray(reps(m)); a,b=p.T
    K=np.zeros((len(p),len(p)))
    for i,j in [(a,b),(b,a)]:
        for s in (-1,1):
            for t in (-1,1):
                K+=np.hypot(a[:,None]-s*i[None,:],b[:,None]-t*j[None,:])
    K/=8*m
    w=solve(K,np.ones(len(p)),assume_a='sym');w/=w.sum()
    sizes=np.array([len(orbit(i,j)) for i,j in p])
    q=[int(round(x)) for x in w*D/sizes]
    q[0]=D-sum(len(orbit(*v))*x for v,x in zip(p[1:],q[1:]))
    print('proposal',m,'orbits',len(p),'energy',w@K@w,'TV',sum(abs(w)),flush=True)
    return {'m':m,'denominator':D,'weights':q}

def certify(data):
    m,D,q=data['m'],data['denominator'],data['weights'];p=reps(m)
    assert type(m)==int and m>=1 and type(D)==int and D>0 and len(q)==len(p) and all(type(x)==int for x in q)
    O=[orbit(*v) for v in p];size=list(map(len,O));assert sum(s*x for s,x in zip(size,q))==D
    A=[0]*(8*m*m+1)
    for i,(x,y) in enumerate(p):
        if not q[i]:continue
        for j in range(i,len(p)):
            if not q[j]:continue
            c=q[i]*q[j]*size[i]*(1 if i==j else 2)
            for u,v in O[j]:A[(x-u)**2+(y-v)**2]+=c
    assert sum(A)==D*D
    B=10**30;lo=hi=0
    for n,c in enumerate(A):
        if not c:continue
        z=isqrt(n*B*B);Z=z if z*z==n*B*B else z+1
        lo+=c*(z if c>0 else Z);hi+=c*(Z if c>0 else z)
    den=D*D*m*B;scale=10**12
    l=lo*scale//den;h=-((-hi*scale)//den)
    fmt=lambda x:f'{x//scale}.{x%scale:012d}'
    print(f'certified m={m}, orbits={len(p)}, TV={sum(s*abs(x) for s,x in zip(size,q))/D:.8g}, energy in [{fmt(l)}, {fmt(h)}]')
    return l,h

def main():
    p=argparse.ArgumentParser();p.add_argument('file',type=Path);p.add_argument('--propose',type=int);a=p.parse_args()
    if a.propose:
        v=propose(a.propose,10**12);a.file.write_text(json.dumps(v,separators=(',',':'))+'\n')
    else:v=json.loads(a.file.read_text())
    certify(v)
if __name__=='__main__':main()
