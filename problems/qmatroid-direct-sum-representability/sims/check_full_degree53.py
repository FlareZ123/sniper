#!/usr/bin/env python3
"""Independent polynomial-basis verifier for full_degree53.cpp outputs.

Usage: python3 check_full_degree53.py full_*.out
No logarithm/exponent or bitset tables; literal determinants and matrix ranks.
Checks disjoint complete ranges, each reported finalist, and aggregates counts.
"""
import collections
import glob
import re
import sys
from itertools import product

Q = 3**8
P = [3**i for i in range(9)]

def coeff(a):
    return [(a//t)%3 for t in P[:8]]

def enc(a):
    return sum((v%3)*P[i] for i,v in enumerate(a))

def add(a,b):
    return enc([x+y for x,y in zip(coeff(a),coeff(b))])

def neg(a):
    return enc([-x for x in coeff(a)])

def sub(a,b):
    return add(a,neg(b))

def scale(a,c):
    return enc([c*x for x in coeff(a)])

def mul(a,b):
    A,B = coeff(a),coeff(b)
    t = [0]*15
    for i,x in enumerate(A):
        for j,y in enumerate(B):
            t[i+j] += x*y
    # X^8 + X^3 + 2 = 0, so X^8 = 2 X^3 + 1
    for i in range(14,7,-1):
        t[i-8] += t[i]
        t[i-5] += 2*t[i]
    return enc(t[:8])

def power(a,n):
    b=1
    while n:
        if n&1: b=mul(b,a)
        n//=2
        a=mul(a,a)
    return b

def rank(xs):
    rows=[coeff(x) for x in xs]
    i=0
    for j in range(8):
        k=next((k for k in range(i,len(rows)) if rows[k][j]),None)
        if k is None: continue
        rows[i],rows[k]=rows[k],rows[i]
        c=rows[i][j]
        rows[i]=[(c*v)%3 for v in rows[i]]
        for k in range(i+1,len(rows)):
            if rows[k][j]:
                c=rows[k][j]
                rows[k]=[(x-c*y)%3 for x,y in zip(rows[k],rows[i])]
        i+=1
        if i==len(rows): break
    return i

def direction_rank(r,x,y,u):
    a=b=0
    for i,t in enumerate(u):
        a=add(a,scale(x[i],t)); b=add(b,scale(y[i],t))
    vals=[sub(mul(a,v),mul(b,w)) for w,v in zip(x,y)]
    return rank(vals+[mul(r,v) for v in vals])

def directions(n):
    for t in product(range(3),repeat=n):
        if next((u for u in t if u),0)==1: yield t

def check_finalist(row):
    i,r,b,c,d,bad,rr=row
    x=[power(r,j) for j in range(5)]
    y=[0,1,b,c,d]
    assert rank([1,r,power(r,2),power(r,3),power(r,4)])==5
    assert all(direction_rank(r,x,y,u+(0,))==8 for u in directions(4))
    if bad==-1:
        assert rr==8 and all(direction_rank(r,x,y,u)==8 for u in directions(5))
    else:
        u=tuple((bad//P[i])%3 for i in range(5))
        assert u[4] and next((a for a in u if a),0)==1
        assert direction_rank(r,x,y,u)==rr<8, row

def main(files):
    stats=collections.defaultdict(collections.Counter)
    ranges=collections.defaultdict(list)
    ratios={}
    finalists=[]
    for f in files:
        lines=open(f).read().strip().splitlines()
        m=re.fullmatch(r'ratio index=(\d+) r=(\d+) start=(\d+) end=(\d+)',lines[0]); assert m,f
        i,r,a,b=map(int,m.groups()); assert 0<=i<38 and 0<=a<b<=Q
        assert ratios.setdefault(i,r)==r
        ranges[i].append((a,b))
        assert lines[-1].startswith('TOTAL '),f
        s={k:int(v) for k,v in re.findall(r'(\w+)=(\d+)(?: |$)',lines[-1])}
        fs=[]
        for l in lines[1:-1]:
            assert l.startswith('FINALIST '),l
            row=tuple(map(int,l.split()[1:])); assert len(row)==7
            assert row[:2]==(i,r) and a<=row[2]<b
            fs.append(row)
        assert len(fs)==s['fullcore'] and sum(row[5]==-1 for row in fs)==s['good']
        assert len(set(fs))==len(fs)
        finalists.extend(fs); stats[i].update(s)
    assert len(set(finalists))==len(finalists)
    complete=[]
    for i,rs in sorted(ranges.items()):
        rs.sort()
        assert all(rs[j][1]<=rs[j+1][0] for j in range(len(rs)-1))
        if rs[0][0]==0 and rs[-1][1]==Q and all(rs[j][1]==rs[j+1][0] for j in range(len(rs)-1)):
            complete.append(i)
    print('complete_ratio_indices',','.join(map(str,complete)),flush=True)
    print('ratios',len(ranges),'shards',len(files),'finalists',len(finalists),flush=True)
    for i,row in enumerate(sorted(finalists)):
        check_finalist(row)
        if (i+1)%100==0: print('verified',i+1,flush=True)
    print('VERIFIED',len(finalists),'finalists, positives',sum(row[5]==-1 for row in finalists),flush=True)
    keys=['cores3','f3visit','split3','cores4','f4after','fullcore','good','maskcalls']
    print('index r '+' '.join(keys))
    tot=collections.Counter()
    for i,s in sorted(stats.items()):
        print(i,ratios[i],*(s[k] for k in keys)); tot.update(s)
    print('TOTAL',*(tot[k] for k in keys))
    if len(complete)!=38: print('INCOMPLETE CENSUS')

if __name__=='__main__':
    main(sys.argv[1:] or glob.glob('full_*.out'))
