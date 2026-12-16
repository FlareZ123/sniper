#!/usr/bin/env python3
"""Optimal-prefix odd recursion; arbitrary adjacent-card swaps as triples.
Seeds are wave endpoints from Strehler, arXiv:2612.11309v1, Sec. 5.
Each move triple gives a 1-based boundary and 0-based sorted-card indices.
"""
from pathlib import Path

def start(n):
    return [[(n-i,0),(n-i,1)] for i in range(n)]

def move(b,i,j,k):
    assert 1<=i<len(b) and j in (0,1) and k in (0,1)
    b[i-1][j],b[i][k]=b[i][k],b[i-1][j]
    b[i-1].sort();b[i].sort()
    return i,j,k

def verify(n,p):
    b=start(n)
    for i,j,k in p:
        move(b,i,j,k)
    assert [[v for v,_ in a] for a in b]==[[i,i] for i in range(1,n+1)]
    assert len(p)==(n*(2*n-1)+2)//3
    assert p[:n-1]==[(i,1,0) for i in range(1,n)]

def seed(n,waves):
    p=[]
    for w in waves.split():
        a,b=map(int,w.split('-'))
        p.extend(range(a,b) if a<b else range(a-1,b-1,-1))
    if p[0]==n-1:
        p=[n-i for i in p]
    q=[(i,1,0) for i in p];verify(n,q);return q

def lift(k,p):
    verify(k,p);n=2*k-1;b=start(n);q=[]
    for i in range(1,k):
        for j in range(i,n+1-i):q.append(move(b,j,1,0))
    special=b[k-1][1]
    def lab(t):return k if t==special else (t[0]+1)//2
    for i,j,z in p[k-1:]:
        a=sorted(range(2),key=lambda j:(lab(b[i-1][j]),b[i-1][j]))[j]
        c=sorted(range(2),key=lambda j:(lab(b[i][j]),b[i][j]))[z]
        q.append(move(b,i,a,c))
    assert [[lab(t) for t in a] for a in b[:k]]==[[i,i] for i in range(1,k+1)]
    for v in range(n,1,-1):
        for i in range((v+1)//2,v):q.append(move(b,i,1,0))
    verify(n,q)
    return q

if __name__=='__main__':
    seeds={}
    for line in Path(__file__).with_name('odd-seeds.txt').read_text().splitlines():
        if line.startswith('#') or not line.strip():continue
        n,waves=line.split(':',1);n=int(n);seeds[n]=seed(n,waves)
    seeds[17]=lift(9,seeds[9])
    seeds[27]=lift(14,seeds[14])
    for k in sorted(seeds):
        n,p=k,seeds[k]
        vals=[]
        for _ in range(3):
            p=lift(n,p);n=2*n-1;vals.append((n,len(p)))
        print(k,vals)
