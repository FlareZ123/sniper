#!/usr/bin/env python3
"""Exact standard-library replay of the finite witness and ear lifts."""
def graph(p,q):
    a,b,c=0,1,2
    u=list(range(3,3+2*p-1)); v=list(range(3+2*p-1,3+2*p-1+2*q-1))
    x,y=v[-1]+1,v[-1]+2
    edges={(a,b),(a,c),(b,c),(a,x),(b,y)}
    for path in ([a,*u,c],[b,*v,c]):
        edges.update(zip(path,path[1:]))
    adj=[0]*(y+1)
    for i,j in edges:
        adj[i]|=1<<j;adj[j]|=1<<i
    return adj,a,b,c,u,v,x,y

def mask(xs):return sum(1<<i for i in set(xs))
def fort(adj,f):return bool(f) and all(f>>i&1 or (a&f).bit_count()!=1 for i,a in enumerate(adj))
def force(adj,s):
    full=(1<<len(adj))-1
    while 1:
        old=s
        for i,a in enumerate(adj):
            white=a&~s
            if s>>i&1 and white.bit_count()==1:s|=white
        if old==s:return s==full

def lifts(p,q):
    adj,a,b,c,u,v,x,y=graph(p,q)
    # Subdivide first-to-second internal edge repeatedly; copies of old
    # endpoints alternate on all but the last internal vertex.
    def choose(path,first,second,third):
        return [i for j,i in enumerate(path) if (third if j==len(path)-1 else (first if j%2==0 else second))]
    P=[{c,*choose(u,1,0,1),*choose(v,1,1,0)},
       {c,*choose(u,1,1,0),*choose(v,1,0,1)},
       {a,x,y,*choose(u,0,1,1)},
       {b,x,y,*choose(v,0,1,1)}]
    fs=list(map(mask,P))
    assert all(fort(adj,f) for f in fs)
    assert all(sum(f>>i&1 for f in fs)<=2 for i in range(len(adj)))
    assert force(adj,mask([x,u[0]])) and force(adj,mask([y,v[0]]))
    assert not any(force(adj,1<<i) for i in range(len(adj)))
    return adj,fs

def exhaustive(p,q):
    adj,fs=lifts(p,q);N=len(adj);full=(1<<N)-1
    all_forts=[f for f in range(1,full+1) if fort(adj,f)]
    # For exact disjoint-pair check, upward closure of all forts.
    contains=[False]*(full+1)
    for f in all_forts:contains[f]=True
    for i in range(N):
        for f in range(full+1):
            if f>>i&1 and contains[f^(1<<i)]:contains[f]=True
    assert all(not contains[full^f] for f in all_forts)
    print(p,q,N,len(all_forts),[f for f in fs])
    return len(all_forts)

if __name__=='__main__':
    checks=0
    for p in range(2,21):
        for q in range(2,21):
            lifts(p,q);checks+=1
    totals=sum(exhaustive(p,q) for p,q in [(2,2),(2,3),(3,2),(3,3),(2,4),(4,2)])
    print('PASS',checks,'family certificates;',totals,'forts in six exhaustive graphs')
