"""Independent exact ideal-chain versus center-label formula."""
from fractions import Fraction as F
from math import comb
from functools import lru_cache
from random import Random

def data(k,a,b,c,ws,n):
    weights=[c]+[v for _ in range(k) for v in (a,b)]+list(ws)
    edges=[]
    for i in range(k):
        edges.extend([(2*i+1,0),(2*i+1,2*i+2)])
    start=1+2*k
    edges.extend([(0,start)]+[(j,j+1) for j in range(start,len(weights)-1)])
    M=sum(weights); out=[0]*len(weights)
    for i,j in edges:out[i]+=1
    return M,[w+M*(n-1)*(1-o) for w,o in zip(weights,out)],edges

def ideal_H(k,a,b,c,ws,n,x):
    M,E,edges=data(k,a,b,c,ws,n)
    m=len(E); N=(1<<m)-1
    ideals=[I for I in range(1,N+1) if all(not(I>>j&1) or I>>i&1 for i,j in edges)]
    @lru_cache(None)
    def H(I):
        if I==0:return F(1)
        z=x**(-sum(e for i,e in enumerate(E) if I>>i&1))
        return z/(1-z)*sum((H(J) for J in [0]+ideals if J!=I and J&I==J),F(0))
    return (1-x**(-M*n))*(1+sum((H(J) for J in ideals),F(0)))

def closed_H(k,a,b,c,ws,n,x):
    M=k*(a+b)+c+sum(ws);r=n-1;s=a+b
    B=[sum(ws[i:]) for i in range(len(ws))]
    A=x**(M*r-a); C=x**(-M*r-b)
    base=-C/((1-C)*(1-A*C))
    R=(1-A*C)/(-C*(1-A))
    assert R==x**(M*r-a)*(1-x**s)/(1-x**(M*r-a))
    out=F(0)
    for j in range(k+1):
        z=x**(-M*n+j*M*r+j*b)
        d=1-z
        for u in B:d*=1-z*x**(M*r+u)
        out+=comb(k,j)*R**j/d
    return (1-x**(-M*n))*base**k*out

if __name__=='__main__':
    rnd=Random(41)
    for i in range(100):
        k=rnd.randrange(2,5);a,b,c=[rnd.randrange(1,4) for _ in range(3)]
        ws=[rnd.randrange(1,5) for _ in range(rnd.randrange(1,5))];n=rnd.randrange(2,5);x=F(rnd.randrange(2,5))
        A=ideal_H(k,a,b,c,ws,n,x);B=closed_H(k,a,b,c,ws,n,x)
        assert A==B, (k,a,b,c,ws,n,x,A,B)
    print('100 exact rational chain comparisons PASS')
