#!/usr/bin/env python3
"""Deterministic integer diagnostic for the reflected-outlier-pair construction."""
from itertools import combinations

def centers(limit):
    a,b=1,2
    out=[]
    while a<=limit:
        out.append(a)
        a,b=b,a+b+1
    return out

def coloring(r):
    """Two equal classes of [0,2r-1] with two missing centers per Fibonacci center."""
    cs=centers((r-1)//2)
    col=[None]*r
    for c in cs:
        for x in range(c):
            y=2*c-x
            if col[x] is None and col[y] is None:
                col[x],col[y]=0,1
            elif col[x] is None:
                col[x]=1-col[y]
            elif col[y] is None:
                col[y]=1-col[x]
            else:
                assert col[x]!=col[y],(r,c,x,y)
    col=[0 if x is None else x for x in col]
    col=col+[1-x for x in reversed(col)]
    I={j for j in range(2*r) if col[j]==0}
    J=set(range(2*r))-I
    if 0 not in I: I,J=J,I
    assert len(I)==len(J)==r and 0 in I
    return I,J,cs

def half_palette(A):
    assert len({x%2 for x in A})==1
    return {(x+y)//2 for x,y in combinations(A,2)}

def attach(t,r,a,I,J):
    m=t-r;b=2-a;L=2*t-1
    C={a+4*j for j in range(m)}|{b+2*j for j in I}
    D={a-2+4*j for j in range(m)}|{b+2*j for j in J}
    return [C,D,{L-x for x in C},{L-x for x in D}]

def label(n,t):
    assert n>=2 and t>=5
    A=[set(range(0,2*t,2)),set(range(1,2*t,2))]
    r=(t-1)//2
    I,J,cs=coloring(r)
    B,rem=divmod(n-2,4)
    for i in range(B):
        A+=attach(t,r,-100*(i+1)*t+1,I,J)
    if rem>=2:
        A+=attach(t,2,-100*(B+1)*t+1,{0,3},{1,2})[:2]
    if rem%2:
        A=[{2*x for x in C} for C in A]
        A.append(set(range(1,2*t,2)))
    return A,n*(t-2)+2-4*B*len(cs)-(rem>=2)

def main():
    tests=0;sum_checks=0
    for r in range(2,2001):
        I,J,cs=coloring(r)
        for c in cs+[2*r-1-c for c in cs]:
            assert all((c-d in I)!=(c+d in I) for d in range(1,min(c,2*r-1-c)+1))
    for t in range(5,101):
        for n in range(2,19):
            A,bound=label(n,t)
            assert len(A)==n and all(len(C)==t for C in A)
            assert len(set.union(*A))==n*t
            P=set.union(*(half_palette(C) for C in A))
            assert len(P)<=bound,(n,t,len(P),bound)
            tests+=1;sum_checks+=n*t*(t-1)//2
    print('PASS',tests,'labelings;',sum_checks,'restricted sums; Fibonacci missing-center checks r=2..2000')

if __name__=='__main__':main()
