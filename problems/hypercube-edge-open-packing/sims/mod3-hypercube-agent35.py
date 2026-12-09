#!/usr/bin/env python3
"""Independent arithmetic and small-instance checks for the radius-two congruence.
No external packages. The all-dimensional argument in the manuscript is analytic.
"""
from itertools import combinations
from random import Random

def neighbors(x,n):
    return [x^(1<<i) for i in range(n)]

def check(S,n):
    N=1<<(n-1)
    A=[x for x in range(1<<n) if x.bit_count()%2==0]
    B=[x for x in range(1<<n) if x.bit_count()%2==1]
    k={y:sum(x in S for x in neighbors(y,n)) for y in B}
    Z={y for y in B if k[y]%2==0}
    h={x:sum(y in Z for y in neighbors(x,n)) for x in A}
    assert all((h[x]%2==0)==(x in S) for x in A)
    X={y for y in B if k[y]>=3 and k[y]%2}
    Y={x for x in A if h[x]>=3 and h[x]%2}
    p=sum((k[y]-1)//2 for y in X)
    q=sum((h[x]-1)//2 for x in Y)
    m,z,a,b=len(S),len(Z),len(X),len(Y)
    D=N-sum(k[y]==1 for y in B)
    e=sum(k[y] for y in Z)
    L=n*z-N+m+b
    r={y:sum(h[x]>=2 for x in neighbors(y,n)) for y in Z}
    iso={y for y in Z if r[y]==0}
    t=len(iso)
    assert sum(r.values())==L
    assert all(r[y]==0 or r[y]>=2 for y in Z)
    assert all(2*r[y]+k[y]>=6 for y in Z-iso)
    for y in iso:
        shell=[y^(1<<i)^(1<<j) for i,j in combinations(range(n),2)]
        assert all(w not in Z for w in shell)
        assert sum((k[w]-1)//2 for w in shell)%3==1
    assert t<=(n-1)*a//2-p
    assert 2*L+e>=6*(z-t)
    assert 2*N+(n-3)*m+(n-3)*a+2*p<=(3*n-5)*D
    assert (n-2)*D+m+a-2*p>=N
    assert 2*(n-2)*p <= (n-1)*((n-1)*D-N)
    assert m<=D and (n-1)*D>=N
    if (n-1)*D==N:
        assert m==z==D and p==q==0 and a==b==0
        assert all(r[y]==k[y]==2 for y in Z)
    return D

def harper_table(n):
    N=1<<(n-1); seen=set(); a=0
    for w in range(n):
        for I in combinations(range(n-1),w):
            x=sum(1<<i for i in I)
            seen.add(x); seen.update(neighbors(x,n-1)); a+=1
            yield a,len(seen)
            if a==N//2:return

def main():
    A=[x for x in range(32) if x.bit_count()%2==0]
    smallest=16
    for mask in range(1<<len(A)):
        S={x for i,x in enumerate(A) if mask>>i&1}
        smallest=min(smallest,check(S,5))
    assert smallest==4
    rng=Random(351201)
    A=[x for x in range(1<<11) if x.bit_count()%2==0]
    for _ in range(200):
        S=set(rng.sample(A,rng.randrange(0,200)))
        check(S,11)
    for j in (2,4):
        n=(1<<j)+1; N=1<<(n-1)
        cols=[0,0]+list(range(1,1<<j))
        S=set()
        for x in range(1<<n):
            if x.bit_count()%2:continue
            s=0
            for i,c in enumerate(cols):
                if x>>i&1:s^=c
            if s==0:S.add(x)
        assert check(S,n)==N//(n-1)
    table=list(harper_table(11))
    assert len(table)==512
    for d in range(100):
        for a,w in table:
            if a<2:continue
            assert not (24*d>=2048+11*(w-a)-2*a and d+a>=104)
    poss=[a for a,w in table if a>=2 and 24*100>=2048+11*(w-a)-2*a and 100+a>=104]
    assert poss==[4],poss
    assert 10*103>=1024 and 10*102<1024
    p103=10*(10*103-1024)//18
    p104=10*(10*104-1024)//18
    assert (p103,p104)==(3,8)
    assert 4*(10-p103)-6>p104
    print('PASS: 65536 Q5 subsets; 200 Q11 samples; n=5,17 Hamming products; all 512 Harper entries; mixed d<=100 excluded.')
if __name__=='__main__':main()
