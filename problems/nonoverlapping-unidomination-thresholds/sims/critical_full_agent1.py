#!/usr/bin/env python3
"""Independent finite diagnostics for critical slack, full-cover ports, and rank bounds."""
from itertools import combinations
from random import Random
from math import isqrt
from agent1_thresholds import graph, edges, optimum, rational_cut, ceil_root

def max_packing_size(g):
    n=len(g)
    best=0
    for s in range(1<<n):
        if s.bit_count()<=best: continue
        union=0
        for i in range(n):
            if s>>i&1:
                if union & g[i]: break
                union |= g[i]
        else: best=s.bit_count()
    return best

def critical(g,K,bip=False):
    n=len(g); a=2 if bip else 1
    T=isqrt(a*n); T+=T*T<a*n; T+=K
    if T>n: return False
    if K==0 and (not bip or n>=2): return True
    if not bip:
        cap=T if T<6 else 2*K
    else:
        cap=min(T,16*(K+1)+1)
    for r in range(1,min(cap,n)+1):
        for p in combinations(g,r):
            u=0
            for nb in p:
                if u&nb: break
                u|=nb
            else:
                if u.bit_count()>=T or (r==cap and cap<T): return True
    return False

def full(g,exception=None,avoid=None):
    best=-1
    for s in range(1<<len(g)):
        if avoid is not None and s>>avoid&1: continue
        score=0
        for i,nb in enumerate(g):
            k=(s&nb).bit_count()
            if not k and i!=exception: break
            score += k==1
        else: best=max(best,score)
    return best

def full_join(parts,p,roots):
    off,es=[],[]; n=0
    for g in parts:
        off.append(n); es += [(n+i,n+j) for i,j in edges(g)]; n+=len(g)
    overhead=0
    for i,v in enumerate(roots,1):
        L=parts[i][v].bit_count()+1
        a=n; n+=1; overhead+=1+2*L
        es += [(off[0]+p,a),(off[i]+v,a)]
        for _ in range(L):
            es += [(a,n),(n,n+1)]; n+=2
    return graph(n,es),overhead

def parity_graph(d):
    M=(1<<d)-1
    return graph(2*M,[(x-1,M+y-1) for x in range(1,M+1) for y in range(1,M+1) if (x&y).bit_count()%2])

def rank(X):
    basis={}
    for x in X:
        while x:
            j=x.bit_length()-1
            if j in basis: x^=basis[j]
            else: basis[j]=x; break
    return len(basis)

def rank_checks():
    n=0
    for d in range(7,101):
        for r in range(2,d+1):
            for s in range(2,d+1):
                if r+s>=d:
                    assert (r+1)*2**(d-r)+(s+1)*2**(d-s)-2 <= 2**d
                    n+=1
    small=0
    for d in (2,3):
        M=2**d-1
        v=list(range(1,M+1))
        subsets=[[x for x in v if mask>>(x-1)&1] for mask in range(1<<M)]
        data=[]
        for X in subsets:
            r=rank(X)
            c=sum(rank(X[:i]+X[i+1:])<r for i in range(len(X)))
            counts=[sum((x&y).bit_count()%2 for y in X) for x in v]
            assert sum(k==0 for k in counts)==2**(d-r)-1
            assert sum(k==1 for k in counts)==c*2**(d-r)
            data.append((r,counts))
        for X,(r,xc) in zip(subsets,data):
            for Y,(s,yc) in zip(subsets,data):
                if all(k or a in X or a==1 for a,k in zip(v,yc)) and all(k or b in Y for b,k in zip(v,xc)):
                    assert r+s>=d
                    small+=1
    for d in (7,8,9):
        g=parity_graph(d); M=(1<<d)-1
        mask=(1<<M)|sum(1<<(x-1) for x in range(1,M+1) if not x&1)
        counts=[(mask&nb).bit_count() for nb in g]
        assert min(counts)>=1 and counts.count(1)==M+1
    return n,small

def main():
    rng=Random(223196)
    gcount=bcount=0
    for n in range(1,7):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            g=graph(n,[e for j,e in enumerate(es) if mask>>j&1]); f=optimum(g)
            for K in (0,1,2,3):
                T=ceil_root(n,2)+K
                assert critical(g,K)==(f>=T)
            gcount+=1
    for a in range(1,5):
        for b in range(1,5):
            if a*b>12:continue
            es=[(i,a+j) for i in range(a) for j in range(b)]
            for mask in range(1<<len(es)):
                g=graph(a+b,[e for j,e in enumerate(es) if mask>>j&1]);f=optimum(g)
                for K in (0,1,2,3):
                    assert critical(g,K,True)==(f>=ceil_root(2*(a+b),2)+K)
                bcount+=1
    ports=0
    for _ in range(75):
        n=rng.randrange(2,5)
        g0=graph(n,[(i,j) for i,j in combinations(range(n),2) if rng.randrange(2)])
        U=full(g0)
        roots=[i for i in range(n) if full(g0,i)==U and full(g0,avoid=i)==U]
        if not roots:continue
        m=rng.randrange(1,5)
        g1=graph(m,[(i,j) for i,j in combinations(range(m),2) if rng.randrange(2)])
        p=rng.choice(roots); v=rng.randrange(m)
        h,t=full_join([g0,g1],p,[v])
        assert full(h)==U+full(g1)+t
        ports+=1
    ranks,small=rank_checks()
    for a in range(1,5):
        es=[(0,i) for i in range(1,a+1)]
        es += [(i,a+1+(i-1)*2*a+j) for i in range(1,a+1) for j in range(2*a)]
        assert optimum(graph(1+a+2*a*a,es))==4*a
    print('PASS general',gcount,'bipartite',bcount,'ports',ports,'rank arithmetic',ranks,'small partial-cover states',small,'tree pads 4')

if __name__=='__main__':main()
