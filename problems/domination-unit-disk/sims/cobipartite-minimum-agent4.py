#!/usr/bin/env python3
"""Exact cyclotomic factor tests and gap census, standard library only."""
import sys
from collections import defaultdict

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                c[i+j]+=x*y
    return tuple(c)

def divide(a,b):
    if len(a)<len(b):return None
    d=len(a)-len(b)
    a=list(a);q=[0]*(d+1)
    assert b[-1]==1
    for i in range(d,-1,-1):
        k=a[i+len(b)-1];q[i]=k
        if k:
            for j,x in enumerate(b):a[i+j]-=k*x
    return tuple(q) if not any(a) else None

def cyclotomic_table(N):
    # Every degree <=N cyclotomic index k satisfies k<=2N^2.
    phi={}
    for k in range(1,2*N*N+1):
        p=(-1,)+(0,)*(k-1)+(1,)
        for d in range(1,k):
            if k%d==0:
                p=divide(p,phi[d])
                assert p is not None
        phi[k]=p
    return [(k,p) for k,p in phi.items() if len(p)-1<=N]

def binomial(k):return (-1,)+(0,)*(k-1)+(1,)
def is_two_binomials(p):
    n=len(p)-1
    return any(p==mul(binomial(i),binomial(n-i)) for i in range(1,n//2+1))

def is_cyclotomic(p,phi):
    for k,q in phi:
        while len(p)>=len(q):
            a=divide(p,q)
            if a is None:break
            p=a
    return p==(1,)

def side_four(filename,phi):
    counts=defaultdict(lambda:[0,0,0])
    expected=mul(mul((1,)+(0,)*7+(1,),binomial(6)),binomial(5))
    seen=set()
    for line in open(filename):
        n,*p=map(int,line.split());p=tuple(p)
        assert len(p)==n+1 and p[0]==p[-1]==1 and p==p[::-1]
        assert (n,p) not in seen;seen.add((n,p))
        counts[n][0]+=1
        if not is_cyclotomic(p,phi):continue
        counts[n][1]+=1
        if not is_two_binomials(p):
            counts[n][2]+=1
            assert n==19 and p==expected
    want={8:[1,1,0],9:[1,1,0],10:[2,2,0],11:[2,2,0],
          12:[4,3,0],13:[4,3,0],14:[6,4,0],15:[7,4,0],
          16:[10,5,0],17:[11,5,0],18:[15,6,0],19:[17,7,1]}
    assert dict(counts)==want,(dict(counts),want)
    print("Side-four exact cyclotomic census:",dict(counts))

def large_gap(phi):
    # Exactly two Phi_1 factors; enumerate all other factors with repetition.
    factors=sorted((len(p)-1,k,p) for k,p in phi if k>=2 and len(p)-1<=16)
    counts=[]
    for n in range(10,19):
        found=set()
        def dfs(i,r,p):
            if r==0:
                if not any(p[1:6]):
                    assert is_two_binomials(p),(n,p)
                    found.add(p)
                return
            for j in range(i,len(factors)):
                d,k,q=factors[j]
                if d>r:break
                dfs(j,r-d,mul(p,q))
        dfs(0,n-2,(1,-2,1))
        counts.append(len(found))
    assert counts==[0,0,1,1,2,2,3,3,4],counts
    print("Degree 10..18, gap >=6:",counts)

if __name__=="__main__":
    phi=cyclotomic_table(19)
    side_four(sys.argv[1],phi)
    large_gap(phi)
