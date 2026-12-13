#!/usr/bin/env python3
"""Finite corroboration, not a proof. Python 3 standard library only."""
from math import gcd, comb
from collections import Counter


def paths(a, b, n=0, e=0, w=''):
    if n == a and e == b:
        yield w
        return
    if n < a:
        yield from paths(a,b,n+1,e,w+'N')
    if e < b and b*n >= a*(e+1):
        yield from paths(a,b,n,e+1,w+'E')


def heights(w,a,b):
    h=[0]
    for c in w:
        h.append(h[-1]+(b if c=='N' else -a))
    return h


def blocks(w,a,b):
    h=heights(w,a,b); M=a+b
    B={1:set(range(1,M))}
    for i in range(2,M):
        if w[i-1]=='N':
            end=next(j for j in range(i+1,M+1) if h[j]<h[i-1])
            S=set(range(i,end))
            for k in B:
                B[k]-=S
            B[i]=S
    return frozenset(frozenset(S) for S in B.values())


def rotate(B,L):
    return frozenset(frozenset((i-2)%L+1 for i in S) for S in B)


def literal_promotion(w,a,b):
    w=list(w); additions=deletions=0
    for k in range(len(w)-1):
        if w[k]==w[k+1]:
            continue
        old=w[k]
        w[k],w[k+1]=w[k+1],w[k]
        if min(heights(w,a,b))<0:
            w[k],w[k+1]=w[k+1],w[k]
        elif old=='N':
            additions+=1
        else:
            deletions+=1
    return ''.join(w),additions,deletions


def formula(w,a,b):
    h=heights(w,a,b)
    j=next(j for j in range(2,len(w)+1) if h[j]<b)
    before=w[1:j-1]
    return before+'N'+w[j:]+'E',before.count('E'),a-1-before.count('N')


def ideal(w):
    e=0; rows=[]
    for c in w:
        if c=='E':
            e+=1
        else:
            rows.append(e)
    return tuple(reversed(rows))


def rowmotion(rows,shape):
    # Independently identify minimal complement cells and generate their ideal.
    mins=[]
    for r,(v,bound) in enumerate(zip(rows,shape)):
        if v<bound and (r==0 or rows[r-1]>v):
            mins.append((r,v+1))
    return tuple(max((c for r,c in mins if r>=i),default=0)
                 for i in range(len(rows)))


def ddeg(rows):
    return sum(x>y for x,y in zip(rows,rows[1:]+(0,)))


def census(mapping,weights,a,b):
    unvisited=set(mapping); result=Counter(); L=a+b-1
    assert set(mapping.values())==unvisited
    while unvisited:
        start=next(iter(unvisited)); x=start; k=s=0
        while x in unvisited:
            unvisited.remove(x); k+=1; s+=weights[x]; x=mapping[x]
        assert x==start
        assert L%k==0
        assert L*s==k*(a-1)*(b-1),(a,b,k,s)
        result[k]+=1
    return result


def verify(a,b):
    shape=tuple(b*(a-r)//a for r in range(1,a+1))
    ps=list(paths(a,b)); assert len(ps)==comb(a+b,a)//(a+b)
    pm={}; pw={}; rm={}; rw={}
    for w in ps:
        v,add,dele=literal_promotion(w,a,b)
        assert (v,add,dele)==formula(w,a,b),(a,b,w)
        B=blocks(w,a,b)
        assert len(B)==a and set().union(*B)==set(range(1,a+b))
        assert sorted(min(S) for S in B)==[i for i,c in enumerate(w,1) if c=='N']
        assert blocks(v,a,b)==rotate(B,a+b-1),(a,b,w)
        pm[w]=v; pw[w]=dele
        I=ideal(w); rm[I]=rowmotion(I,shape); rw[I]=ddeg(I)
    q=census(pm,pw,a,b); r=census(rm,rw,a,b); assert q==r
    return len(ps),sum(q.values())


if __name__=='__main__':
    pairs=words=orbits=0
    for a in range(1,12):
        for b in range(1,12):
            if gcd(a,b)!=1: continue
            n,k=verify(a,b); pairs+=1; words+=n; orbits+=k
    print(f'PASS {pairs} coprime pairs, {words} paths, {orbits} orbits in each model')
