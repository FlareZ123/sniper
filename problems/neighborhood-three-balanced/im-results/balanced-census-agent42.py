#!/usr/bin/env python3
"""Exact unlabeled q=3 balanced census via internal blocks and stabilizers."""
from itertools import combinations, product, permutations
from functools import lru_cache
from collections import defaultdict
from time import monotonic
import sys

def graph_code(adj):
    n=len(adj)
    cells=defaultdict(list)
    for i,a in enumerate(adj):cells[a.bit_count()].append(i)
    start=tuple(tuple(cells[d]) for d in sorted(cells))
    def refine(P):
        while True:
            masks=[sum(1<<v for v in C) for C in P]
            new=[]
            for C in P:
                if len(C)==1:new.append(C);continue
                groups=defaultdict(list)
                for v in C:groups[tuple((adj[v]&m).bit_count() for m in masks)].append(v)
                new.extend(tuple(groups[s]) for s in sorted(groups))
            if len(new)==len(P):return tuple(new)
            P=tuple(new)
    def walk(P):
        P=refine(P)
        candidates=[(len(C),i) for i,C in enumerate(P) if len(C)>1]
        if not candidates:
            order=[C[0] for C in P];code=0
            for i,v in enumerate(order):
                for w in order[i+1:]:code=(code<<1)|((adj[v]>>w)&1)
            return code
        _,i=min(candidates);C=P[i];best=None;seen=[]
        for v in C:
            if any(((adj[v]^adj[w])&~((1<<v)|(1<<w)))==0 for w in seen):continue
            seen.append(v)
            z=walk(P[:i]+((v,),tuple(w for w in C if w!=v))+P[i+1:])
            if best is None or z<best:best=z
        return best
    return walk(start)

def connected(adj):
    if not adj:return False
    seen=1;front=1
    while front:
        bit=front&-front;front-=bit;v=bit.bit_length()-1
        nxt=adj[v]&~seen;seen|=nxt;front|=nxt
    return seen==(1<<len(adj))-1

def from_edges(n,E):
    adj=[0]*n
    for u,v in E:adj[u]|=1<<v;adj[v]|=1<<u
    return tuple(adj)

@lru_cache(None)
def internal(n,e):
    seen={};edges=list(combinations(range(n),2))
    for E in combinations(edges,e):
        adj=from_edges(n,E)
        if any(a==0 for a in adj):continue
        key=graph_code(adj)
        if key in seen:continue
        order=sorted(range(n),key=lambda v:(adj[v].bit_count(),v));inv={v:i for i,v in enumerate(order)}
        adj=tuple(sum(1<<inv[w] for w in range(n) if (adj[v]>>w)&1) for v in order)
        deg=tuple(a.bit_count() for a in adj)
        groups=defaultdict(list)
        for i,d in enumerate(deg):groups[d].append(i)
        aut=[]
        for imgs in product(*(permutations(C) for C in groups.values())):
            p=list(range(n))
            for C,img in zip(groups.values(),imgs):
                for u,v in zip(C,img):p[u]=v
            if all(sum(1<<p[w] for w in range(n) if (adj[v]>>w)&1)==adj[p[v]] for v in range(n)):aut.append(tuple(p))
        seen[key]=(key,adj,deg,tuple(aut))
    return tuple(seen[k] for k in sorted(seen))

@lru_cache(None)
def row_options(n,k):return tuple(sum(1<<j for j in c) for c in combinations(range(n),k))

@lru_cache(None)
def matrices(a,b):
    m,n=len(a),len(b)
    if sum(a)!=sum(b) or max(a,default=0)>n or max(b,default=0)>m:return ()
    out=[];rows=[0]*m
    order=sorted(range(m),key=lambda i:-a[i])
    def rec(k,rem):
        if k==m:
            if not any(rem):out.append(tuple(rows))
            return
        if any(x<0 or x>m-k for x in rem):return
        i=order[k];avail=sum(1<<j for j,x in enumerate(rem) if x);must=sum(1<<j for j,x in enumerate(rem) if x==m-k)
        for bits in row_options(n,a[i]):
            if bits&~avail or must&~bits:continue
            rows[i]=bits;rec(k+1,tuple(x-((bits>>j)&1) for j,x in enumerate(rem)))
    rec(0,b)
    return tuple(out)

@lru_cache(None)
def mask_perm(p):
    return tuple(sum(1<<p[j] for j in range(len(p)) if (m>>j)&1) for m in range(1<<len(p)))

def transform(M,p,q):
    out=[0]*len(p);mp=mask_perm(q)
    for i,a in enumerate(M):out[p[i]]=mp[a]
    return tuple(out)

def orbits(mats,group,i,j,stabilizer=True):
    seen=set()
    for M in mats:
        if M in seen:continue
        stab=[]
        for g in group:
            z=transform(M,g[i],g[j]);seen.add(z)
            if z==M and stabilizer:stab.append(g)
        yield M,tuple(stab)

def assemble(A,B,C,X,Y,Z):
    m,n,l=len(A),len(B),len(C);adj=list(A)+[a<<m for a in B]+[a<<(m+n) for a in C]
    for i,j,M,off in [(0,m,X,m),(0,m+n,Y,m+n),(m,m+n,Z,m+n)]:
        for u,bits in enumerate(M):
            adj[i+u]|=bits<<off
            while bits:
                t=bits&-bits;bits-=t;v=t.bit_length()-1;adj[j+v]|=1<<(i+u)
    return tuple(adj)

def census(n,verbose=False):
    codes=set();conn=set();colored=0;profiles=0;start=monotonic()
    for a in range(2,n//3+1):
        for b in range(a,(n-a)//2+1):
            c=n-a-b
            for e in range((c+1)//2,a*(a-1)//2+1):
                Ia,Ib,Ic=internal(a,e),internal(b,e),internal(c,e)
                for A,B,C in product(Ia,Ib,Ic):
                    if (a==b and A[0]>B[0]) or (b==c and B[0]>C[0]):continue
                    X,Y,Z=matrices(A[2],B[2]),matrices(A[2],C[2]),matrices(B[2],C[2])
                    if not X or not Y or not Z:continue
                    profiles+=1
                    AB=tuple(product(A[3],B[3]))
                    for x,stab_ab in orbits(X,AB,0,1):
                        ABC=tuple((p,q,r) for p,q in stab_ab for r in C[3])
                        for y,stab_abc in orbits(Y,ABC,0,2):
                            for z,_ in orbits(Z,stab_abc,1,2,False):
                                adj=assemble(A[1],B[1],C[1],x,y,z)
                                colored+=1
                                code=graph_code(adj);codes.add(code)
                                if connected(adj):conn.add(code)
                if verbose:print('profile',n,(a,b,c),e,'codes',len(codes),'colored',colored,'time',round(monotonic()-start,2),flush=True)
    return len(codes),len(conn),colored,profiles,monotonic()-start

def brute(n):
    codes=set();conn=set();E=list(combinations(range(n),2))
    for mask in range(1<<len(E)):
        adj=from_edges(n,(e for i,e in enumerate(E) if mask>>i&1))
        if any(a.bit_count()==0 or a.bit_count()%3 for a in adj):continue
        for col in product(range(3),repeat=n):
            if all(len({sum(col[w]==j for w in range(n) if (adj[v]>>w)&1) for j in range(3)})==1 for v in range(n)):
                code=graph_code(adj);codes.add(code)
                if connected(adj):conn.add(code)
                break
    return len(codes),len(conn)

if __name__=='__main__':
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 0;hi=int(sys.argv[2]) if len(sys.argv)>2 else lo
    for n in range(lo,hi+1):
        z=census(n,verbose='--verbose' in sys.argv);print(n,*z,flush=True)
        if n<=6 and n>0:assert z[:2]==brute(n)
