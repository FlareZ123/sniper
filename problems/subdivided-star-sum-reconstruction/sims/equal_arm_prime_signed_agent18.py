#!/usr/bin/env python3
"""Exact signed lift of exhaustive GF(2) support census at k=28,30.
Usage: python3 equal_arm_prime_signed_agent18.py /tmp/equal-arm-prime.out
No third-party packages. Rank over prime 65521 proves rank over Q.
"""
from itertools import product
import sys
P=65521

def weights(k,i,j):
    if i>j:i,j=j,i
    w=[0]*(2*k+2)
    for a in range(i):
        for b in range(k+1-j):
            for e in (j-i+1+a+b,j+1+a+b,j+2+a+b):w[e]+=1
    return w

def full_rank(columns):
    piv={}
    for c in columns:
        v=[x%P for x in c]
        for h in sorted(piv):
            if v[h]:
                f=v[h];v=[(x-f*y)%P for x,y in zip(v,piv[h])]
        h=next((i for i,x in enumerate(v) if x),None)
        if h is None:return False
        f=pow(v[h],-1,P);piv[h]=[(x*f)%P for x in v]
    return True

def check(path):
    records=[];summary={}
    for line in open(path):
        parts=line.split()
        if not parts:continue
        if parts[0]=='C':
            k,u,v,full=map(int,parts[1:]);records.append((k,u,v,full))
        elif parts[0]=='S':
            k,bad,sol,partial,dim=map(int,parts[1:]);summary[k]=(bad,sol,partial,dim)
    assert summary=={28:(0,0,0,0),30:(8,8,2,1)},summary
    assert len(set(records))==len(records)==4
    assert sum(2 for k,u,v,f in records if k==30)==summary[30][1]
    assert sum(2 for k,u,v,f in records if k==30 and not f)==summary[30][2]
    tests=0;fail=[]
    for k,u,v,full in records:
        assert 0<u<v<(1<<k) and not u&v
        assert full==int((u|v)==(1<<k)-1)
        if u.bit_count()>v.bit_count():u,v=v,u
        I=[i+1 for i in range(k) if u>>i&1]
        J=[j+1 for j in range(k) if v>>j&1]
        W=[[weights(k,i,j) for i in I] for j in J]
        for s in product((-1,1),repeat=len(I)-1):
            sig=(1,)+s
            columns=[[sum(a*b for a,b in zip(sig,row)) for row in zip(*block)] for block in W]
            tests+=1
            if not full_rank(columns):fail.append((k,u,v,sig))
    print(f'PASS census {len(records)} support pairs, {tests} signed rank cases, rank-deficient cases={len(fail)}')
    print('rank-deficient cases:',fail[:10])
    assert not fail

if __name__=='__main__':check(sys.argv[1])
