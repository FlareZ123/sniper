#!/usr/bin/env python3
"""Finite diagnostics for the actual-leading-kernel obstruction and rank-swap lemma.
The unrestricted claims use the analytic proof, not this finite census.
"""
from itertools import permutations, product, combinations
from fractions import Fraction
from math import comb, factorial
from random import Random


def core(w):
    n=len(w)
    q=sum(int(w[i]>w[i+1] and w[i]>w[j])+int(w[j-1]>w[j] and w[i]<w[j])
          for i in range(n) for j in range(i+2,n))
    d=sum(x>y for x,y in zip(w,w[1:]))
    l=sum((x>y and x>z) or (y>z and x<z) for x,y,z in zip(w,w[1:],w[2:]))
    return q,d,l


def literal(w):
    n=len(w)
    d=sum(x>y for x,y in zip(w,w[1:]))
    q=sum(w[i]>w[i+1] and w[i]>w[j] for i in range(n-1) for j in range(i+2,n))
    q+=sum(w[j-1]>w[j] and w[i]<w[j] for j in range(2,n) for i in range(j-1))
    l=sum(tuple(sorted(range(3),key=lambda j:t[j])) in ((0,2,1),(1,2,0),(2,1,0))
          for t in zip(w,w[1:],w[2:]))
    # permutations of positional indices sorted by value: 132,312,321.
    return q,d,l


def check_small():
    checked=0
    for n in range(9):
        sumf=0;z=0
        for w in permutations(range(n)):
            q,d,l=core(w)
            assert (q,d,l)==literal(w),(w,(q,d,l),literal(w))
            if n<2:
                f=0
            else:
                a=n-1-d
                assert comb(d,2)<=q<=comb(n-1,2)-comb(a,2)
                f=q-d+1+2*l
                assert 0<=f<=comb(n,2)
            sumf+=f;z+=f==0
            checked+=1
        assert 4*sumf==factorial(n)*n*(n-1)
        if n==3:assert z==2  # NOT Mahonian.
    print('PASS',checked,'permutations, exact literal core, pair bounds, range and mean')


def witness(L):
    n=2*L+2;m=L+1
    return tuple(range(2,m+1))+(1,)+tuple(range(m+1,n+1))


def check_flags():
    count=0
    for L in range(1,11):
        w=witness(L);n=len(w)
        q,d,l=core(w);assert (q,d,l)==(0,1,0)
        for k in range(1,L+1):
            for flags in product((False,True),repeat=k-1):
                for left,right in product((False,True),repeat=2):
                    if left and right and all(flags):continue
                    if not right: idx=tuple(range(k))
                    elif not left: idx=tuple(range(n-k,n))
                    else:
                        j=flags.index(False)+1
                        idx=tuple(range(j))+tuple(range(n-(k-j),n))
                    assert all(i<j for i,j in zip(idx,idx[1:]))
                    assert all(w[i]<w[j] for i,j in zip(idx,idx[1:]))
                    assert all(not f or j==i+1 for f,i,j in zip(flags,idx,idx[1:]))
                    assert not left or idx[0]==0
                    assert not right or idx[-1]==n-1
                    count+=1
    print('PASS',count,'explicit anchored increasing-pattern embeddings')


def bad_edges(w,a,b,R=None):
    out={}
    for i in range(len(w)-1):
        if w[i]<=w[i+1]:continue
        for j in range(i+2,len(w)):
            if R is not None and j-i>R:break
            if w[j]<w[i]:out[i,i+1,j]=a if w[j]<w[i+1] else b
    return out


def repair(w,K):
    w=list(w);n=len(w)
    # use consecutive ranks among the actual run values
    ranks=sorted(w)
    while True:
        pos={x:i for i,x in enumerate(w)}
        for x,y in zip(ranks,ranks[1:]):
            i,j=pos[y],pos[x]
            if j-i>K:
                w[i],w[j]=w[j],w[i]
                break
        else:return tuple(w)


def check_rank_case(w,K,D,a,b):
    R=(D+2)*K
    n=len(w)
    eb=bad_edges(w,a,b,R)
    deg=[0]*n
    for e,z in eb.items():
        for i in e:deg[i]+=z
    hi={i for i in range(n) if deg[i]>=D}
    cuts=[-1]+sorted(hi)+[n]
    total=0
    for s,t in zip(cuts,cuts[1:]):
        run=w[s+1:t];v=repair(run,K)
        old=bad_edges(run,a,b)
        new=bad_edges(v,a,b)
        assert all((run[i]<run[j])==(v[i]<v[j]) for i in range(len(run)) for j in range(i+1,min(len(run),i+K+1)))
        assert all(not (v[i]>v[j]) or run[i]>run[j] for i in range(len(run)) for j in range(i+1,len(run)))
        assert all(j-i<=R for i in range(len(run)) for j in range(i+1,len(run)) if v[i]>v[j])
        assert all(z<=old.get(e,0) for e,z in new.items())
        total+=sum(new.values())
    assert 3*(sum(eb.values())-total)>=D*len(hi)


def check_rank():
    count=0
    for n in range(7):
        for w in permutations(range(n)):
            for K,D in product((1,2),(1,2,3)):
                check_rank_case(w,K,D,2,1);count+=1
    rng=Random(5506)
    for _ in range(1500):
        n=rng.randrange(10,110);w=list(range(n));rng.shuffle(w)
        # Also test sparse inversions, where many low runs survive.
        if rng.randrange(2):
            w=list(range(n))
            for _ in range(n//4):
                i=rng.randrange(n);j=rng.randrange(max(0,i-8),min(n,i+9));w[i],w[j]=w[j],w[i]
        K=rng.randrange(1,5);D=rng.randrange(1,10)
        check_rank_case(tuple(w),K,D,rng.randrange(1,4)+2,2);count+=1
    for K,D in product(range(1,5),range(1,8)):
        R=(D+2)*K
        w=(2,1)+tuple(range(3,R+5))+(0,)
        assert sum(bad_edges(w,1,1,R).values())==0 and sum(bad_edges(w,1,1).values())==1
        check_rank_case(w,K,D,1,1);count+=1
    print('PASS',count,'rank-swap/band charge diagnostics including isolated long edges')


def check_rotation():
    count=0
    for n in range(1,8):
        for w in permutations(range(n)):
            for u in w:
                rank=lambda x:(x<u,x)
                b=lambda x:int(x<u)
                q=sum((n-i-2)*(w[i]>w[i+1]) for i in range(n-1))
                qr=sum((n-i-2)*(rank(w[i])>rank(w[i+1])) for i in range(n-1))
                assert q-qr==sum(b(x) for x in w[1:-1])-(n-2)*b(w[0]) if n>=2 else q==qr
                count+=1
    print('PASS',count,'cyclic-order telescoping identities')


if __name__=='__main__':
    check_small();check_flags();check_rank();check_rotation()
