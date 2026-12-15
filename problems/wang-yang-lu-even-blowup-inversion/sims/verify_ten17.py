#!/usr/bin/env python3
"""Reconstruct every positive rank-13 matrix in the order-ten classification."""
from collections import Counter
from pathlib import Path
import os
os.environ['A17_BASE_N']='10'
import nine_class17 as t
import sys

def solve_t(eqs, x):
    p={}
    for a,c in eqs:
        c ^= t.dot(a&((1<<t.M)-1), x)
        a >>= t.M
        while a:
            h=a.bit_length()-1
            if h in p:a^=p[h][0];c^=p[h][1]
            else:p[h]=(a,c);break
        assert a or c==0
    z=0
    for h,(a,c) in sorted(p.items()):
        if t.dot(a,z)!=c:z^=1<<h
    assert all(t.dot(a,x|(z<<t.M))==c for a,c in eqs)
    return z

def run(systems, classes):
    S={};stat=Counter()
    for line in Path(systems).read_text().splitlines():
        i,m,w,f,k,*eq=line.split();w=tuple(map(int,w));f=tuple(map(int,f));A,P,E,K,es=t.data(w,f);S[int(i)]=(int(m),w,f,A,P,es)
    last=-1; witness=None
    for line in Path(classes).read_text().splitlines():
        canon,x,i,mi=map(int,line.split());assert canon>last;last=canon
        m,w,f,A,P,es=S[i];z=solve_t(es,x);B=t.build(A,P,x,z)
        assert t.rank(B)==13 and any(b>>j&1 for j,b in enumerate(B))
        pos=[[j for j,a in enumerate(w) if a==i] for i in range(10)]
        for a in range(30):
            assert (B[a]>>a&1)==(f[a]^(z>>w[a]&1))
            for b in range(a+1,30):
                i,j=w[a],w[b]
                backward=((a==pos[i][0] and b==pos[i][2])^(z>>i&1)) if i==j else ((i<j)^(x>>t.ebit(i,j)&1))
                assert (B[a]>>b&1)==backward==(B[b]>>a&1)
        stat[m,mi]+=1
        if mi and witness is None:witness=(canon,x,w,f,z,B)
    print('positive matrix replay',dict(stat),'count',sum(stat.values()))
    print('minimal witness',witness)
    assert stat=={(1,0):109,(1,1):19162,(2,1):166}
if __name__=='__main__':run(*sys.argv[1:])
