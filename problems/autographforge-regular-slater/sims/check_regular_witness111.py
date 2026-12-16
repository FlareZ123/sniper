from collections import Counter, deque
from itertools import product

def graph(t,u):
    n0=4*t+u
    n=3*n0
    g=[set() for _ in range(n)]
    blocks=[list(range(i*n0,(i+1)*n0)) for i in range(3)]
    ports={}
    for i,block in enumerate(blocks):
        for a,b in product(block,repeat=2):
            if a!=b:g[a].add(b)
    for i,j,offi,offj in [(0,1,0,0),(1,2,2*t,0)]:
        groups=[]
        for k,off in [(i,offi),(j,offj)]:
            A=blocks[k][off:off+t];B=blocks[k][off+t:off+2*t]
            for a,b in product(A,B):g[a].remove(b);g[b].remove(a)
            groups.append((A,B))
        for A,B in zip(*groups):
            for a,b in product(A,B):g[a].add(b);g[b].add(a)
    assert all(len(a)==n0-1 for a in g)
    assert all(a in g[b] for a,nb in enumerate(g) for b in nb)
    return g

def check(t,u):
    g=graph(t,u);n=len(g);B1=[(1<<i)|sum(1<<v for v in nb) for i,nb in enumerate(g)]
    B2=[B1[i] for i in range(n)];B3=[0]*n
    for i,nb in enumerate(g):
        for j in nb:B2[i]|=B1[j]
    for i,nb in enumerate(g):
        B3[i]=B2[i]
        for j in nb:B3[i]|=B2[j]
    full=(1<<n)-1
    best=min((full^(a|b)).bit_count() for a,b in product(B2,B1))
    assert max(x.bit_count() for x in B3)==n
    return n,best
if __name__=='__main__':
    for t in range(1,6):
        for u in range(0,6):
            print(t,u,check(t,u))
