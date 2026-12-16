#!/usr/bin/env python3
"""Exact all-length counts for the q=2 triangular residual exception.
No external dependencies. The finite checks do not prove eventual rigidity.
"""
from functools import lru_cache
from itertools import combinations
from math import comb, prod
import argparse


def fall(n,k):
    if n < 0 or k < 0 or k > n:
        return 0
    return prod(range(n-k+1,n+1))


def u_sequence(s,gmax):
    # U_s(g) = sum_c binom(g,c) (s)_c. Consecutive recurrence from
    # the EGF exp(z)(1+z)^s; exact but not all coefficients positive.
    a,b=0,1
    for g in range(gmax+1):
        yield b
        a,b=b,(s+1-g)*b+g*a


def split_paths(h,L):
    """All x(C)-y(O) words in the split core incl. empty word."""
    if h < 0 or L < 0:
        raise ValueError('negative size')
    f=1
    total=0
    for o,u in enumerate(u_sequence(h,L)):
        total+=f*u
        f*=L-o
    return total


def repeated_pair_cap(h,m):
    L=m-h-2
    if L<2:
        raise ValueError('need two additional outside vertices')
    return split_paths(h,L)-1+4*(split_paths(h,L-1)-split_paths(h,L-2))


def forced_pendant(h,A,eps,eta,j):
    """Base split-path count with prescribed boundary/internal pairs.
    h is internal clique order, A internal outside order, j internal pairs.
    This is the path-incidence matching count, not a Hamilton-only formula.
    """
    a=1-eps+eta
    K=h-eta
    V=A-eps
    s=K-j
    if s<0 or V<j: return 0
    us=list(u_sequence(s,V+1-a-j)) if V+1-a-j>=0 else []
    f=1
    total=0
    for l in range(j,V+1):
        g=l+1-a-j
        if g>=0:
            total+=f*fall(2*l+1-a-j,j)*us[g]
        f*=V-l
    return total


def pendant_cap(h,m,r):
    """Deleted K_(h+1) and r>=2 disjoint pendants; marked C-O anchor."""
    assert 2<=r<=h+1 and m>=h+1+r
    A=m-h-2
    M=r-2
    total=0
    for eps in (0,1):
        for eta in (0,1):
            for j in range(M+1):
                total+=(-1)**(eps+eta+j)*comb(M,j)*forced_pendant(h,A,eps,eta,j)
    return total-1


def matching_cap(m,r):
    assert 2<=r and 2*r<=m
    N=m-2
    d=[1]
    for k in range(1,N+1): d.append(1+k*d[-1])
    total=0
    for j in range(r-1):
        # d[L] = j-th backwards difference of complete-path counts
        for i in range(3):
            L=N-i-j
            total+=(-1)**(i+j)*comb(2,i)*comb(r-2,j)*2**j*d[L]
        d=[d[0]]+[d[k]-d[k-1] for k in range(1,len(d))]
    return total-1


def adjacency(n,missing,virtual=()):
    """Ordinary complete graph with missing pairs, plus degree-two hubs."""
    N=n+len(virtual)
    adj=[0]*N
    F={tuple(sorted(e)) for e in missing}
    for x,y in combinations(range(n),2):
        if (x,y) not in F:
            adj[x]|=1<<y; adj[y]|=1<<x
    for i,(x,y) in enumerate(virtual,n):
        for z in (x,y):
            adj[i]|=1<<z; adj[z]|=1<<i
    return adj


def literal_paths(adj,x,y):
    @lru_cache(None)
    def f(v,mask):
        out=int(bool(adj[v]&(1<<y)))
        choices=adj[v]&mask
        while choices:
            bit=choices&-choices; choices-=bit
            out+=f(bit.bit_length()-1,mask^bit)
        return out
    return f(x,((1<<len(adj))-1)^(1<<x)^(1<<y))


def literal_cap(adj):
    return max(literal_paths(adj,x,y)-1 for x,y in combinations(range(len(adj)),2) if adj[x]&(1<<y))


def test():
    split_count=0; virtual_count=0; pendant_count=0; matching_count=0
    for m in range(5,11):
        for h in range(1,m-3):
            F=list(combinations(range(h+1),2))
            adj=adjacency(m,F)
            L=m-h-2
            x,y=0,h+1
            assert split_paths(h,L)==literal_paths(adj,x,y)
            split_count+=1
            if L>=2:
                p=(h+2,h+3)
                G=adjacency(m,F,(p,p))
                assert repeated_pair_cap(h,m)==literal_paths(G,x,y)-1
                virtual_count+=1
            for r in range(2,min(h+1,m-h-1)+1):
                Fp=F+[(i,h+1+i) for i in range(r)]
                G=adjacency(m,Fp)
                assert pendant_cap(h,m,r)==literal_paths(G,0,h+2)-1,(h,m,r)
                pendant_count+=1
        for r in range(2,m//2+1):
            F=[(2*i,2*i+1) for i in range(r)]
            G=adjacency(m,F)
            assert matching_cap(m,r)==literal_paths(G,0,2)-1,(m,r)
            matching_count+=1
    print('literal tests:',split_count,virtual_count,pendant_count,matching_count)


def boundary(hmin,hmax):
    ptests=0; mtests=0; exceptions=[]
    for h in range(hmin,hmax+1):
        b=h*(h+1)//2
        for m in sorted(set((2*b-3,2*b-2,2*b-1,2*b,2*b-h,2*b-2*h,3*b//2))):
            if m<h+4 or m<2*h-1: continue
            X=repeated_pair_cap(h,m)
            P=pendant_cap(h-1,m,h-1)
            if m<2*b-2:
                ptests+=1
                if X>=P: exceptions.append(('P',h,m-2*b))
            if m>=2*b-2 and h<=22:
                M=matching_cap(m,b-1)
                mtests+=1
                if X<=M: exceptions.append(('M',h,m-2*b))
        if h%10==0: print('h',h,'checked',ptests,mtests,flush=True)
    print('boundary comparisons',ptests,mtests,'exceptions',exceptions)
    assert not exceptions

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--test',action='store_true');p.add_argument('--boundary',nargs=2,type=int)
    args=p.parse_args()
    if args.test: test()
    if args.boundary: boundary(*args.boundary)
