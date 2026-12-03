#!/usr/bin/env python3
"""Complete connected cubic multigraph catalogue and independent profile counts."""
import argparse
import time
from collections import Counter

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
        # Attach a loop leaf to a subdivided edge.
        yield E[:i]+E[i+1:]+[(u,a),(v,a),(a,b),(b,b)]
        # Split one edge twice and insert a parallel edge between the new vertices.
        yield E[:i]+E[i+1:]+[(u,a),(a,b),(a,b),(b,v)]
        for j in range(i+1,p):
            x,y=E[j]
            yield [e for k,e in enumerate(E) if k not in (i,j)]+[(u,a),(v,a),(x,b),(y,b),(a,b)]

def simple_kernel(E):
    return len(set(E))==len(E) and all(u!=v for u,v in E)

def generate(maxn):
    G=[[(0,1)]*3,[(0,0),(0,1),(1,1)]]
    for n in range(2,maxn,2):
        t=time.monotonic();D={}
        for E in G:
            for H in expand(n,E):
                k=canonical(n+2,H)
                if k not in D:D[k]=decode(n+2,k)
        G=list(D.values())
        print('GEN',n+2,len(G),'simple',sum(map(simple_kernel,G)),'seconds',time.monotonic()-t,flush=True)
    return [E for E in G if simple_kernel(E)]+[E for E in G if not simple_kernel(E)]

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c

def count(E,max_order):
    p=len(E);v=2*p//3;b=p-v+1;total=0
    for s in range(1,(max_order+b-1)//p+1):
        a=[1]
        for (u,w),m in Counter(E).items():
            if u==w and s==1:a=[0];break
            if u==w and s==2:f=[0,1]
            elif u!=w and s==1:f=[0]*(m-1)+[m,1]
            else:
                f=[1]
                for _ in range(m):f=mul(f,[1,1])
            a=mul(a,f)
        # The all-long vector is represented at the next base.
        total+=sum(a[:min(p,max_order+b-s*p)])
    return total

def load(path):
    a=list(map(int,open(path).read().split()));n=a[0]
    assert (len(a)-1)%(2*n)==0
    p=(len(a)-1)//(2*n);E=[]
    for k in range(n):E.append(list(zip(a[1+2*p*k:1+2*p*(k+1):2],a[2+2*p*k:1+2*p*(k+1):2])))
    return E

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('vertices',type=int);ap.add_argument('output');ap.add_argument('--read',action='store_true');args=ap.parse_args()
    G=load(args.output) if args.read else generate(args.vertices)
    if not args.read:
        with open(args.output,'w') as f:
            print(len(G),file=f)
            for E in G:print(' '.join(str(i) for e in E for i in e),file=f)
    print('TOTAL KERNELS',len(G),'simple',sum(map(simple_kernel,G)))
    for n in [50,51]:print('PROFILE COUNT',n,sum(count(E,n) for E in G))
