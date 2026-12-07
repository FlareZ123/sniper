#!/usr/bin/env python3
"""Exact certificate: 3 weighted indicator moment atoms, locality 7.
No external libraries. A PSD check is a recursive exact Schur complement.
"""
from itertools import combinations_with_replacement, permutations
from math import gcd
from functools import reduce

K=7
Z=[tuple((mask>>j)&1 for j in range(3)) for mask in range(1,8)]
M=[[sum(a*b for a,b in zip(z,w)) for w in Z] for z in Z]
WEIGHTS=[(1,1,1),(1,1,2),(1,2,2),(2,2,3),(2,3,3),(3,3,4),(3,4,4),(4,4,5),(4,5,5),
 (5,5,6),(5,6,6),(6,7,7),(7,7,8),(7,8,8),(7,8,9),(7,9,8),(8,9,9),(9,8,9),
 (9,9,10),(9,10,11),(9,11,11),(10,10,11),(11,12,11),(12,13,14),(12,14,13),(19,20,20),
 (22,22,21),(108,120,125)]

def comps(total,k):
    if k==1:
        yield (total,);return
    for a in range(total+1):
        for b in comps(total-a,k-1):yield (a,)+b

def psd_int(A):
    while A:
        d=A[0][0];v=A[0][1:]
        if d<0:return False
        if d==0:
            if any(v):return False
            A=[r[1:] for r in A[1:]]
        else:
            A=[[d*A[i+1][j+1]-v[i]*v[j] for j in range(len(v))] for i in range(len(v))]
            h=reduce(gcd,(x for row in A for x in row),0)
            if h>1:A=[[x//h for x in row] for row in A]
    return True

# Integer pair a+b sqrt(30). No division, except optional positive common integer factors.
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def sub(x,y):return (x[0]-y[0],x[1]-y[1])
def mul(x,y):return (x[0]*y[0]+30*x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def sign(x):
    a,b=x
    if a==0:return (b>0)-(b<0)
    if b==0:return (a>0)-(a<0)
    if a>0 and b>0:return 1
    if a<0 and b<0:return -1
    s=(a*a>30*b*b)-(a*a<30*b*b)
    return s if a>0 else -s

def psd_quad(A):
    while A:
        d=A[0][0];v=A[0][1:];sd=sign(d)
        if sd<0:return False
        if sd==0:
            if any(x!=(0,0) for x in v):return False
            A=[r[1:] for r in A[1:]]
        else:
            A=[[sub(mul(d,A[i+1][j+1]),mul(v[i],v[j])) for j in range(len(v))] for i in range(len(v))]
            h=reduce(gcd,(q for row in A for x in row for q in x),0)
            if h>1:A=[[(a//h,b//h) for a,b in row] for row in A]
    return True

def local_matrix(groups,w):
    # w is weight per mask; index 0 is the odd center.
    c=groups[0];a=[M[c][j] for j in groups];wc=w[c]
    A=[[2*wc*M[i][j] for j in groups] for i in groups]
    for i in range(K):
        A[0][i]+=10*wc*a[i];A[i][0]+=10*wc*a[i]
    A[0][0]+=8*wc*M[c][c]
    for i,g in enumerate(groups[1:],1):
        for j in range(K):
            A[i][j]+=2*w[g]*a[j];A[j][i]+=2*w[g]*a[j]
        A[i][i]+=8*w[g]*a[i]
    return A

def weights_by_mask(w):return [sum(a*b for a,b in zip(z,w)) for z in Z]

def census():
    types=[];R=[]
    for c in range(7):
        for tail in combinations_with_replacement(range(7),6):
            gs=(c,)+tail;types.append(gs);R.append(tuple(gs.count(j) for j in range(7)))
    assert len(types)==6468
    # all count vectors, one representative under S_3 on atom labels
    perms=[]
    for p in permutations(range(3)):
        perms.append(tuple(sum(1<<p[j] for j in range(3) if mask>>j&1)-1 for mask in range(1,8)))
    C=[c for c in comps(17,7) if all(c<=tuple(c[j] for j in p) for p in perms)]
    assert len(C)==17739
    # pack availability in bitsets; exact, not a floating test
    flags=[[sum(1<<i for i,r in enumerate(R) if r[g]<=d) for d in range(8)] for g in range(7)]
    alive=[]
    for c in C:
        b=(1<<len(types))-1
        for j,d in enumerate(c):b&=flags[j][min(7,d)]
        alive.append((c,b))
    totals=0
    for w in WEIGHTS:
        wm=weights_by_mask(w);bad=0;tested=0
        # Only test types available in at least one remaining design.
        union=0
        for _,b in alive:union|=b
        while union:
            bit=union&-union;union-=bit;i=bit.bit_length()-1
            tested+=1
            if not psd_int(local_matrix(types[i],wm)):bad|=bit
        old=len(alive);alive=[(c,b) for c,b in alive if b&bad];totals+=tested
        print(w,old-len(alive),'covered;',len(alive),'remain;',tested,'exact tests',flush=True)
    assert len(alive)==1 and alive[0][0]==(5,5,1,6,0,0,0),[c for c,_ in alive]
    c,b=alive[0];wm0=weights_by_mask((5,5,0));wm1=weights_by_mask((0,0,1));tested=0
    while b:
        bit=b&-b;b-=bit;i=bit.bit_length()-1
        A=local_matrix(types[i],wm0);B=local_matrix(types[i],wm1)
        assert psd_quad([list(zip(a,z)) for a,z in zip(A,B)]),types[i]
        tested+=1
    print('sqrt(30) boundary:',tested,'exact tests; total',totals+tested,'PASS',flush=True)

if __name__=='__main__':census()
