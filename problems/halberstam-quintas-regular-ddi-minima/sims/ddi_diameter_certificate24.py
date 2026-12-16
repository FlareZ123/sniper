#!/usr/bin/env python3
"""Reconstruct and check A24 finite diameter-four witnesses, degrees 6..105.

Only Python's standard library and the two earlier A24 construction modules
(ddi_matching24.py, ddi_two_block24.py) are needed. The certificate is finite:
9 literal compressed graphs, 24 explicit endpoint-mask pairs, and 67 integer
parameter rows. The internal graph completion is deterministic for each seed.
A success is accepted only after literal degree, simplicity, symmetry,
connectivity, diameter and all-vertex distance-degree profile checks.
"""
import argparse, base64, random, math, sys, zlib
from pathlib import Path
from ddi_matching24 import havel_hakimi, bfs
from ddi_two_block24 import side


def realize(d,t,r,alpha,rows,isa,seed,steps=400000):
    rng=random.Random(seed);h=t//2;off=t+2;M=len(rows);n=M+off
    assert n==d+1+r
    assert len(alpha)==2 and sum(alpha)==h and min(alpha)>=0
    assert all(0<=x<1<<off for x in rows)
    a=[0]*n
    def add(i,j):a[i]|=1<<j;a[j]|=1<<i
    for i in range(t):
        for j in range(i+1,t):
            if (i+j>=t-1)==isa:add(i,j)
    add(t,t+1)
    grp=list(range(h,t)) if isa else list(range(h))
    for k,i in enumerate(grp):add(i,t+(k>=alpha[0]))
    for k,x in enumerate(rows):
        for i in range(off):
            if x>>i&1:add(i,off+k)
    # Endpoint-pair distances cannot change in the internal realization.
    for i in range(off):
        for j in range(i):
            assert (a[i]>>j&1) or (a[i]&a[j]),('endpoint obstruction',i,j)
    ds=[d-x.bit_count() for x in rows]
    real=havel_hakimi(ds)
    edges=[]
    for k,x in enumerate(real):
        a[off+k]|=x<<off
        for j in range(k+1,M):
            if x>>j&1:edges.append((off+k,off+j))
    assert all(x.bit_count()==d-(1 if i<t else 2 if i<t+2 else 0) for i,x in enumerate(a))
    def bad(i,j):return int(not (a[i]>>j&1) and not (a[i]&a[j]))
    def score():return sum(bad(i,j) for i in range(n) for j in range(i))
    def partial(v):
        vs=set(v)
        return sum(bad(i,j) for i in v for j in range(n) if j!=i and (j not in vs or j<i))
    def flip(i,j):a[i]^=1<<j;a[j]^=1<<i
    cur=score()
    if cur==0:return a
    for it in range(steps):
        u,v=rng.sample(range(len(edges)),2);i,j=edges[u];k,l=edges[v]
        if rng.randrange(2):i,j=j,i
        if rng.randrange(2):k,l=l,k
        if len({i,j,k,l})!=4 or a[i]>>k&1 or a[j]>>l&1:continue
        vs=(i,j,k,l);old=partial(vs)
        flip(i,j);flip(k,l);flip(i,k);flip(j,l)
        delta=partial(vs)-old
        temp=1.6*0.05**((it%60000)/60000)
        if delta<=0 or rng.random()<math.exp(-delta/temp):
            cur+=delta;edges[u]=(i,k);edges[v]=(j,l)
            if cur==0:
                assert score()==0
                return a
        else:flip(i,k);flip(j,l);flip(i,j);flip(k,l)
    raise AssertionError(('internal diameter-two realization failed',d,t,r,seed,cur))


def join(d,t,ra,rb,aa,ab,rowsA,rowsB,seed):
    A=realize(d,t,ra,aa,rowsA,True,seed)
    B=realize(d,t,rb,ab,rowsB,False,seed+100)
    na=len(A);a=A+[b<<na for b in B]
    for i in range(t):a[i]|=1<<(na+i);a[na+i]|=1<<i
    for i in range(t,t+2):
        for j in range(t,t+2):a[i]|=1<<(na+j);a[na+j]|=1<<i
    return a


def parse(row):
    typ=row[0];d=int(row[1])
    if typ=='G':
        n=int(row[2]);raw=zlib.decompress(base64.b64decode(row[3],validate=True));bits=int.from_bytes(raw,'little')
        assert len(row)==4 and len(raw)==(n*(n-1)//2+7)//8 and bits.bit_length()<=n*(n-1)//2
        a=[0]*n
        for j in range(1,n):
            for i in range(j):
                if bits>>(j*(j-1)//2+i)&1:a[i]|=1<<j;a[j]|=1<<i
        return d,a
    if typ=='M':
        t,ra,rb,seed,aa0,aa1,ma=map(int,row[2:9]);rowsA=[int(x,16) for x in row[9].split(',')]
        ab0,ab1,mb=map(int,row[10:13]);rowsB=[int(x,16) for x in row[13].split(',')]
        assert len(row)==14 and len(rowsA)==ma and len(rowsB)==mb
        return d,join(d,t,ra,rb,(aa0,aa1),(ab0,ab1),rowsA,rowsB,seed)
    assert typ=='R' and len(row)==7
    t,k,ra,rb,seed=map(int,row[2:]);off=t+2;full=(1<<off)-1
    A,pa,T,aa=side(d,t,k,ra,True,False);B,pb,TB,ab=side(d,t,k,rb,False,False)
    return d,join(d,t,ra,rb,aa,ab,[x&full for x in A[off:]],[x&full for x in B[off:]],seed)


def check(a,d):
    n=len(a)
    assert all(x.bit_count()==d and not x>>i&1 and x.bit_length()<=n for i,x in enumerate(a))
    assert all((a[i]>>j&1)==(a[j]>>i&1) for i in range(n) for j in range(i))
    p=[bfs(a,i) for i in range(n)]
    assert all(sum(x)==n-1 and x[0]==d for x in p)
    assert max(map(len,p))==4,(d,max(map(len,p)))
    assert len(set(p))==n,(d,'collision',n-len(set(p)))
    return p


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--data',type=Path,default=Path(__file__).with_name('ddi_diameter_witnesses24.txt'));ap.add_argument('--degree',type=int);ap.add_argument('--output',type=Path);args=ap.parse_args()
    rows=[line.split() for line in args.data.read_text().splitlines() if line and not line.startswith('#')]
    assert [int(r[1]) for r in rows]==list(range(6,106))
    if args.degree is not None:rows=[r for r in rows if int(r[1])==args.degree];assert len(rows)==1
    if args.output is not None:assert len(rows)==1
    total=0
    for row in rows:
        d,a=parse(row);p=check(a,d);total+=len(a);print('PASS',d,len(a),sum(len(x)==4 for x in p),flush=True)
        if args.output:
            with args.output.open('w') as f:
                print(len(a),d,file=f)
                for i,x in enumerate(a):
                    for j in range(i+1,len(a)):
                        if x>>j&1:print(i,j,file=f)
    print('PASS',len(rows),'degrees,',total,'vertex profiles',flush=True)
if __name__=='__main__':main()
