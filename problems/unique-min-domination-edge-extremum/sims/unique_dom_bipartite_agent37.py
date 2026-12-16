#!/usr/bin/env python3
"""Exact unique domination diagnostics for the Koch--Narayan counterexample."""
from itertools import combinations
from math import comb

def construction(a, b, u, v):
    # Left x guards, right y guards; left-private block Y, right-private X.
    x=list(range(a)); y=list(range(a,a+b)); n=a+b
    xl=list(range(n,n+a)); n+=a # right-side private leaves at x
    xp=list(range(n,n+a)); n+=a # right-side other private vertices
    yp=list(range(n,n+2*b)); n+=2*b # left-side private pairs at y
    U=list(range(n,n+u)); n+=u # right-side common neighbors of x guards
    V=list(range(n,n+v)); n+=v # left-side private neighbors of y[0]
    L=x+yp+V; R=y+xl+xp+U
    E=set()
    def add(i,j): E.add(tuple(sorted((i,j))))
    for i in range(a):
        add(x[i],xl[i]); add(x[i],xp[i])
    for j in range(b):
        add(y[j],yp[2*j]); add(y[j],yp[2*j+1])
    for i in xp+U:
        for j in yp+V: add(i,j)
    for i in U:
        for j in x: add(i,j)
    for i in V: add(i,y[0])
    assert len(E)==2*(a+b)+2*a*b+u*(a+2*b)+v*(a+1)+u*v
    assert set(L).isdisjoint(R) and set(L+R)==set(range(n))
    assert all((i in L)!=(j in L) for i,j in E)
    return n,E,tuple(x+y)

def unique_exact(n,E,D):
    N=[1<<i for i in range(n)]
    for i,j in E: N[i]|=1<<j;N[j]|=1<<i
    assert all(N[i]!=(1<<i) for i in range(n))
    target=(1<<n)-1
    count=0
    for k in range(len(D)+1):
        for S in combinations(range(n),k):
            mask=0
            for i in S: mask|=N[i]
            count+=1
            if mask==target:
                assert S==D,(n,E,D,S)
    return count

def conjectured(k,t,literal=False):
    a=k//2;b=k-a;c=2*b-a+1
    phi=max(0,t-2*b-a+1) if literal else max(0,t-c)
    return 2*k+2*a*b+min(t,c)*(2*b+1)+sum(2*b+1+(i+1)//2 for i in range(1,phi+1))

def main():
    n,E,D=construction(2,2,1,0)
    assert n==13 and len(E)==22 and conjectured(4,1)==conjectured(4,1,True)==21
    print('Witness: n=',n,'k=',len(D),'m=',len(E),'D=',D,'edges=',sorted(E),sep='')
    count=0; instances=0
    for k in range(2,7):
        for a in range(1,k):
            b=k-a
            for u in range(4):
                for v in range(4):
                    if 3*k+u+v>21: continue
                    n,E,D=construction(a,b,u,v)
                    count+=unique_exact(n,E,D);instances+=1
    families=0
    for k in range(4,101):
        a=k//2;b=k-a;c=2*b-a+1
        for t in range(1,201):
            u=min(t,c)+max(0,t-c)//2;v=t-u
            e=2*k+2*a*b+u*(a+2*b)+v*(a+1)+u*v
            assert e==conjectured(k,t)+(a-1)*u
            assert e>conjectured(k,t)>=conjectured(k,t,True)
            families+=1
    print('PASS',instances,'exact graph instances;',count,'subsets;',families,'infinite-family parameter checks')
if __name__=='__main__': main()
