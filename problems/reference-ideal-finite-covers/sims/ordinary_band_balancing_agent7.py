#!/usr/bin/env python3
"""Exact polynomial replay; not a premise of the analytic proof."""
from itertools import product

def add(*ps):
    p = [0] * max(map(len, ps), default=0)
    for q in ps:
        for i, x in enumerate(q): p[i] += x
    while len(p) > 1 and p[-1] == 0: p.pop()
    return p or [0]
def scale(p, n): return [n*x for x in p]
def mul(p,q):
    a=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): a[i+j]+=x*y
    return add(a)
def mon(n, c=1): return [0]*n+[c]
def power(p,n):
    a=[1]
    for _ in range(n): a=mul(a,p)
    return a
def geom(n): return [1]*n if n else [0]
def sub(p,q): return add(p,scale(q,-1))
def prefix(p):
    q=[];s=0
    for x in p:s+=x;q.append(s)
    return q
def divide_t(p):
    assert sum(p)==0
    return add(prefix(p)[:-1])
def S(m,a,b):return add(*(mul(power(a,m-1-j),power(b,j)) for j in range(m)))
def base(N,i):return add(geom(i+1),[0]+geom(N-1-i))
def H(N,m):
    h=(N-1)//2; P=base(N,h); R=[0]
    for i in range(1,h+1):
        u=mul(mon(N-i,2),geom(i))
        R=add(R,mul(u,S(m,base(N,i-1),base(N,i))))
    if N%2==0 and m:
        V=mul(mon(N//2),geom(N//2))
        R=add(R,scale(mul(V,power(P,m-1)),m))
    return add(power(P,m),mul([1,-1],R))
def direct_H(N,m):
    out=[0]
    for phase in product(range(N),repeat=m):
        A=sorted(a for a in phase if a); c=sum(N-a for a in A); Q=mon(c)
        for a in A:
            Q=sub(Q,mon(c+a));c+=2*a-N;Q=add(Q,mon(c))
        out=add(out,Q)
    return out

def main():
    direct=0;balances=0;counter=0;rec=0
    for N in range(2,13):
        hs=[H(N,m) for m in range(11)]
        P=base(N,(N-1)//2)
        for m in range(4):
            assert hs[m]==direct_H(N,m); direct+=1
        ds=[divide_t(sub(hs[m+1],mul(P,hs[m]))) for m in range(10)]
        es=[divide_t(sub(mul(P,ds[m]),ds[m+1])) for m in range(9)]
        for p in ds+es:
            assert min(prefix(p))>=0;rec+=1
        if N==4:
            assert all(min(p)>=0 for p in ds+es)
        for m in range(9):
            for n in range(m+2,11):
                diff=divide_t(divide_t(sub(mul(hs[m+1],hs[n-1]),mul(hs[m],hs[n]))))
                sphere=mul([1,2,1],diff)
                assert min(prefix(prefix(sphere)))>=0;balances+=1
                if N==4:assert min(prefix(sphere))>=0
                if N>=4 and m==1:
                    assert len(sphere)-1==(m+n)*(N-1)+2
                    assert sphere[-1]==-2*(N-3);counter+=1
    print(f'PASS: {direct} direct phase sums; {rec} recurrence signs; {balances} integrated exchanges; {counter} exact sphere counterexamples')
if __name__=='__main__':main()
