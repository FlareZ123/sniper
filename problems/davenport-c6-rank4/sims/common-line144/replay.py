#!/usr/bin/env python3
"""Rank-free common-line terminal: self-contained F5 arithmetic, no external packages.
Run: python replay.py [one-domains.txt zero-domains.txt]
The optional inputs are the A48/A47 raw endpoint domains (12 singleton labels,
then 12 length-prefixed domains per line), not the filtered pair domains.
Without them, the four universal projected-shape theorems and exception replay
are checked from the explicit statements below. With them, coverage is checked.
"""
from collections import Counter
from hashlib import sha256
from itertools import permutations, product
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
import sys

TYPES = (
    (1,1,5,5,25,25,31,31,26,26,30,30),
    (1,1,5,5,25,25,31,31,26,26,120,120),
    (1,1,5,20,25,25,34,121,29,101,30,30),
    (1,1,5,22,25,27,106,109,101,26,105,47),
)
EXCEPTION = ((1,), (5,), (25,), (34,), (125,), (131,), (226,),
             (155,), (126,), (130,), (130,525), (126,534))
EXPECTED = (269,168,527,1)
HASH = {256:'4db7383d4cb20555e451cd28fc0d2f02f0f72915c8d9052eaad9503178865f82',
        710:'4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376'}
POW = (1,5,25,125)
V = [tuple(a//p%5 for p in POW) for a in range(625)]
ADD = [[sum((x+y)%5*p for x,y,p in zip(a,b,POW)) for b in V] for a in V]
MUL = [[sum(k*x%5*p for x,p in zip(a,POW)) for a in V] for k in range(5)]
INV = (0,1,3,2,4)
PERMS = tuple(tuple(4*rperm[r]+(L[b]^s[r]) for r in range(3) for b in range(4))
    for rperm in permutations(range(3))
    for a,b in permutations(range(1,4),2) for L in [(0,a,b,a^b)]
    for s0,s1 in product(range(4),repeat=2) for s in [(s0,s1,s0^s1)])
assert len(set(PERMS)) == 576

def canon(u):
    """Coordinates in the first greedily selected basis; valid for rank 3."""
    span={0:0};d=0
    for a in u:
        if a in span: continue
        old=dict(span)
        for k in range(1,5):
            for b,c in old.items(): span[ADD[b][MUL[k][a]]]=c+k*5**d
        d+=1
    assert d==3 and len(span)==125
    return tuple(span[a] for a in u)

def canonical_lifts(u, ys):
    """Use only the binary symmetries preserving the projected GL3 shape.
    Reindex; the unique projected basis change restores u; shear and scale
    the last coordinate. The induced multiplicity profile is merely permuted.
    """
    perms=[p for p in PERMS if canon([u[j] for j in p])==u]
    pivot=[u.index(5**j) for j in range(3)]
    out=set()
    for y in ys:
        assert tuple(a%125 for a in y)==u
        x=[a//125 for a in y];best=None
        for p in perms:
            a=[x[j] for j in p];h=[a[j] for j in pivot]
            a=[(t-sum(hj*vj for hj,vj in zip(h,V[w])))%5 for t,w in zip(a,u)]
            inv=INV[next((t for t in a if t),1)]
            k=tuple(inv*t%5 for t in a)
            if best is None or k<best: best=k
        out.add(tuple(w+125*t for w,t in zip(u,best)))
    return sorted(out),len(perms)

def line(w):
    return MUL[INV[next(x for x in V[w] if x)]][w]

def project(a,w):
    j=next(j for j in range(4) if V[w][j])
    return ADD[a][MUL[-V[a][j]*INV[V[w][j]]%5][w]]

def verify_coverage(paths):
    seen=Counter();cache={};special=[];sizes=set()
    for path in paths:
        raw=Path(path).read_bytes();rows=raw.decode().splitlines();sizes.add(len(rows))
        assert sha256(raw).hexdigest()==HASH[len(rows)],path
        for ix,row in enumerate(rows):
            a=list(map(int,row.split()));y=a[:12];D=[];i=12
            while i<len(a):
                k=a[i];assert 1<=k<=5;D.append(tuple(a[i+1:i+1+k]));i+=1+k
            assert i==len(a) and len(D)==12 and all(z in d for z,d in zip(y,D))
            assert all(len(set(d))==len(d) and all(0<=z<625 for z in d) for d in D)
            dirs={line(ADD[z][MUL[4][d[0]]]) for d in D for z in d if z!=d[0]}
            assert all(len({line(ADD[z][MUL[4][d[0]]]) for z in d if z!=d[0]})<=1 for d in D)
            if len(dirs)!=1:
                special.append((len(rows),ix,tuple(D)));continue
            u=canon([project(z,next(iter(dirs))) for z in y])
            if u not in cache:cache[u]=min(canon([u[j] for j in p]) for p in PERMS)
            seen[cache[u]]+=1
    assert sizes=={256,710}
    assert tuple(seen[u] for u in TYPES)==EXPECTED and len(seen)==4
    assert special==[(710,674,EXCEPTION)],special
    print('COVERAGE',dict(zip(range(4),EXPECTED)),'exception',special[0][:2],flush=True)

def rigid_certificate():
    """Exact known rank-three moment polynomial and its six-count covariance.
    Q3 is a literal cubic; derivation of the covariance equation is in the note.
    """
    u=TYPES[0]
    # exponent triples; coefficients in F5
    terms={(0,0,3):4,(0,1,2):3,(0,3,0):4,(1,0,2):3,(1,1,1):4,
           (1,2,0):3,(2,1,0):3,(3,0,0):4,(0,0,1):3,(0,1,0):3,(1,0,0):3}
    from math import prod
    count=0
    for E in range(4096):
        binary=0
        for j in range(12):
            if E>>j&1:binary^=j+4
        if binary:continue
        w=[sum((3-(E>>i&1))*V[u[i]][k] for i in range(12))%5 for k in range(3)]
        q=sum(c*prod(x**m for x,m in zip(w,a)) for a,c in terms.items())%5
        assert q==(1 if E==0 else 4 if E==4095 else 0)
        count+=1
    assert count==256
    v=list(dict.fromkeys(u));M=[[2*V[a][k]%5 for a in v] for k in range(3)]
    b=[-sum(V[a][k] for a in u)%5 for k in range(3)]
    for k in range(3):
        e=tuple(int(i==k) for i in range(3));b.append(terms[e]);r=[]
        for w in v:
            q=0
            for a,c in terms.items():
                if sum(a)!=3:continue
                for i,j in product(range(3),repeat=2):
                    if tuple(a[l]-(i==l)-(j==l) for l in range(3))==e:
                        q+=c*a[i]*(a[j]-(i==j))*2*V[w][i]*2*V[w][j]*4
            r.append(q%5)
        M.append(r)
    N=[[4,4,0,2,0,2],[4,4,0,0,2,2],[0,0,4,0,0,2],
       [0,0,1,3,3,3],[4,1,4,0,2,0],[1,4,4,2,0,0]]
    assert [[sum(x*y for x,y in zip(r,c))%5 for c in zip(*M)] for r in N]==[[int(i==j) for j in range(6)] for i in range(6)]
    assert [sum(x*y for x,y in zip(r,b))%5 for r in N]==[4]*6
    print('RIGID 256 masks; inverse forces six counts >=4, exceeding 13',flush=True)

def write(path,rows):
    path.write_text(''.join(' '.join(map(str,row))+'\n' for row in rows))

def main():
    if len(sys.argv)==3:verify_coverage(sys.argv[1:])
    elif len(sys.argv)!=1:raise SystemExit(__doc__)
    rigid_certificate()
    root=Path(__file__).resolve().parent
    with TemporaryDirectory(prefix='common-line144-') as td:
        d=Path(td);write(d/'types.txt',TYPES)
        for src,exe in [('LiftCensus144.cpp','lift'),('PureProfiles144.cpp','pure')]:
            run(['g++','-O3','-std=c++17','-Wall','-Wextra',str(root/src),'-o',str(d/exe)],check=True)
        run([str(d/'lift'),str(d/'types.txt'),str(d/'lifts-')],check=True)
        for i,u in enumerate(TYPES):
            ys=[tuple(map(int,l.split())) for l in (d/f'lifts-{i}.txt').read_text().splitlines()]
            assert len(ys)==(3217,3125,3125,2)[i]
            reps,stab=canonical_lifts(u,ys)
            assert (len(reps),stab)==((358,16),(227,24),(527,6),(2,2))[i]
            p=d/f'canonical-{i}.txt';write(p,reps)
            print('CANONICAL',i,len(reps),'stabilizer',stab,flush=True)
            run([str(d/'pure'),str(p),'0'],check=True)
        p=d/'exception.txt';write(p,product(*EXCEPTION))
        run([str(d/'pure'),str(p),'0','4','no-total'],check=True)
    print('PASS: all four projection types and explicit two-direction exception excluded')
if __name__=='__main__':main()
