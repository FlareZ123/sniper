#!/usr/bin/env python3
"""Exact bounded mixed-ear path first-jet certificate; see the linked proof.

Each word encodes all interior updates and a virtual final update chosen by
which ray the nonstraddling terminal pair retains. Diagonal masks range over
all nonempty subsets, not merely masks realized at an actual cutoff.
"""
from itertools import product, combinations
from argparse import ArgumentParser

def add(a,b):
    return tuple(x+y for x,y in zip(a,b))

def scale(n,a):
    return tuple(n*x for x in a)

def sum4(seq):
    s=(0,0,0,0)
    for a in seq:
        s=add(s,a)
    return s

def proportional(a,b):
    return all(a[i]*b[j]==a[j]*b[i]
               for i,j in combinations(range(len(a)),2))

def path(word):
    p,q=(1,0),(0,1)
    D,A,R=[],[],[]
    for step in word:
        r=add(p,q)
        assert p[0]*q[1]-p[1]*q[0]==1
        D.append(r+add(p,scale(-1,q)))
        if step=='p':
            R.append(p)
            A.append(scale(2,r)+scale(-2,q))
            q=r
        else:
            R.append(q)
            A.append(scale(2,r)+scale(2,p))
            p=r
    return D,A,R

def discrepancy(A,R,w):
    vals=[sum(x*y for x,y in zip(r,w)) for r in R]
    return sum4(scale(v*v*(v*v-1),a) for v,a in zip(vals,A))

def check(nmax):
    total=0
    for n in range(1,nmax+1):
        stars=collinear=noncollinear=masks=0
        for word in product('pq',repeat=n):
            D,A,R=path(word)
            ds=[discrepancy(A,R,w) for w in [(1,0),(0,1),(1,1)]]
            if all(not any(d) for d in ds):
                assert len(set(word))==1, word
                stars+=1
                continue
            if any(not proportional(a,b) for a,b in combinations(ds,2)):
                noncollinear+=1
                continue
            collinear+=1
            for bits in product((0,1),repeat=n):
                if not any(bits):
                    continue
                masks+=1
                L=sum4(d for d,m in zip(D,bits) if m)
                assert L[0]>0 and L[1]>0
                assert any(not proportional(d,L) for d in ds), (word,bits,ds,L)
        assert stars+collinear+noncollinear==2**n
        total+=2**n-stars
        print(f'N={n}: stars={stars}, noncollinear={noncollinear}, '
              f'collinear={collinear}, explicit masks={masks}')
    print(f'PASS: {total} nonstar path words, N<= {nmax}')

if __name__=='__main__':
    parser=ArgumentParser()
    parser.add_argument('--max-n',type=int,default=10)
    args=parser.parse_args()
    assert 1<=args.max_n<=20
    check(args.max_n)
