#!/usr/bin/env python3
"""Exact binomial moments / distributions of arbitrary mesh patterns on involutions.
Mask bit x+(k+1)*y. Closing the marked support under the involution gives a
small finite template and a symmetric allowed matching graph on its gaps.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations,product
from math import comb
import argparse
from class69_involutions import involutions,count as count69,fast

def standardize(p):
    idx={v:i for i,v in enumerate(sorted(p))}
    return tuple(idx[v] for v in p)

def templates(sigma,tau,R):
    """All marked occurrences inside a support involution, with closure and gap mask."""
    m=len(sigma);k=len(tau);out=[]
    for I in combinations(range(m),k):
        V=tuple(sigma[i] for i in I)
        if standardize(V)!=tau:continue
        def shade(a,b):return (R>>(a+(k+1)*b))&1
        if any(shade(sum(i<j for i in I),sum(v<sigma[j] for v in V)) for j in range(m) if j not in I):continue
        D=sum(1<<j for j in set(I)|set(V));F=0
        for x,y in product(range(m+1),repeat=2):
            a=sum(i<x for i in I);b=sum(v<y for v in V)
            if shade(a,b):F|=1<<(x+(m+1)*y)
        out.append((D,F))
    return out

def graph(m,F):
    """Forbid both an edge in the overlay and its transpose."""
    h=m+1
    return tuple(tuple(int(not((F>>(i+h*j)&1) or (F>>(j+h*i)&1))) for j in range(h)) for i in range(h))

@lru_cache(None)
def canonical_graph(A):
    # A cheap, deterministic ordering refinement only. No merging of
    # nonisomorphic graphs; all permutations of equal graph are equivalent.
    idx=sorted(range(len(A)),key=lambda i:(A[i][i],sum(A[i]),i))
    return tuple(tuple(A[i][j] for j in idx) for i in idx)

@lru_cache(None)
def overlay_graphs(tau,R,r,N):
    k=len(tau);out=Counter()
    if r==0:return Counter({((1,),):1})
    for m in range(k,min(2*k*r,N)+1):
        full=(1<<m)-1
        for sigma in involutions(m):
            J=templates(sigma,tau,R)
            for family in combinations(J,r):
                D=F=0
                for d,f in family:D|=d;F|=f
                if D==full:out[canonical_graph(graph(m,F))]+=1
    return out

def compositions(n,k):
    if k==1:
        yield (n,);return
    for i in range(n+1):
        for v in compositions(n-i,k-1):yield (i,)+v

@lru_cache(None)
def graph_count(A,c):
    if not any(c):return 1
    i=next(i for i,v in enumerate(c) if v);w=list(c);w[i]-=1
    ans=A[i][i]*graph_count(A,tuple(w))
    for j,a in enumerate(w):
        if a and A[i][j]:
            w[j]-=1;ans+=a*graph_count(A,tuple(w));w[j]+=1
    return ans

@lru_cache(None)
def graph_sum(A,n):
    if n<0:return 0
    return sum(graph_count(A,c) for c in compositions(n,len(A)))

def moment(tau,R,r,n):
    return sum(mult*graph_sum(A,n+1-len(A)) for A,mult in overlay_graphs(tau,R,r,n).items())

def moments_through(tau,R,r,N):
    G=overlay_graphs(tau,R,r,N)
    return [sum(mult*graph_sum(A,n+1-len(A)) for A,mult in G.items()) for n in range(N+1)]

def distribution(tau,R,n,top=None):
    k=len(tau)
    if top is None:top=comb(n,k)
    M=[moment(tau,R,r,n) for r in range(top+1)]
    return Counter({j:sum((-1)**(r-j)*comb(r,j)*M[r] for r in range(j,top+1)) for j in range(top+1)})

def direct_hist(tau,R,n):
    return Counter(len(templates(sigma,tau,R)) for sigma in involutions(n))

# First moment graphs for Class 69 in the original endpoint-gap order.
P2=('011','100','101'); Q2=('100','000','001')
P3=('0011','0100','1000','1001'); Q3=('1000','0000','0011','0011')
P4=('00011','01100','01101','10000','10101')
Q4a=('11000','11000','00000','00011','00011')
Q4b=('10110','00001','10101','10000','01101')

def Arows(rows):return tuple(tuple(map(int,row)) for row in rows)

def class69_first(n,mask):
    if mask==177:groups=[(P2,1),(P3,2),(P4,2)]
    elif mask==114:groups=[(Q2,1),(Q3,2),(Q4a,1),(Q4b,1)]
    else:raise ValueError(mask)
    return sum(mult*graph_sum(Arows(A),n+1-len(A)) for A,mult in groups)

def check():
    ct=0
    for tau,masks in [((0,1),[0,16,114,177,511]),((1,0),[0,7,82]),((0,1,2),[0,31,0x8421]),((1,0,2),[0,128])]:
        for R in masks:
            h=[direct_hist(tau,R,n) for n in range(8)]
            for r in (0,1,2):
                a=moments_through(tau,R,r,7)
                b=[sum(c*comb(j,r) for j,c in d.items() if j>=r) for d in h]
                assert a==b,(tau,R,r,a,b)
                ct+=8
    for R in (177,114):
        for n in range(1,11):
            assert class69_first(n,R)==moment((0,1),R,1,n)==sum(fast(p)[R==114] for p in involutions(n))
            ct+=1
        for n in range(1,8):
            a=distribution((0,1),R,n,n-1);b=direct_hist((0,1),R,n)
            assert a==b,(R,n,a,b)
            ct+=1
    print(ct,'exact binomial moment / graph / full-distribution checks')
    for n in range(1,11):
        print(n,*[class69_first(n,R) for R in (177,114)],*[direct_hist((0,1),R,n)[0] for R in (177,114)])

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--check',action='store_true');p.add_argument('--pattern',default='12');p.add_argument('--mask',type=int,default=177);p.add_argument('-n',type=int,default=8);p.add_argument('--order',type=int,default=1);p.add_argument('--distribution',action='store_true');a=p.parse_args()
    if a.check:check()
    else:
        tau=tuple(int(x)-1 for x in a.pattern)
        print(distribution(tau,a.mask,a.n,a.n-1 if tau==(0,1) and a.mask in (177,114) else None) if a.distribution else moment(tau,a.mask,a.order,a.n))
