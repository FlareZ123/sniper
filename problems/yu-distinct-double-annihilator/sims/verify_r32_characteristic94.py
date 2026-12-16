#!/usr/bin/env python3
"""Independent exact regression over F_(p^2), not proof of the threshold.

Checks actual multiplication matrices in boundary characteristics, including
all five-node subsets of F_9, additive-coset structured F_25 profiles, and
random profiles with or without a zero node. Pure finite-field operations.
"""
import itertools
import random
import numpy as np


def verify(p,n,configs):
    d=next(x for x in range(2,p) if pow(x,(p-1)//2,p)==p-1)
    x=np.arange(p*p); a=x%p; b=x//p
    add=((a[:,None]+a[None,:])%p)+p*((b[:,None]+b[None,:])%p)
    neg=((-a)%p)+p*((-b)%p)
    mul=((a[:,None]*a[None,:]+d*b[:,None]*b[None,:])%p)+p*((a[:,None]*b[None,:]+b[:,None]*a[None,:])%p)
    inv=np.zeros(p*p,dtype=int)
    for i in range(1,p*p):
        inv[i]=np.flatnonzero(mul[i]==1)[0]
    k=(n-3)//2
    cs=list(itertools.combinations(range(n),k))
    rs=list(itertools.combinations(range(n),k+3))
    ri={r:i for i,r in enumerate(rs)}
    loc=[]
    for j,C in enumerate(cs):
        for T in itertools.combinations(sorted(set(range(n))-set(C)),3):
            loc.append((ri[tuple(sorted(C+T))],j,*T))
    r,c,i,j,l=np.array(loc).T
    for t in configs:
        t=np.array(t)
        assert len(t)==len(set(t))==n
        A=np.zeros((2*len(rs),len(cs)),dtype=np.int16)
        A[r,c]=mul[2,add[add[mul[t[i],t[j]],mul[t[i],t[l]]],mul[t[j],t[l]]]]
        A[r+len(rs),c]=mul[2,add[add[t[i],t[j]],t[l]]]
        R=0
        for col in range(A.shape[1]):
            v=np.flatnonzero(A[R:,col])
            if not len(v): continue
            v=R+v[0]; A[[R,v]]=A[[v,R]]
            A[R]=mul[A[R],inv[A[R,col]]]
            if R+1<len(A):
                A[R+1:]=add[A[R+1:],neg[mul[A[R+1:,col,None],A[R]]]]
            R+=1
        assert R==len(cs),(p,n,t.tolist(),len(cs)-R)
    print('PASS',p,n,len(configs),flush=True)
    return len(configs)


def random_profiles(p,n,count):
    rng=random.Random(92032+n)
    return [rng.sample(range(1,p*p),n) if i%2 else
            [0]+rng.sample(range(1,p*p),n-1) for i in range(count)]


if __name__=='__main__':
    total=verify(3,5,list(itertools.combinations(range(9),5)))
    p=5
    sets=[]
    for off in range(0,p*p,p):
        for off2 in range(off+p,p*p,p):
            z=list(range(off,off+p))+list(range(off2,off2+p))
            sets.extend([[x for x in z if x!=r] for r in z])
    total+=verify(5,9,sets+random_profiles(5,9,12))
    total+=verify(5,7,random_profiles(5,7,20))
    total+=verify(7,11,random_profiles(7,11,12))
    print('PASS total',total,'boundary field profiles')
