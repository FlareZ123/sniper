#!/usr/bin/env python3
"""Finite-field projective Kaczmarz walk; no floating-point projection.
See ../im-results/generic-law-unleased-20261203.md for proof and limitations.
"""
import argparse
import collections
import random
import time
import gzip
import json
import math
import os
import secrets


def trial(m, r, h, p, rng, v=None):
    if v is None:
        v = [[rng.randrange(p) for _ in range(r)] for _ in range(m)]
    g = [[sum(a*b for a,b in zip(u,w)) % p for w in v] for u in v]
    pairs = [(i,j) for i in range(m) for j in range(m) if i!=j]
    if any(not g[i][i] for i in range(m)):
        return 'bad', 0
    def kind(i,j):
        d = g[i][j]
        if not d: return 0
        return 1 if (g[i][i]*g[j][j]-d*d)%p==0 else 2
    k = [[kind(i,j) if i!=j else 1 for j in range(m)] for i in range(m)]
    bad = sum(k[i][j]==2 for i in range(m) for j in range(i))
    for t in range(h+1):
        if not bad:
            remaining = set(range(m)); counts=[]
            while remaining:
                i=min(remaining); block={j for j in remaining if k[i][j]==1}
                if any(k[j][l]!=1 for j in block for l in block): return 'bad',t
                if any(k[j][l]!=0 for j in block for l in remaining-block): return 'bad',t
                counts.append(len(block));remaining-=block
            if len(counts)!=r:return 'bad',t
            return tuple(sorted(counts, reverse=True)),t
        if t==h: break
        i,j=pairs[rng.randrange(len(pairs))]
        if k[i][j]!=2:continue
        ni=g[i][i]; nj=g[j][j]; d=g[i][j]
        for l in range(m):
            if l!=j:
                g[j][l]=g[l][j]=(ni*g[j][l]-d*g[i][l])%p
        g[j][j]=(ni*(ni*nj-d*d))%p
        if not g[j][j]:return 'bad',t+1
        for l in range(m):
            if l!=j:
                old=k[j][l];new=kind(j,l);k[j][l]=k[l][j]=new
                bad+=(new==2)-(old==2)
    return 'censored',h


def main():
    a=argparse.ArgumentParser();a.add_argument('--m',type=int,default=5);a.add_argument('--r',type=int,default=3);a.add_argument('--h',type=int,default=240);a.add_argument('--n',type=int,default=1000);a.add_argument('--seed',type=int,default=20261203);a.add_argument('--prime-exp',type=int,default=521,choices=[127,521,607,1279,2203,2281]);args=a.parse_args()
    p=2**args.prime_exp-1;rng=random.Random(args.seed);counts=collections.Counter();times=collections.Counter();start=time.monotonic()
    for _ in range(args.n):
        label,t=trial(args.m,args.r,args.h,p,rng);counts[label]+=1;times[label]+=t
    print(vars(args));print('counts',dict(counts));print('time sums',dict(times));print('elapsed seconds',round(time.monotonic()-start,3));print('evaluation error bound CONDITIONAL on no bad-prime reduction',float(min(1,2*args.m**2*(3**(args.h+1)-1)/p)))


def probable_prime(b, rounds, rng):
    while True:
        p = 2**b + rng.randrange(2**b)
        if p%2==0: continue
        d=p-1; s=0
        while d%2==0: d//=2; s+=1
        for _ in range(rounds):
            a=rng.randrange(2,p-1); x=pow(a,d,p)
            if x in (1,p-1): continue
            for _ in range(s-1):
                x=x*x%p
                if x==p-1: break
            else: break
        else: return p


class Word:
    def __init__(self, data): self.data=iter(data)
    def randrange(self, n):
        x=next(self.data)
        assert 0<=x<n
        return x


def random_word(h, M):
    assert 1<=M<=256
    limit=256//M*M
    data=bytearray()
    while len(data)<h:
        data.extend(x%M for x in os.urandom(h-len(data)+32) if x<limit)
    return bytes(data[:h])


def random_experiment(n, h, b, path):
    m,r,rounds=5,3,80
    rng=secrets.SystemRandom()
    p=probable_prime(b,rounds,rng)
    v=[[rng.randrange(p) for _ in range(r)] for _ in range(m)]
    header={'m':m,'r':r,'h':h,'n':n,'b':b,'rounds':rounds,'p':p,'v':v}
    counts=collections.Counter(); times=collections.Counter()
    start=time.monotonic()
    with gzip.open(path,'wb',compresslevel=3) as f:
        f.write((json.dumps(header)+'\n').encode())
        for _ in range(n):
            word=random_word(h,m*(m-1)); f.write(word)
            label,t=trial(m,r,h,p,Word(word),v);counts[label]+=1;times[label]+=t
    print(json.dumps(header));print('counts',dict(counts));print('time sums',dict(times))
    C=m*m*(3**(h+1)-1)
    err= n*C*(2+5*math.log(2*r)/3)/2**b + 4.0**(-rounds)*5*b*math.log(2)/3
    print('joint arithmetic failure probability upper bound',err)
    print('elapsed seconds',round(time.monotonic()-start,3))


def replay(path):
    counts=collections.Counter();times=collections.Counter()
    with gzip.open(path,'rb') as f:
        d=json.loads(f.readline());m,r,h,p,v=(d[k] for k in ('m','r','h','p','v'))
        for _ in range(d['n']):
            word=f.read(h);assert len(word)==h
            label,t=trial(m,r,h,p,Word(word),v);counts[label]+=1;times[label]+=t
        assert not f.read(1)
    print(json.dumps(d));print('counts',dict(counts));print('time sums',dict(times))


if __name__=='__main__':
    import sys
    if len(sys.argv)>1 and sys.argv[1]=='random':
        random_experiment(int(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]),sys.argv[5])
    elif len(sys.argv)>1 and sys.argv[1]=='replay':replay(sys.argv[2])
    else:main()
