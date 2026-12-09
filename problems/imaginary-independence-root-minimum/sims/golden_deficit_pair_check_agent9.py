#!/usr/bin/env python3
"""Exhaustive exact checks of fixed-matching pair-deficit atom equations."""
from collections import Counter
from itertools import combinations
from math import comb

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def check(A,r,q,K,Q):
    n,m=K.bit_count(),Q.bit_count();p=(K&Q).bit_count()
    atoms=Counter();pairs=Counter();Z=Counter()
    for i in range(r):
        if not K>>i&1:continue
        b=(Q>>i)&1
        e=(Q&~A[i]&~(1<<i)).bit_count()
        atoms[b,e]+=1
    for i,j in combinations([i for i in range(r) if K>>i&1],2):
        b1,b2=(Q>>i)&1,(Q>>j)&1
        rem=Q&~((1<<i)|(1<<j))
        U,V=rem&~A[i],rem&~A[j]
        a1,a2=U.bit_count(),V.bit_count();c=(U|V).bit_count()
        f1=b2*(1-(A[i]>>j&1));f2=b1*(1-(A[j]>>i&1))
        if (b1,a1,f1)>(b2,a2,f2):b1,b2,a1,a2,f1,f2=b2,b1,a2,a1,f2,f1
        pairs[b1,b2,a1,a2,f1,f2,c]+=1
    for bsum in range(3):
        assert sum(v for (b1,b2,*_),v in pairs.items() if b1+b2==bsum)==C(p,bsum)*C(n-p,2-bsum)
    for (b,e),v in atoms.items():
        for b_other in (0,1):
            rhs=v*(p-b if b_other else n-p-1+b)
            lhs=sum(vv*(int(b1==b and a1+f1==e and b2==b_other)+int(b2==b and a2+f2==e and b1==b_other)) for (b1,b2,a1,a2,f1,f2,c),vv in pairs.items())
            assert lhs==rhs
    # Direct rank-two transport of selected pairs.
    for i,j in combinations([i for i in range(r) if K>>i&1],2):
        k=(Q&~((1<<i)|(1<<j))).bit_count();h=(Q&A[i]&A[j]).bit_count();Z[k,h]+=1
    Z2=Counter()
    for (b1,b2,a1,a2,f1,f2,c),v in pairs.items():
        Z2[m-b1-b2,m-b1-b2-c]+=v
    assert Z2==Z
    # Pair atoms exactly recover the second factorial moment of the
    # transposed deficit distribution for every selected-subset rank.
    actual=Counter()
    S=Q
    while True:
        d=0
        for i in range(r):
            if K>>i&1 and not S>>i&1 and S&~A[i]:d+=1
        actual[S.bit_count()]+=C(d,2)
        if S==0:break
        S=(S-1)&Q
    for s in range(m+1):
        rhs=0
        for (b1,b2,a1,a2,f1,f2,c),v in pairs.items():
            k=m-b1-b2
            rhs+=v*(C(k,s)-C(k-a1,s)-C(k-a2,s)+C(k-c,s))
        assert actual[s]==rhs
    return Counter({z:sum(v for (b1,b2,a1,a2,f1,f2,c),v in pairs.items() if b1==b2==1 and f1+f2==z) for z in range(3)})

if __name__=='__main__':
    graphs=marked=0
    for q in range(1,4):
        r=q+1;edges=[(i,j)for i in range(r)for j in range(q)if i!=j]
        for mask in range(1<<len(edges)):
            A=[0]*r;B=[0]*q
            for k,(i,j)in enumerate(edges):
                if mask>>k&1:A[i]|=1<<j;B[j]|=1<<i
            graphs+=1
            for K in range(1<<r):
                for Q in range(1<<q):
                    # Cross transpose respects retained matching indices.
                    assert check(A,r,q,K,Q)==check(B,q,r,Q,K)
                    marked+=1
    print('EXACT PAIR DEFICIT PASS',graphs,'cross graphs',marked,'marked pairs')
