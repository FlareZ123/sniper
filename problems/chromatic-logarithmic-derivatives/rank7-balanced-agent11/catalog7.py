#!/usr/bin/env python3
# Exact catalogue by cubic expansion. Based on Agent32 rank6-balanced-agent32/catalog.py.
import time

def canonical(n,E):
    A=[[0]*n for _ in range(n)]
    for u,v in E:
        A[u][v]+=1
        if u!=v:A[v][u]+=1
    def refine(P):
        while True:
            Q=[]
            for C in P:
                bins={}
                for i in C:
                    s=(A[i][i],)+tuple(tuple(sorted(A[i][j] for j in D)) for D in P)
                    bins.setdefault(s,[]).append(i)
                Q.extend(tuple(bins[k]) for k in sorted(bins))
            Q=tuple(Q)
            if len(Q)==len(P):return Q
            P=Q
    def rec(P):
        P=refine(P)
        if len(P)==n:
            order=[C[0] for C in P]
            return tuple(A[i][j] for a,i in enumerate(order) for j in order[a:])
        k=min((len(C),i) for i,C in enumerate(P) if len(C)>1)[1]
        C=P[k]
        return min(rec(P[:k]+((i,),tuple(j for j in C if j!=i))+P[k+1:]) for i in C)
    return rec((tuple(range(n)),))
def decode(n,key):
    out=[];k=0
    for i in range(n):
        for j in range(i,n):out.extend([(i,j)]*key[k]);k+=1
    return out

def expand(n,E):
    a,b=n,n+1;p=len(E)
    for i,(u,v) in enumerate(E):
        yield E[:i]+E[i+1:]+[(u,a),(v,a),(a,b),(b,b)]
        yield E[:i]+E[i+1:]+[(u,a),(a,b),(a,b),(b,v)]
        for j in range(i+1,p):
            x,y=E[j]
            yield [e for k,e in enumerate(E) if k not in (i,j)]+[(u,a),(v,a),(x,b),(y,b),(a,b)]
def simple(E):return len({tuple(sorted(e)) for e in E})==len(E) and all(u!=v for u,v in E)
def generate(maxn=12,only_simple_last=True):
    G=[[(0,1)]*3,[(0,0),(0,1),(1,1)]]
    for n in range(2,maxn,2):
        t=time.monotonic();D={}
        for E in G:
            for H in expand(n,E):
                if n+2==maxn and only_simple_last and not simple(H):continue
                k=canonical(n+2,H)
                if k not in D:D[k]=decode(n+2,k)
        G=list(D.values())
        print('GEN',n+2,len(G),'simple',sum(map(simple,G)),'seconds',time.monotonic()-t,flush=True)
    return sorted(G)
if __name__=='__main__':
    import sys
    G=generate(12,not ('--all' in sys.argv))
    with open(sys.argv[1],'w') as f:
        print(len(G),file=f)
        for E in G:print(' '.join(str(i) for e in E for i in e),file=f)
