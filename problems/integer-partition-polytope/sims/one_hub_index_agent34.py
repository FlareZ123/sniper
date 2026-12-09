"""Exact replay of one-hub cycle/chord convexity-index theorem."""
from math import gcd


def construct(k,j=None):
    assert k>=4
    r=k-1
    if j is None:
        j=r-1
    assert 2<=j<r and gcd(j,r)==1
    a=3*(1<<(r-1))-1-(1<<(j-1))
    b=(1<<r)-1
    assert gcd(a,b)==1
    w=[a]
    for i in range(1,r):
        num=b-a+(b*(1<<(j-1)) if i>=j else 0)
        q,m=divmod(num,1<<i)
        assert m==0
        w.append(a+q)
    w.append(b)
    assert min(w)>0 and len(set(w))==k
    assert sum(w)==k*a
    arcs=[set(range(1,k))]
    arcs.extend({0,i+1} for i in range(1,r))
    arcs.append({0,1,j})
    incoming=[0]*k
    for i,edges in enumerate(arcs):
        for h in edges:
            incoming[h]+=w[i]
    assert all(len(edges)*w[i]==incoming[i] for i,edges in enumerate(arcs))
    return w,arcs


def fiber(w,n):
    if len(w)==1:
        if n%w[0]==0:
            yield (n//w[0],)
        return
    for a in range(n//w[0]+1):
        for tail in fiber(w[1:],n-a*w[0]):
            yield (a,)+tail


def exact_check(k,j=None):
    w,arcs=construct(k,j)
    x=(1,)*k
    ys={x}
    for h in range(k):
        y=tuple(1+(len(arcs[i]) if h==i else -int(h in arcs[i])) for i in range(k))
        ys.add(y)
        assert min(y)>=0 and sum(a*b for a,b in zip(w,y))==sum(w)
    assert len(ys)==k+1 and all(sum(y[i] for y in ys if y!=x)==k for i in range(k))
    order=sorted(range(k),key=lambda i:-w[i])
    actual=set()
    for z in fiber([w[i] for i in order],sum(w)):
        y=[0]*k
        for i,v in zip(order,z):y[i]=v
        actual.add(tuple(y))
    assert actual==ys
    for mask in range(1,1<<k):
        if not (2<=mask.bit_count()<k):continue
        assert any(not (mask>>i)&1 and sum((mask>>j)&1 for j in edges)>=2 for i,edges in enumerate(arcs))
    return sum(w)


if __name__=='__main__':
    for k in range(4,10):
        n=exact_check(k)
        assert n==k*(5*(1<<(k-3))-1)
        print('k',k,'total',n,'fiber',k+1,'PASS')
    more=0
    for k in range(4,10):
        for j in range(2,k-1):
            if gcd(j,k-1)==1 and j!=k-2:
                exact_check(k,j);more+=1
    for k in (10,20,64,127,256,1000,4096):
        w,arcs=construct(k)
        assert sum(w)==k*(5*(1<<(k-3))-1)
    print('Other coprime chord choices',more,'PASS; large explicit samples PASS')
