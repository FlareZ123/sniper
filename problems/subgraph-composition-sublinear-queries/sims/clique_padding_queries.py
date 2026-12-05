"""Exact small-order diagnostic for the clique-padding transfer theorem.
Enumerates connected induced subsets directly; no search is used in proof.
"""
from collections import Counter
from itertools import product
from math import comb
from random import Random

def graph(m,L):
    n=m+3+L
    adj=[0]*n
    def edge(i,j):
        adj[i]|=1<<j;adj[j]|=1<<i
    for i in [1,2,3]:edge(0,i)
    for i in range(3,m+2):edge(i,i+1)
    for i in range(m+3,n):
        for j in range(n):
            if i!=j:edge(i,j)
    return adj

def connected_masks(adj):
    for mask in range(1,1<<len(adj)):
        seen=mask&-mask;todo=seen
        while todo:
            b=todo&-todo;todo-=b
            new=adj[b.bit_length()-1]&mask&~seen
            seen|=new;todo|=new
        if seen==mask:yield mask

def decks(masks,labels,k,n):
    ans=[Counter() for _ in range(n+1)]
    for mask in masks:
        c=[0]*k;rest=mask
        while rest:
            b=rest&-rest;rest-=b;c[labels[b.bit_length()-1]]+=1
        ans[mask.bit_count()][tuple(c)]+=1
    return ans

def compositions(n,k):
    if k==1:
        yield (n,);return
    for i in range(n+1):
        for rest in compositions(n-i,k-1):yield (i,)+rest

def all_deck(s,total):
    a=Counter()
    for v in compositions(s,len(total)):
        if all(i<=j for i,j in zip(v,total)):
            z=1
            for i,j in zip(v,total):z*=comb(j,i)
            if z:a[v]=z
    return a

def sums(deck,k):
    return tuple(sum(c[j]*a for c,a in deck.items()) for j in range(k))

def check(m,L,k,labels,G,H):
    h=m+3;n=h+L
    a=decks(G,labels,k,n);b=decks(H,labels[:h],k,h)
    T=sums(a[1],k);t=sums(b[1],k);S2=sums(a[2],k)
    d=tuple((n-1)*T[j]-S2[j] for j in range(k))
    assert tuple((v+1)//m for v in d)==t
    for s in range(1,n+1):
        expected=all_deck(s,T);expected.subtract(all_deck(s,t))
        if s<=h:expected.update(b[s])
        assert +expected==a[s] and all(v>=0 for v in expected.values())
        if s<=h:
            got=tuple(x-comb(n-1,s-1)*T[j]+comb(h-1,s-1)*t[j] for j,x in enumerate(sums(a[s],k)))
            assert got==sums(b[s],k)

def main():
    rng=Random(57);total=0
    for m,L in [(5,1),(5,2),(6,2),(7,3)]:
        h=m+3;n=h+L
        G=list(connected_masks(graph(m,L)));H=list(connected_masks(graph(m,0)))
        if n<=10:
            cases=[(2,x) for x in product(range(2),repeat=n)]
        else:cases=[]
        for k in (2,3,5):cases.extend((k,tuple(rng.randrange(k) for _ in range(n))) for _ in range(25))
        for k,x in cases:check(m,L,k,x,G,H);total+=1
    print('join transfer PASS',total,'binary/ternary/5-ary cases')
    count=0
    for m in (6,8,10,12,14,16):
        h=m+3;H=list(connected_masks(graph(m,0)))
        for bits in product(range(2),repeat=m//2):
            labels=(0,0,0)+tuple(x for b in bits for x in (b,1-b))
            a=decks(H,labels,2,h)
            for s in range(1,h+1):
                assert all(abs(2*c[1]-s)<=4 for c in a[s])
                assert len(a[s])<=5
            count+=1
    print('balanced family discrepancy PASS',count)
if __name__=='__main__':main()
