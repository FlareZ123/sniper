#!/usr/bin/env python3
"""Independent interval DP, exhaustive literal move oracle, compressed replay."""
from functools import lru_cache
from itertools import product
from random import Random

def orders(n):
    def rec(r):
        i=len(r)
        if i==n:
            yield [(u,v) for u in range(n) for v in range(u+1,r[u]+1)]
        else:
            for k in range(max(i,r[-1] if r else 0),n):yield from rec(r+[k])
    yield from rec([])

def sweep(G,C,D,left=True):
    n=len(C);C=list(C);D=list(D);M=[]
    if not left:C=C[::-1];D=D[::-1]
    D[0]=0
    for v in range(n-1,0,-1):
        if C[v]<D[v]:return None
        p=(C[v]-D[v])//2
        W=[w for w in range(v-1,-1,-1) if ((w,v) if left else (n-1-v,n-1-w)) in G]
        if not W:continue
        def send(w,q):
            if q:
                C[v]-=2*q;C[w]+=q
                M.append((v,w,q) if left else (n-1-v,n-1-w,q))
        for w in W:
            if not p:break
            q=min(p,D[w]-C[w]) if C[w]<D[w] else min(p,(C[w]-D[w])%2)
            send(w,q);p-=q
        send(W[-1],p)
    return C[0],M

def full(G,C,D,return_moves=False):
    n=len(C);A=[None]*n;B=[None]*n
    if C[0]>=D[0]:A[0]=(C[0]-D[0],[])
    B[0]=(max(0,D[0]-C[0]),[])
    for j in range(1,n):
        for i in range(j):
            H={(u-i,v-i) for u,v in G if i<=u<v<=j}
            if A[i] is not None:
                t=A[i][0];r=sweep(H,[t]+list(C[i+1:j+1]),[0]+list(D[i+1:j])+[0],False)
                if r is not None:
                    y,m=r;val=max(0,D[j]-y)
                    if B[j] is None or val<B[j][0]:B[j]=(val,A[i][1]+[(u+i,v+i,p) for u,v,p in m])
            if B[i] is not None and C[j]>=D[j]:
                t=B[i][0];hi=C[j]-D[j];lo=0
                def f(p):
                    r=sweep(H,[0]+list(C[i+1:j])+[p],[0]+list(D[i+1:j])+[0],True)
                    return r if r is not None and r[0]>=t else None
                if f(hi) is not None:
                    while lo<hi:
                        mid=(lo+hi)//2
                        if f(mid) is not None:hi=mid
                        else:lo=mid+1
                    y,m=f(lo);val=C[j]-D[j]-lo
                    if A[j] is None or val>A[j][0]:A[j]=(val,B[i][1]+[(u+i,v+i,p) for u,v,p in m])
    ok=A[-1] is not None or B[-1] is not None and B[-1][0]==0
    if not ok:return None if return_moves else False
    M=A[-1][1] if A[-1] is not None else B[-1][1]
    V=list(C)
    for u,v,p in M:
        assert tuple(sorted((u,v))) in G and V[u]>=2*p,(G,C,D,M,u,v,p,V)
        V[u]-=2*p;V[v]+=p
    assert all(a>=b for a,b in zip(V,D)),(G,C,D,M,V)
    return M if return_moves else True

def literal(n,E,D,directed=False):
    g=[[] for _ in range(n)]
    for u,v in E:
        if not directed:g[u].append(v)
        g[v].append(u)
    @lru_cache(None)
    def go(C):
        if all(a>=b for a,b in zip(C,D)):return True
        if sum(C)<=sum(D):return False
        for u in range(n):
            if C[u]<2:continue
            v=list(C);v[u]-=2
            for w in g[u]:
                v[w]+=1
                if go(tuple(v)):return True
                v[w]-=1
        return False
    return go

def tuples(n,total):
    if n==0:
        if total==0:yield ()
    else:
        for j in range(total+1):
            for tail in tuples(n-1,total-j):yield (j,)+tail

def upto(n,total):
    for p in range(total+1):yield from tuples(n,p)

def tests():
    count=0
    for n in range(1,5):
        allc=list(upto(n,5))
        for E in orders(n):
            G=set(E)
            for D in allc:
                go=literal(n,E,D);leftgo=literal(n,E,D,True)
                for C in allc:
                    if sum(C)<sum(D):continue
                    r=sweep(G,C,D); assert (r is not None and r[0]>=D[0])==leftgo(C),(G,C,D,r)
                    assert full(G,C,D)==go(C),(G,C,D)
                    count+=1
        print('exhaustive n',n,'cumulative',count,'PASS',flush=True)
    rng=Random(271630);cnt=0
    for n in range(5,11):
        gs=list(orders(n)) if n<=7 else None
        for _ in range(500):
            if gs is not None:E=rng.choice(gs)
            else:
                R=[]
                for i in range(n):R.append(rng.randrange(max(i,R[-1] if R else 0),n))
                E=[(i,j) for i in range(n) for j in range(i+1,R[i]+1)]
            C=[0]*n;D=[0]*n
            for _ in range(rng.randrange(12)):C[rng.randrange(n)]+=1
            for _ in range(rng.randrange(8)):D[rng.randrange(n)]+=1
            C=tuple(C);D=tuple(D);G=set(E)
            r=sweep(G,C,D);assert (r is not None and r[0]>=D[0])==literal(n,E,D,True)(C)
            assert full(G,C,D)==literal(n,E,D)(C),(G,C,D)
            cnt+=1
    print('random',cnt,'PASS',flush=True)
    for n in range(1,11):
        for _ in range(5):
            G={(i,j) for i in range(n) for j in range(i+1,min(n,i+3))}
            C=tuple(rng.randrange(1<<128) for i in range(n));D=tuple(rng.randrange(1<<126) for i in range(n))
            full(G,C,D)
    print('binary 128-bit replay 50 cases PASS')
if __name__=='__main__':tests()
