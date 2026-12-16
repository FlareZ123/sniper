"""Finite diagnostics for the recursive and randomized chain covers.
No numerical optimization or floating result is used in the analytic proof.
Every rectangle is an integer interval product; for small n exact coverage
and local row caps are checked. Random offset expectations use Fraction.
"""
from functools import lru_cache
from fractions import Fraction
from math import factorial, ceil


def avg_constant(k):
    return k/(k+1)*factorial(k)**(1/k)


def max_constant(k):
    return (k*avg_constant(k-1)**(k-1))**(1/k) if k>1 else 1.0


def length(n,k):
    return max(1,min(n,int(((k-1)*n/avg_constant(k-1))**((k-1)/k))))


def rects(n,k,start=0):
    if n==0:return
    if k==1:
        for i in range(start,start+n): yield (i,i+1,i,start+n)
        return
    left=start;end=start+n
    while left<end:
        l=length(end-left,k)
        yield from rects(l,k-1,left)
        if left+l<end:yield(left,left+l,left+l,end)
        left+=l


def validate(n,k,rs):
    row=[0]*n;col=[0]*n;cov=[[0]*n for _ in range(n)]
    for a,b,c,d in rs:
        assert 0<=a<b<=c+1 and c<d<=n and b-1<=c
        for i in range(a,b):
            row[i]+=1
            for j in range(c,d):cov[i][j]+=1
        for j in range(c,d):col[j]+=1
    assert max(row,default=0)<=k
    assert all(cov[i][j]==(i<=j) for i in range(n) for j in range(n))
    return col


@lru_cache(None)
def cost(n,k):
    if k==1:return n*(n+1)//2
    c=0
    while n:
        l=length(n,k)
        c+=cost(l,k-1)+n-l
        n-=l
    return c


def shifted(n,k,l,offset):
    # Full size-l row-(k-1) blocks, cut at [0,n).
    start=-offset
    while start<n:
        a=max(0,start);b=min(n,start+l)
        if a<b:
            for i,j,p,q in rects(l,k-1,start):
                i=max(i,a);j=min(j,b);p=max(p,a);q=min(q,b)
                if i<j and p<q:yield i,j,p,q
            if b<n:yield a,b,b,n
        start+=l


def test():
    cases=cells=0
    for k in range(1,6):
        for n in range(1,55):
            col=validate(n,k,list(rects(n,k)))
            assert sum(col)==cost(n,k)
            cases+=1;cells+=n*(n+1)//2
    shift_cases=0
    for k in range(2,5):
        for n in (1,2,5,11,23,37):
            for l in (1,2,5,9,16):
                sumcol=[0]*n
                for off in range(l):
                    col=validate(n,k,list(shifted(n,k,l,off)))
                    for j,v in enumerate(col):sumcol[j]+=v
                    shift_cases+=1;cells+=n*(n+1)//2
                # The number of previous clipped blocks is exactly the
                # number of internal boundaries before j: expectation j/l.
                for j,v in enumerate(sumcol):
                    assert Fraction(v,l)<=Fraction(cost(l,k-1)+j,l)
    print('exact disjoint cases',cases,'shift realizations',shift_cases,'positive cells',cells)
    for k in range(1,6):
        print('k',k,'predicted avg',avg_constant(k),'max upper',max_constant(k))
        for n in (1000,10000,100000,1000000):
            print(' ',n,'normalized exact block cost',cost(n,k)/n**(1+1/k))

if __name__=='__main__':test()
