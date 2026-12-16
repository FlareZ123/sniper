"""Finite diagnostics for the band-localization theorem (not its proof)."""
from random import Random
from itertools import permutations

def count(w,R=None):
    n=len(w)
    return sum(w[i]>w[j] for i in range(n) for j in range(i+1,min(n,i+R+1) if R is not None else n))

def split(w,D,R):
    deg=[0]*len(w)
    for i,x in enumerate(w):
        for j in range(i+1,min(len(w),i+R+1)):
            if x>w[j]:deg[i]+=1;deg[j]+=1
    high=[i for i,d in enumerate(deg) if d>=D]
    cuts=[-1]+high+[len(w)]
    runs=[w[i+1:j] for i,j in zip(cuts,cuts[1:])]
    for r in runs:
        assert all(r[i]<r[j] for i in range(len(r)) for j in range(i+2*D,len(r)))
    band=count(w,R)
    assert 2*(band-sum(count(r) for r in runs))>=D*len(high)
    return runs,len(high),band

def local(w,K,seed):
    s=0
    for k in range(1,K+1):
        for i in range(len(w)-k+1):
            v=w[i:i+k]
            z=seed+k
            for j in sorted(range(k),key=v.__getitem__):z=(z*31+j+1)%9973
            s+=z%7-3
    return s

if __name__=='__main__':
    rng=Random(55); checks=0
    for n in range(9):
        for w in permutations(range(n)):
            for D in (1,2,3):split(w,D,4*D);checks+=1
    for n in (20,50,100,200,500):
        for _ in range(30):
            w=list(range(n));rng.shuffle(w)
            if _%3==0:
                w=list(range(n))
                for j in range(n//4):
                    a,b=rng.sample(range(n),2);w[a],w[b]=w[b],w[a]
            for D in (2,4,8):
                runs,q,band=split(w,D,4*D)
                for K in (1,2,3,4):
                    H=local(w,K,55)
                    assert H>=sum(local(r,K,55) for r in runs)-3*K*(K+1)//2*q
                checks+=1
    for n in range(9):
        for w in permutations(range(n)):
            H=-sum(a>b for a,b in zip(w,w[1:]))-sum(a>b>c for a,b,c in zip(w,w[1:],w[2:]))
            assert count(w,2)+H>=0
    print('PASS',checks,'split-charge identities, local loss bounds and nonnegative test statistic')
