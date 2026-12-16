#!/usr/bin/env python3
"""Finite diagnostics for the projective-chart cyclotomic filter.
Use literal pi-adic digits and semidirect multiplication; no count formula
is used by the local root/commutation enumerator. The manuscript is the proof.
"""
from itertools import product
from math import comb, prod
from random import Random


class Cyclotomic:
    def __init__(self, p, n):
        self.p, self.n = p, n
        self.zero = (0,)*n
        self.relation = [comb(p,k+1) for k in range(1,p)]

    def reduce(self, a):
        a=list(a)
        for j in range(self.n):
            q,a[j]=divmod(a[j],self.p)
            if q:
                for k,r in enumerate(self.relation,1):
                    if j+k<self.n: a[j+k]-=q*r
        return tuple(a)

    def add(self,a,b):
        return self.reduce(x+y for x,y in zip(a,b))

    def scale(self,c,a):
        return self.reduce(c*x for x in a)

    def zeta(self,a):
        return self.reduce(a[j]+(a[j-1] if j else 0) for j in range(self.n))

    def pi(self,k):
        return tuple(int(j==k) for j in range(self.n))

    def elements(self):
        return product(range(self.p),repeat=self.n)


class LocalGroup:
    def __init__(self,p,e,n):
        self.p,self.e,self.n=p,e,n
        self.q=p**e
        self.r=Cyclotomic(p,n)
        self.w=self.r.pi(n-e*(p-1))
        self.zero=(0,self.r.zero,0)

    def act(self,t,c,m):
        for _ in range(t):
            m=self.r.add(self.r.zeta(m),self.r.scale(c,self.w))
        return m

    def mul(self,g,h):
        c,m,t=g; u,v,s=h
        return ((c+u)%self.q,self.r.add(m,self.act(t,u,v)),(t+s)%self.p)

    def power(self,g,k):
        h=self.zero
        while k:
            if k&1:h=self.mul(h,g)
            k//=2
            if k:g=self.mul(g,g)
        return h

    def fiber(self,t,l):
        for c in range(l,self.q,self.p):
            for m in self.r.elements():
                yield (c,m,t)

    def roots(self,k,t,l):
        return [g for g in self.fiber(t,l) if self.power(g,self.p**k)==self.zero]

    def literal_tables(self,heights):
        # Check the action has order p and the ideal layers have the claimed
        # torsion sizes; root counts below come from group multiplication.
        rng=Random(self.p*10000+self.e*100+self.n)
        for _ in range(20):
            c=rng.randrange(self.q); m=tuple(rng.randrange(self.p) for _ in range(self.n))
            assert self.act(self.p,c,m)==m
        es=set(heights)|{1,self.e}
        sizes={}
        fixed={}
        for k in es:
            for t,l in product(range(self.p),repeat=2):
                rr=self.roots(k,t,l)
                sizes[k,t,l]=len(rr)
                if k==self.e:
                    assert bool(rr)==(t==0 or l==0)
            pivot=self.roots(k,1,0)[0]
            # Count literal commuting roots in the kernel, at each height.
            for j in es:
                rr=self.roots(j,0,0)
                v=sum(self.mul(pivot,g)==self.mul(g,pivot) for g in rr)
                assert v==self.p**j
                fixed[j]=v
        return sizes,fixed


def count_case(p,heights,d):
    a=len(heights); e=max(heights); h=sum(heights); b=heights.count(e)
    ns=[(p-1)*h-b+1+b*2**i for i in range(d)]
    gs=[LocalGroup(p,e,n) for n in ns]
    tables=[g.literal_tables(heights) for g in gs]
    count=0
    maps=0
    # Enumerate every hom from the abelian source to the elementary quotient,
    # using the image of each cyclic source generator. Reject projected maps
    # whose image contains a vector with no p^e-th root lift.
    for rows in product(product(range(p),repeat=d+1),repeat=a):
        f=tuple(row[0] for row in rows)
        ok=True
        for co in product(range(p),repeat=a):
            x=tuple(sum(co[j]*rows[j][i] for j in range(a))%p for i in range(d+1))
            if any(not tables[i][0][e,x[i+1],(x[i+1]-x[0])%p] for i in range(d)):
                ok=False;break
        if not ok:continue
        maps+=1
        c=1
        if not any(f):
            assert all(not any(row) for row in rows)
            for sizes,_ in tables:c*=prod(sizes[k,0,0] for k in heights)
        else:
            pivot=min((j for j in range(a) if f[j]),key=lambda j:heights[j])
            k=heights[pivot]
            for i,(sizes,fixed) in enumerate(tables):
                if all(row[i+1]==0 for row in rows):
                    c*=prod(sizes[heights[j],0,-f[j]%p] for j in range(a))
                else:
                    assert all(row[i+1]==row[0] for row in rows)
                    # Change cyclic basis so that only a minimum-height
                    # nonzero f-generator has anchor 1. This preserves orders.
                    c*=sizes[k,1,0]*prod(fixed[heights[j]] for j in range(a) if j!=pivot)
        count+=c
    assert maps==1+(p**a-1)*2**d
    predicted=p**(d*(p*h-b)+b*2**d+a-b)
    assert count==predicted,(p,heights,d,count,predicted)
    print(f'p={p}, heights={heights}, d={d}, ns={ns}, count={count}, quotient maps={maps}',flush=True)
    return gs


if __name__=='__main__':
    # The d=0 case is the literal target C_p. Limit larger rings to
    # finite sizes suitable for actual enumeration, not a surrogate model.
    for p,heights,d in [(2,[1],0),(2,[1],3),(2,[2],2),(2,[1,1],2),
                         (2,[1,2],2),(2,[2,3],1),(2,[1,1,2],1),
                         (3,[1],2),(3,[2],1),(3,[1,1],1),(3,[1,2],1),
                         (5,[1],1)]:
        count_case(p,heights,d)
    print('All literal cyclotomic root and hom-count diagnostics passed.')
