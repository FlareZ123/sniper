from collections import Counter, deque
from itertools import combinations
from math import comb
from check_leading_agent95 import components, deficit

def mul(A,B,L):
    C=Counter()
    for (a,s),v in A.items():
        for (b,t),w in B.items():
            if a+b<=L: C[a+b,s+t]+=v*w
    return C

def shift(A,a,s,L): return Counter({(b+a,t+s):v for (b,t),v in A.items() if b+a<=L})
ONE=Counter({(0,0):1})

def count_trunc(n,edges,L):
    root=n; adj=[[] for _ in range(n+1)]
    for u,v in edges: adj[u].append(v);adj[v].append(u)
    Q=ONE; delta=0
    for X in components(n+1,edges):
        m=sum(len(adj[u]) for u in X)//2; rooted=root in X
        tree=(not rooted and m==len(X)-1)
        protect=min(X) if tree else root
        if tree: delta-=1
        deg={u:len(adj[u]) for u in X}; queue=deque(u for u in X if u!=protect and deg[u]<=1)
        alive=set(X); F={u:[ONE,ONE] for u in X}
        while queue:
            u=queue.popleft()
            if u not in alive: continue
            alive.remove(u); par=[v for v in adj[u] if v in alive];assert len(par)==1
            v=par[0]
            for spin in (0,1):
                g=shift(F[u][0],spin,0,L)+shift(F[u][1],0,1,L)
                F[v][spin]=mul(F[v][spin],g,L)
            deg[v]-=1
            if v!=protect and deg[v]==1: queue.append(v)
        if tree:
            assert alive=={protect}
            D=shift(F[protect][0],1,0,L)+shift(F[protect][1],0,1,L)
        else:
            E=[(u,v) for u,v in edges if u in alive and v in alive]
            ids=sorted(alive); pos={u:i for i,u in enumerate(ids)}
            localE=[(pos[u],pos[v]) for u,v in E]
            rootpos=pos.get(root,-1); seen=set();D=Counter()
            for k in range(min(2*L,len(E))+1):
                for cut in combinations(range(len(E)),k):
                    cc=components(len(ids),localE,cut)
                    masks=[sum(1<<j for j in c) for c in cc if rootpos not in c]
                    for mask in range(1<<len(masks)):
                        T=sum(t for j,t in enumerate(masks) if mask>>j&1)
                        if T in seen: continue
                        seen.add(T)
                        d=deficit(len(ids),localE,T)
                        assert d>=0
                        if d>L: continue
                        P=Counter({(d,T.bit_count()):1})
                        for j,u in enumerate(ids):P=mul(P,F[u][T>>j&1],L)
                        D+=P
        Q=mul(Q,D,L)
    return delta,Q

def coeffs(n,edges,b,k):
    delta,N=count_trunc(n,edges,k+1)
    exists=any(s>0 and j==0 for (j,s) in N)
    D=b+1-delta if exists else b
    a=[]
    for j in range(k+1):
        z=int(D-j==b)
        for (a0,s),v in N.items():
            if s==0:continue
            ell=b+1-(delta+a0)-D+j
            if ell>=0:
                c=lambda r:comb(s,r) if 0<=r<=s else 0
                z+=v*(-1)**ell*(c(ell)-c(ell-1))
        a.append(z)
    return D,a

def brute_poly(n,es,b):
    P=Counter({b:1})
    for S in range(1,1<<n):
        s=S.bit_count();u=b-deficit(n,es,S)-s
        for i in range(s+1):
            c=(-1)**(s-i)*comb(s,i)
            P[u+i]+=c; P[u+i+1]+=c
    D=max(j for j,v in P.items() if v)
    return D,[P[D-j] for j in range(4)]

if __name__=='__main__':
    c=0
    for n in range(5):
        types=list(combinations(range(n+1),2))
        for mask in range(1<<len(types)):
            es=[e for j,e in enumerate(types) if mask>>j&1]
            b=len(es)+1
            d,N=count_trunc(n,es,3)
            ds=[(deficit(n,es,S),S.bit_count()) for S in range(1<<n)]
            d0=min(a for a,s in ds)
            assert d==d0 and N==Counter((a-d0,s) for a,s in ds if a-d0<=3)
            assert coeffs(n,es,b,3)==brute_poly(n,es,b)
            c+=1
    print('Near-leading exact regression cases:',c)
