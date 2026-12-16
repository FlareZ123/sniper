"""Exact rational diagnostic for Q1Multipartite8 (not the general proof)."""
from fractions import Fraction as F

def partitions(n,lo=1):
    if n==0:
        yield ()
    for a in range(lo,n+1):
        for p in partitions(n-a,a):
            yield (a,)+p

def trial(a,b,ds):
    c=len(ds); n=a+b+c; d=b+c; e=a+c
    x,y=F(1,d),F(1,e); R=1-x-y; W=a*d+b*e+sum(ds)
    A=F(n*n-2*n+a,d*d); B=F(n*n-2*n+b,e*e)
    P=sum((F(1,z)-y for z in ds),F(0))
    Q=sum((F(1,z)-x for z in ds),F(0))
    return (1-F(1,n))*(x+y)-(A*P+B*Q)/(n*n*R),x+y-F(2,W)

if __name__=="__main__":
    total=0
    mingap=None
    for n in range(4,26):
        for p in partitions(n):
            if len(p)<3 or p[0]==p[-1]:
                continue
            a,b,*ss=p
            ds=[n-s for s in ss for _ in range(s)]
            v,w=trial(a,b,ds)
            assert v<w,(p,v,w)
            total+=1
            if mingap is None or w-v<mingap[0]:
                mingap=(w-v,p)
    assert total==9064
    print(total,"PASS; minimum gap",mingap)
