#!/usr/bin/env python3
"""Finite sanity-check of analytic phase potential (not needed for proof)."""
from itertools import accumulate

def compositions(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for b in compositions(n-a,k-1):yield (a,)+b

def admissible(m):
    d=len(m)-1
    return sum(m)==d and m[0]<d and m[2]<d and m[1]+m[d]<d

def potential(m):
    d=len(m)-1
    C=list(accumulate(reversed(m[1:])))
    return m[0]-1+max([0]+[v-j for j,v in enumerate(C,1)])

def strategy(m):
    d=len(m)-1
    e=sum(m[3:]);C=list(accumulate(reversed(m[1:])))
    if m[2]==d-1:t=e
    else:
        t=max([0]+[C[j-1]-j+1 for j in range(1,d)])
        if m[0]==d-1 and m[d-1]==1:t=1
    assert m[d]<=t<=e
    rs=[0]*(d+1);left=t
    for r in range(d,2,-1):
        rs[r]=min(left,m[r]);left-=rs[r]
    assert left==0
    b=(0,m[0],m[1]+t,m[2])+tuple(m[r]-rs[r] for r in range(3,d))
    assert len(b)==d+1 and sum(b)==d
    def child(x):return (x,b[1],b[2]-x)+b[3:]
    return t,child(0),child(t)

def verify(d):
    count=0
    for m in compositions(d,d+1):
        if not admissible(m):continue
        t,b,c=strategy(m);P=potential(m);p0=potential(b);pt=potential(c)
        assert admissible(b) and admissible(c),(d,m,b,c)
        assert m[0]-1<=P
        assert p0<=0,(d,m,p0)
        assert m[0]-1+pt<=P,(d,m,pt,P)
        count+=1
    for i in range(d):
        m=(0,)+tuple(sum(abs(i-j)+1==r for j in range(d)) for r in range(1,d+1))
        assert admissible(m) and potential(m)==-1,(d,i,m)
    print(f'd={d}: {count} admissible vectors; all inequalities and {d} path vectors pass',flush=True)
if __name__=='__main__':
    import sys
    for d in map(int,sys.argv[1:] or range(4,11)):verify(d)
