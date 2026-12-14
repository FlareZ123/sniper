from itertools import product
import random

def degrees(T):
    n=len(T)
    return [sum(T[i][j] for j in range(n)) for i in range(n)]

def regularize(T):
    n=len(T)
    assert n%2==1
    d=(n-1)//2
    T=[row[:] for row in T]
    initial=sum(abs(x-d) for x in degrees(T))
    flips=0
    steps=0
    while True:
        deg=degrees(T)
        surplus=[u for u in range(n) if deg[u]>d]
        deficit=[v for v in range(n) if deg[v]<d]
        if not surplus:
            assert all(x==d for x in deg)
            break
        u,v=surplus[0],deficit[0]
        if T[u][v]:
            path=[u,v]
        else:
            assert T[v][u]
            w=next((w for w in range(n) if w not in (u,v) and T[u][w] and T[w][v]),None)
            assert w is not None, (T,u,v,deg)
            path=[u,w,v]
        before=degrees(T)
        for a,b in zip(path,path[1:]):
            assert T[a][b] and not T[b][a]
            T[a][b]=0
            T[b][a]=1
            flips+=1
        after=degrees(T)
        assert after[u]==before[u]-1 and after[v]==before[v]+1
        for x in path[1:-1]:
            assert after[x]==before[x]
        assert sum(abs(x-d) for x in after)==sum(abs(x-d) for x in before)-2
        steps+=1
    assert flips<=initial
    return T,initial,flips,steps

def tournament_from_mask(n,mask):
    T=[[0]*n for _ in range(n)]
    k=0
    for i in range(n):
        for j in range(i+1,n):
            bit=(mask>>k)&1
            k+=1
            T[i][j]=bit
            T[j][i]=1-bit
    return T

def check_n(n,masks):
    total=0
    maxflips=0
    for mask in masks:
        T=tournament_from_mask(n,mask)
        R,D,L,S=regularize(T)
        assert all(x==(n-1)//2 for x in degrees(R))
        maxflips=max(maxflips,L)
        total+=1
    return total,maxflips

for n in (3,5):
    total,maxflips=check_n(n,range(1<<(n*(n-1)//2)))
    print(f"n={n}: PASS all {total} tournaments; max repair flips={maxflips}")
rng=random.Random(2026121420)
for n in (7,9,11):
    N=n*(n-1)//2
    masks=[rng.getrandbits(N) for _ in range(2000)]
    total,maxflips=check_n(n,masks)
    print(f"n={n}: PASS {total} seeded tournaments; max repair flips={maxflips}")
