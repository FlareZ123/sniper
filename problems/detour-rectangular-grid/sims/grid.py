#!/usr/bin/env python3
"""Independent exact longest-path DP and pair-closure checker for small grids."""
from itertools import combinations

def distances(m,n):
    N=m*n
    adj=[]
    for i in range(N):
        x,y=divmod(i,n)
        adj.append(sum(1<<(a*n+b) for a,b in [(x-1,y),(x+1,y),(x,y-1),(x,y+1)] if 0<=a<m and 0<=b<n))
    D=[[0]*N for _ in range(N)]
    for s in range(N):
        dp={1<<s:1<<s}
        for used in range(1<<s,1<<N):
            vmask=dp.pop(used,0)
            if not vmask: continue
            length=used.bit_count()-1
            while vmask:
                vbit=vmask&-vmask; vmask^=vbit; v=vbit.bit_length()-1
                D[s][v]=max(D[s][v],length)
                unused=adj[v]&~used
                while unused:
                    ubit=unused&-unused; unused^=ubit
                    new=used|ubit
                    dp[new]=dp.get(new,0)|ubit
    return D

def closure(D,S):
    N=len(D); full=(1<<N)-1
    while True:
        extra=0
        for w in range(N):
            if S>>w&1: continue
            seen=set()
            for v in range(N):
                if S>>v&1:
                    d=D[w][v]
                    if d in seen:
                        extra|=1<<w
                        break
                    seen.add(d)
        if not extra: return S
        S|=extra
        if S==full: return S

def verify(m,n):
    N=m*n; D=distances(m,n)
    parity=[sum(divmod(i,n))%2 for i in range(N)]
    for u,v in combinations(range(N),2):
        S=(1<<u)|(1<<v)
        ans=closure(D,S)
        assert ans==((1<<N)-1 if parity[u]==parity[v] else S),(m,n,u,v,ans)
        if min(m,n)>=3:
            if N%2:
                want=N-1 if parity[u]==parity[v]==0 else N-3 if parity[u]==parity[v]==1 else N-2
                assert D[u][v]==want,(m,n,u,v,D[u][v],want)
            elif parity[u]==parity[v]:
                assert D[u][v]==N-2,(m,n,u,v,D[u][v])
            else:
                assert D[u][v] in (N-1,N-3),(m,n,u,v,D[u][v])
    return N*(N-1)//2

if __name__=='__main__':
    graphs=[(2,n) for n in range(2,9)]+[(3,3),(3,4),(3,5),(3,6),(4,4),(4,5)]
    total=0
    for m,n in graphs:
        p=verify(m,n); total+=p; print(m,n,p,'PASS',flush=True)
    print(len(graphs),total,'PASS')
