"""Rational cutoffs and independent finite endpoint-shuffle checks for eventual best response."""
from math import comb,factorial
from fractions import Fraction as F
from itertools import combinations

def H(k):return F(8*(k-1),factorial(k)-2*(k-1))
def L(k,d):return F(factorial(k),factorial(k+d))
def f(k,d):return comb(2*d,d)*L(k,d)
def E(k):return 4*(f(k,k-2)+f(k,k-1))+H(k)
def M(d):
    j=d//2
    return comb(2*j,j)+((j+2)*comb(2*j+1,j) if d%2 else (j+1)*comb(2*j-1,j-1))
def V(k,d):return M(d)*L(k,d)/(1-F(4,k+d+1))+E(k)
def std(a):
    s={v:i for i,v in enumerate(sorted(a))}
    return tuple(s[x] for x in a)
def B_r(a,r):
    return (r,)+tuple(x+(x>=r) for x in std(a[:-1]))
def alternating(k):
    h=(k-1)//2
    return tuple(x for j in range(h) for x in (j,h+1+j))+(h,)
def endpoints(a,b,d):
    k=len(a)
    if std(a[d:])!=std(b[:-d]):return
    shared=sorted(range(d,k),key=a.__getitem__)
    ea=[[] for _ in range(k-d+1)]
    eb=[[] for _ in range(k-d+1)]
    for i in sorted(range(d),key=a.__getitem__):
        ea[sum(a[j]<a[i] for j in range(d,k))].append(i)
    for i in sorted(range(k-d,k),key=b.__getitem__):
        eb[sum(b[j]<b[i] for j in range(k-d))].append(d+i)
    def rec(g,order):
        if g==len(ea):
            p=[0]*(k+d)
            for i,j in enumerate(order):p[j]=i
            yield tuple(p);return
        x,y=ea[g],eb[g]
        for ix in combinations(range(len(x)+len(y)),len(x)):
            q=[];u=v=0;s=set(ix)
            for j in range(len(x)+len(y)):
                if j in s:q.append(x[u]);u+=1
                else:q.append(y[v]);v+=1
            if g<len(shared):q.append(shared[g])
            yield from rec(g+1,order+q)
    yield from rec(0,[])
def count(a,b,d):
    k=len(a);c=t=n=0
    for x in (a,b):
        for y in (a,b):
            for p in endpoints(x,y,d):
                n+=1
                if any(std(p[i:i+k]) in (a,b) for i in range(1,d)):continue
                t+=1;c+=1 if y==a else -1
    return c,t,n
def overlaps(a,b,d):
    k=len(a)
    if std(a[d:])!=std(b[:-d]):return 0
    x=[sum(a[j]<a[i] for j in range(d,k)) for i in range(d)]
    y=[sum(b[j]<b[i] for j in range(k-d)) for i in range(k-d,k)]
    z=1
    for g in range(k-d+1):
        m,n=x.count(g),y.count(g);z*=comb(m+n,m)
    return z
def check():
    k=24
    S=F(3,2)*f(k,2)/(1-F(4,k+3))+H(k)
    T=3*f(k,2)/(1-F(4,k+3))+H(k)
    assert (k+1)*S<1 and 2-F(4,k+1)-T-S>0
    for c,P in [(1,1),(2,1),(3,2)]:
        gap=(c-(k+1)*S)/(2+H(k))-(c-1+(k+1)*S)/(2-F(2*P-c+1,k+1)-T)
        assert gap>F(1,100)
    assert E(8)/L(8,2)<F(1,3)
    assert V(31,3)/L(31,2)<F(37,100)
    assert V(31,4)/L(31,3)<F(49,100)
    n=0
    for k in range(5,14):
        a=tuple(range(1,k))+(0,)
        for r in range(k):
            b=B_r(a,r)
            assert count(a,b,1)[:2]==(1,3 if r==0 else 1)
            for d in range(2,k-2):
                v=0 if r==0 else d*d if r==k-1 else d+1 if r<d else d
                assert count(a,b,d)[:2]==(v,v)
                n+=1
    m=0
    for k in range(7,22,2):
        a=alternating(k);h=(k-1)//2
        for r in range(k):
            b=B_r(a,r)
            assert count(a,b,1)[:2]==(1,3 if r==h else 1)
            assert count(a,b,2)[:2]==((0,0) if r==h else (1,3) if r==h-1 else (2,2))
            if r not in (h,h-1):
                v=3 if r==h+1 else 2 if r==2*h else 1
                assert count(a,b,3)[:2]==(v,v)
            for d in range(2,k-2):
                assert sum(overlaps(x,y,d) for x in (a,b) for y in (a,b))<=M(d)
                m+=1
    print("rational cutoffs PASS; monotone literal",n,"alternating overlap",m)
if __name__=="__main__":check()
