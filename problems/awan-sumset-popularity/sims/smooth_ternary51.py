#!/usr/bin/env python3
"""Exact smooth-ternary restriction certificates for bounded minimum fans.

The sign/cutoff overcount is A7's five_minima7.model, generalized in M.
We retain all Farey fans (no convex-hull/feasible_fan pruning) and only
supports of at most five occupied row sectors. Each successful certificate
is a full-rank degree-7 multiplication matrix for three cubic derivatives
over a small prime field. This implies a smooth ternary restriction over Q.
Failed searches are explicitly reported, never called singularity proofs.
"""
import argparse
import hashlib
import itertools as it
import json
import random
from collections import Counter
from math import factorial
from pathlib import Path
import numpy as np
import five_fan7 as base
import five_minima7

PRIMES = (1009, 1013, 1019, 1021, 1031, 1033)
def mons(n):
    return [(i,j,n-i-j) for i in range(n+1) for j in range(n-i+1)]
M4, M3, M7 = mons(4), mons(3), mons(7)
MULTI4 = [factorial(4)//(factorial(i)*factorial(j)*factorial(k)) for i,j,k in M4]
IX4 = {e:i for i,e in enumerate(M4)}
IX7 = {e:i for i,e in enumerate(M7)}
# Each column is a partial derivative times one degree-four monomial.
MAP = []
for ax in range(3):
    for mult in M4:
        cols = []
        for e in M3:
            src = list(e)
            src[ax] += 1
            dst = tuple(a+b for a,b in zip(e,mult))
            cols.append((IX7[dst], IX4[tuple(src)], src[ax]))
        MAP.append(cols)

def rank_mod(A,p):
    A = A.copy() % p
    n,m = A.shape
    r = 0
    for j in range(m):
        ix = np.flatnonzero(A[r:,j])
        if not len(ix):
            continue
        i = r+int(ix[0])
        if i!=r:
            A[[r,i]] = A[[i,r]]
        A[r,j:] = A[r,j:]*pow(int(A[r,j]),-1,p) % p
        if r+1<n:
            A[r+1:,j:] = (A[r+1:,j:] - A[r+1:,j,None]*A[r,None,j:]) % p
        r += 1
        if r==n:
            return r
    return r

def cert_matrix(fs, dirs, p):
    alpha = [(tuple(sum(x*y for x,y in zip(f,d))%p for d in dirs), c)
             for f,c in fs]
    co = [mul*sum(c*pow(a,i,p)*pow(b,j,p)*pow(d,k,p)
                    for (a,b,d),c in alpha)%p
          for (i,j,k),mul in zip(M4,MULTI4)]
    A=np.zeros((len(M7),3*len(M4)),dtype=np.int64)
    for j,col in enumerate(MAP):
        for i,k,m in col:
            A[i,j]=m*co[k]%p
    return A

def search(fs,trials):
    d=len(fs[0][0])
    # Deterministic independent seed for this exact form list.
    seed=int.from_bytes(hashlib.sha256(repr(fs).encode()).digest()[:8],"big")
    rng=random.Random(seed)
    for i in range(trials):
        p=PRIMES[i%len(PRIMES)]
        dirs=tuple(tuple(rng.randrange(p) for _ in range(d)) for _ in range(3))
        if rank_mod(cert_matrix(fs,dirs,p),p)==len(M7):
            return p,dirs,i+1
    return None

def run(lo,hi,trials,out):
    base.model=five_minima7.model
    certs=[]
    fails=[]
    for M in range(lo,hi+1):
        stat=Counter()
        cache={}
        for P in base.fans(M):
            for m in range(2,min(5,2*M)+1):
                for ss in it.combinations(range(2*M),m):
                    if M not in ss or any(set(ss)<=set((a+j)%(2*M)
                       for j in range(M)) for a in range(2*M)):
                        continue
                    for fs,on in base.expressions(P,ss):
                        key=tuple(sorted(fs.items()))
                        if key not in cache:
                            cache[key]=search(key,trials) if base.R(list(fs))>=3 else None
                        cert=cache[key]
                        cat=base.criterion(fs) or 'residual'
                        rank=base.R(list(fs))
                        stat['total']+=1
                        stat['pass' if cert else 'unresolved']+=1
                        stat[(cat,rank,'pass' if cert else 'unresolved')]+=1
                        if cert:
                            certs.append({'M':M,'P':P,'support':ss,'fs':key,
                              'prime':cert[0],'directions':cert[1]})
                        else:
                            fails.append({'M':M,'P':P,'support':ss,'fs':key,
                              'rank':rank,'criterion':cat,'on':sorted(on)})
        print('M',M,'unique forms',len(cache),'totals',
              {str(k):v for k,v in sorted(stat.items(),key=lambda z:str(z[0]))},flush=True)
    # Store every distinct certificate and all failures for independent replay.
    uniq={}
    for c in certs:
        uniq[(c['M'],repr(c['fs']))]=c
    out.mkdir(parents=True,exist_ok=True)
    (out/'smooth-certificates.json').write_text(json.dumps(list(uniq.values()),separators=(',',':')))
    (out/'smooth-unresolved.json').write_text(json.dumps(fails,separators=(',',':')))
    print('distinct certified',len(uniq),'unresolved patterns',len(fails),flush=True)
    for x in fails[:20]:
        print('UNRESOLVED',json.dumps(x,separators=(',',':')),flush=True)
    # Replay every successful certificate, independently of the search branch.
    for c in uniq.values():
        p=c['prime']
        assert rank_mod(cert_matrix(c['fs'],c['directions'],p),p)==len(M7)
    print('REPLAY PASS',len(uniq),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--lo',type=int,default=4)
    ap.add_argument('--hi',type=int,default=5)
    ap.add_argument('--trials',type=int,default=12)
    ap.add_argument('--out',type=Path,default=Path('smooth-ternary-results'))
    a=ap.parse_args()
    run(a.lo,a.hi,a.trials,a.out)
