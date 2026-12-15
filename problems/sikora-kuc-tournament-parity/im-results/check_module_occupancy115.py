#!/usr/bin/env python3
"""Exact small-module count disintegration and singleton unary constraints."""
from fractions import Fraction as F
from itertools import combinations, product
from math import factorial, prod
import random
rng=random.Random(115508106)


def run():
    cases=sets=good=counts=0
    for _ in range(220):
        q=rng.randrange(2,6)
        blocks=[]
        for j in range(q):
            blocks += [j]*rng.randrange(1,4)
        N=len(blocks)
        m=rng.choice([k for k in range(1,min(9,N)+1,2)])
        quotient={(i,j):rng.randrange(2) for i,j in combinations(range(q),2)}
        def arc(i,j):
            if i<j:return quotient[i,j]
            return 1-quotient[j,i]
        adj={}
        for i,j in combinations(range(N),2):
            b=rng.randrange(2) if blocks[i]==blocks[j] else arc(blocks[i],blocks[j])
            adj[i,j]=b;adj[j,i]=1-b
        ws=[rng.randrange(1,8) for i in range(N)]
        p=[F(x,sum(ws)) for x in ws]
        mass=[sum(p[i] for i in range(N) if blocks[i]==j) for j in range(q)]
        t=[m*x for x in mass]
        c=((m-1)//2)%2
        actual=F(0); projected=F(0)
        for S in combinations(range(N),m):
            sets+=1
            par=[sum(adj[i,j] for j in S if i!=j)%2 for i in S]
            k=[sum(blocks[i]==j for i in S) for j in range(q)]
            singleton=[j for j in range(q) if k[j]==1]
            A=[j for j in range(q) if k[j]>=2]
            ext={j:sum(k[h]*arc(j,h) for h in A)%2 for j in singleton}
            pass_s=all((sum(arc(j,h) for h in singleton if h!=j)+ext[j])%2==c for j in singleton)
            if all(x==c for x in par):
                assert not any(x%4==2 for x in k)
                assert pass_s
                actual+=prod(p[i] for i in S);good+=1
            if pass_s and not any(x==2 for x in k):
                projected+=prod(p[i] for i in S)
        assert actual<=projected
        # iid count bound, keeping singleton parity but ignoring internal constraints.
        upper=F(0)
        upper_product=F(0)
        for k in product(range(m+1),repeat=q):
            if sum(k)!=m or any(x==2 for x in k):continue
            counts+=1
            singleton=[j for j in range(q) if k[j]==1]
            A=[j for j in range(q) if k[j]>=3]
            ext={j:sum(k[h]*arc(j,h) for h in A)%2 for j in singleton}
            pass_s=all((sum(arc(j,h) for h in singleton if h!=j)+ext[j])%2==c for j in singleton)
            w=prod(mass[j]**k[j]/factorial(k[j]) for j in range(q))
            if pass_s:upper+=w
            if pass_s:
                upper_product+=prod((2*t[j])**k[j]/factorial(k[j]) for j in A)*prod(2*t[j] for j in singleton)
        assert projected<=upper
        assert upper_product==(2*m)**m*upper
        cases+=1
    # Elementary Taylor envelope via rational partial sums, exact, not a proof of the analytic estimate.
    for i in range(1,101):
        t=F(i,2000)
        B=sum((2*t)**k/factorial(k) for k in range(3,14))
        assert B<=2*t**3
        assert 1+t+2*t**3 <= 1+(t-t*t/4)+(t-t*t/4)**2/2
    print('PASS module cases,distinct sets,good sets,count profiles:',cases,sets,good,counts)

if __name__=='__main__':run()
