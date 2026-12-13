#!/usr/bin/env python3
"""Independent exact finite diagnostics for boundary walk / rooted maximum lemmas.
Requires networkx for unlabeled-tree generation; all counts are Python integers.
"""
from functools import lru_cache
from itertools import product
import networkx as nx

@lru_cache(None)
def walk(k, t):
    z = [1] * (k + 1)
    for _ in range(t):
        z = [(z[i-1] if i else 0) + (z[i+1] if i<k else 0) for i in range(k+1)]
    return tuple(z)

def advance(z, t):
    for _ in range(t):
        z = [(z[i-1] if i else 0) + (z[i+1] if i+1<len(z) else 0) for i in range(len(z))]
    return z

def bundle_H(k,a,m,c):
    # Transfer kernel directly counts the independent m middle labels.
    left=walk(k,a)
    return sum(left[i]*c[j]*sum(abs(i-h)==1 and abs(j-h)==1 for h in range(k+1))**m
               for i in range(k+1) for j in range(k+1) if abs(i-j)<=2)

def path_C(k,t):
    return sum(walk(k,t))-sum(walk(k-1,t))

def profile(T,r,k):
    def rec(v,p):
        z=[1]*(k+1)
        for w in T[v]:
            if w==p: continue
            q=advance(rec(w,v),1)
            z=[a*b for a,b in zip(z,q)]
        return z
    return rec(r,-1)

def max_hist(T,r):
    # Count assignments with max <= k by DP on one-sided interval [-n,k].
    n=len(T)
    def F(k):
        def rec(v,p):
            z=[1]*(n+k+1)
            for w in T[v]:
                if w==p:continue
                q=advance(rec(w,v),1)
                z=[a*b for a,b in zip(z,q)]
            return z
        return rec(r,-1)[n]
    f=[F(k) for k in range(n)]
    return [f[0]]+[f[k]-f[k-1] for k in range(1,n)]

def check():
    bcount=0
    for a,b,m in product(range(13),range(13),range(1,9)):
        s=a+b
        for k in range(1,s+m+2):
            C=bundle_H(k,a,m,walk(k,b))-bundle_H(k-1,a,m,walk(k-1,b))
            assert C*2**(m+1)>=(2**m+2)*path_C(k,s+m+1)
            bcount+=1
    dcount=0
    maxcount=0
    for n in range(1,11):
        trees=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        p=max_hist(nx.path_graph(n),0)
        pstop=[sum(max(0,i-k)*x for i,x in enumerate(p)) for k in range(n)]
        for T in trees:
            for r in T:
                h=max_hist(T,r)
                assert sum(h)==2**(n-1)
                for k in range(n):
                    assert sum(max(0,i-k)*x for i,x in enumerate(h))<=pstop[k]
                    maxcount+=1
                if n>8:continue
                for k in range(1,n+10):
                    c=profile(T,r,k);d=profile(T,r,k-1)
                    for a in range(0,7,2):
                        C=bundle_H(k,a,2,c)-bundle_H(k-1,a,2,d)
                        P=sum(advance(c,a+3))-sum(advance(d,a+3))
                        assert 8*C>=6*P
                        dcount+=1
    print('PASS bundle-tail=%d even-diamond=%d rooted-stoploss=%d'%(bcount,dcount,maxcount))
    # Genuine local replacement obstruction: C is star rooted at leaf, odd a.
    T=nx.star_graph(7);k=2;a=1;r=1
    c=profile(T,r,k);d=profile(T,r,k-1)
    C=bundle_H(k,a,2,c)-bundle_H(k-1,a,2,d)
    P=sum(advance(c,a+3))-sum(advance(d,a+3))
    assert 8*C<6*P
    print('odd-diamond obstruction CDF counts',C,6*2**(a+len(T)-1),P,2**(a+3+len(T)-1))
    # Good parity is essential even for pendant K_{2,m}, m>=3.
    a=0;m=3
    C=bundle_H(k,a,m,c)-bundle_H(k-1,a,m,d)
    P=sum(advance(c,a+m+1))-sum(advance(d,a+m+1))
    assert 2**(m+1)*C<(2**m+2)*P
    print('pendant-K23 obstruction CDF counts',C,(2**m+2)*2**(a+len(T)-1),P,2**(a+m+1+len(T)-1))

if __name__=='__main__':check()
