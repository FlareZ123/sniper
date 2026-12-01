#!/usr/bin/env python3
"""Independent exact enumeration for the leaf-reduced Harris inequality."""
from fractions import Fraction as F
from math import factorial
from itertools import product

def axis(adj,A,x):
    n=len(adj); a,b=x.numerator,x.denominator
    dp=[0]*(1<<n);dp[0]=1
    for s,w in enumerate(dp):
        if not w:continue
        for v in range(n):
            if s>>v&1:continue
            active=adj[v]&s==adj[v]
            if active and not (A>>v&1):continue
            dp[s|1<<v]+=w*(a if active else b)
    return F(dp[-1],b**n*factorial(n))

def leaf_core(adj):
    n=len(adj); core={v for v in range(n) if adj[v].bit_count()>=2}
    for v in range(n):
        if adj[v].bit_count()==1:
            u=adj[v].bit_length()-1
            if adj[u].bit_count()==1 and v<u:core.add(v)
    mask=sum(1<<v for v in core)
    m={v:1+(adj[v]&~mask).bit_count() for v in core}
    nbr={v:[u for u in core if adj[v]>>u&1] for v in core}
    assert sum(m.values())==n
    return m,nbr

def bounds(adj,x,z):
    m,nbr=leaf_core(adj); h=x-1; w=x-h*z
    U={v:(x-h*z**s)/s for v,s in m.items()}
    V={v:(x**s-w**s)/(h*s) for v,s in m.items()}
    Z={v:U[v]+h*z**s/(s+len(nbr[v])) for v,s in m.items()}
    gamma={v:(z**s*(1+h*F(s,s+len(nbr[v])))/s)/Z[v] for v,s in m.items()}
    result=F(1);simple=F(1)
    for v,s in m.items():
        q=F(1)
        for u in nbr[v]:q*=gamma[u]
        result*=Z[v]*(V[v]-z**s*q/(s+sum(m[u] for u in nbr[v])))
        simple*=U[v]*V[v]
    return result,simple

def graphs(n):
    for a in range(1,n//2+1):
        b=n-a;A=(1<<a)-1
        for rows in product(range(1,1<<b),repeat=a):
            cols=[sum(1<<i for i in range(a) if rows[i]>>j&1) for j in range(b)]
            if not all(cols):continue
            yield [row<<a for row in rows]+cols,A

if __name__=='__main__':
    cases=[(F(2),F(3,4)),(F(9,4),F(4,5)),(F(12,5),F(6,7)),(F(3),F(3,4)),(F(5),F(5,8))]
    checks=0;graphs_checked=0
    for n in range(2,8):
        count=0
        for adj,A in graphs(n):
            for x,z in cases:
                P=axis(adj,A,x)*axis(adj,((1<<n)-1)^A,x)
                lb,uv=bounds(adj,x,z)
                assert P>=lb>=uv,(n,adj,A,x,z,P,lb,uv)
                checks+=1
            x,z=F(11,5),F(19,20)
            P=axis(adj,A,x)*axis(adj,((1<<n)-1)^A,x)
            lb,_=bounds(adj,x,z); assert P>=lb
            checks+=1;count+=1
        graphs_checked+=count
        print('n',n,'graphs',count,flush=True)
    print('Exact graph cases',graphs_checked,'threshold checks',checks)
    D=lambda h,z:h*h*(-3*z**3+6*z*z-5*z+2)+h*(6*z*z-9*z+4)-4*z+2
    f1prime4=lambda h,z:h*h*(4*z**3-6*z*z-2*z+2)+h*(-6*z*z-2*z+4)+2
    assert D(F(1),F(7,10))>0
    assert D(F(5,4),F(9,11))<0
    assert D(F(7,5),F(6,7))==0
    assert D(F(1),F(373,500))>0>f1prime4(F(1),F(373,500))
    assert F(405,439)>F(6,7)
    assert F(11,14)**2<F(3,4)
    print('Endpoint/derivative signs PASS')
