#!/usr/bin/env python3
"""Tiny exact analytic ordinary-genus witness and run obstruction."""
from itertools import combinations
from collections import defaultdict

def local(mask):
    N=8
    adj={b:(-1-b,-5-b,4+b) for b in range(4)}
    adj.update({4+b:(4+(b-1)%4,4+(b+1)%4,b) for b in range(4)})
    nxt={(u,v):(v,ns[(i+1+(mask>>v&1))%3]) for v,ns in adj.items() for i,u in enumerate(ns)}
    seen=set(); p=[]; c=0
    for i in range(8):
        x=(-1-i,i%4)
        while x[1]>=0:
            assert x not in seen; seen.add(x);x=nxt[x]
        p.append(-1-x[1])
    for x in nxt:
        if x in seen:continue
        e=x
        while e not in seen:
            seen.add(e);e=nxt[e]
        assert e==x;c+=1
    return tuple(p),c

def compose(A,B):
    a,f=A;b,g=B
    nxt={}
    for i,j in enumerate(a):nxt[(0,i)]=('exit',j) if j<4 else (1,j-4)
    for i,j in enumerate(b):nxt[(1,i)]=(0,j+4) if j<4 else ('exit',j)
    seen=set();p=[];c=0
    for i in range(8):
        x=(i>=4,i)
        while x[0]!='exit':
            assert x not in seen;seen.add(x);x=nxt[x]
        p.append(x[1])
    for x in nxt:
        if x in seen:continue
        e=x
        while e not in seen:
            seen.add(e);e=nxt[e]
        assert e==x;c+=1
    return tuple(p),f+g+c

def closed(A):
    p,f=A;seen=set();c=0
    for i in range(8):
        if i in seen:continue
        j=i
        while j not in seen:
            seen.add(j); k=p[j];j=4+(k-1)%4 if k<4 else (k-4+1)%4
        assert j==i;c+=1
    return f+c

I=(tuple((i+4)%8 for i in range(8)),0)
def run(seq,A=I):
    for x in seq:A=compose(A,local(x))
    return A

def witness(prefix,period,suffix):
    A=run(prefix); B=run(period,A); C=run(suffix,A)
    assert A[0]==B[0] and B[1]-A[1]==6
    print('prefix',prefix,A,'period',period,B,'suffix',suffix,C,'closed',closed(C))
    return A,B,C
A,B,C=witness([6,245],[5,245],[12]);assert closed(C)==10
A,B,C=witness([13,250],[10,250],[10,242]);assert closed(C)==12

# Symbolic unit-boundary imbalance. Each L=m-1 is represented by -1
# in the cumulative residue sum. No modular collisions of the critical
# boundary positions occur for m>=6, since their span is <=4.
survivors=[]; counts=defaultdict(int)
for nr in (6,8):
    for longs in combinations(range(nr),4):
        shorts=[i for i in range(nr) if i not in longs]
        for sizes in ([(1,3),(2,2),(3,1)] if nr==6 else [(1,1,1,1)]):
            l=[-1]*nr
            for i,s in zip(shorts,sizes):l[i]=s
            const=sum(2*(i%2)-1 for i in longs)
            balance=defaultdict(int);r=0
            for i,s in enumerate(l):
                d=2*(i%2)-1
                if s==-1:
                    balance[r-2]-=d;balance[r-1]-=d
                else:
                    for j in range(s-1):balance[r+j]+=d
                r+=s
            assert r==0
            assert max(balance)-min(balance)<=4
            if const==0 and all(v==0 for v in balance.values()):survivors.append(tuple(l));counts[sizes]+=1
print('symbolic survivors',survivors)
assert set(survivors)=={(-1,-1,2,-1,-1,2),(-1,2,-1,-1,2,-1),(2,-1,-1,2,-1,-1)}
