"""Independently compare direct recurrence and Lagrange set-partition formula."""
from fractions import Fraction as Q
from math import factorial,prod
from collections import Counter,defaultdict

def setparts(n):
    if n==0:
        yield ();return
    for p in setparts(n-1):
        yield p+((n-1,),)
        for i in range(len(p)):
            yield p[:i]+(p[i]+(n-1,),)+p[i+1:]

def formula(p):
    n=sum(p);l=len(p)
    if not n:return Q(1)
    den=prod(factorial(m)*factorial(j)**m for j,m in Counter(p).items())
    val=Q(0)
    for pi in setparts(l):
        b=[sum(p[i] for i in block) for block in pi];k=len(pi)-1
        val+=(-1)**k*prod(range(n,n+k))*(n+sum(x*x for x in b))*prod(Q(factorial(len(block)),1+x) for block,x in zip(pi,b))
    return val*Q((-1)**l*factorial(n-1),den)

def nextrow(row,n):
    r=defaultdict(int)
    for p,v in row.items():
        r[(1,)+p]+=(n-len(p)-1)*v
        for j,m in Counter(p).items():
            x=list(p);x.remove(j);x.append(j+1);r[tuple(sorted(x))]+=m*v
    return dict(r)

if __name__=='__main__':
    row={():1}
    for n in range(12):
        for p,v in row.items():assert formula(p)==v,(p,v,formula(p))
        print('degree',n,'formula agrees on',len(row),'partitions',flush=True)
        row=nextrow(row,n)
