#!/usr/bin/env python3
"""Literal tuple enumeration for the free class-two valuation theorem.
Run next to the pinned low_valuation65.py. No group classification is inferred
from these finite checks; the all-parameter proof is analytic.
"""
from functools import lru_cache
from low_valuation65 import cyclotomic, valuation


def table(n, mul):
    return [[mul(x,y) for y in range(n)] for x in range(n)]


def gaussian(a):
    m=2**(a//2)
    width=m*(2 if a%2 else 1)
    size=width*m
    def canon(x,y):
        q,y=divmod(y,m)
        if a%2: x-=q*m
        return (x%width)*m+y
    def mul(g,h):
        k,u=divmod(g,size); l,v=divmod(h,size)
        x,y=divmod(u,m); r,s=divmod(v,m)
        for _ in range(k): r,s=-s,r
        return ((k+l)%4)*size+canon(x+r,y+s)
    return table(4*size,mul)


def cyclic_index_two(a,kind):
    m=2**a
    u=-1+2**(a-1) if kind=='SD' else -1
    if kind=='M': u=1+2**(a-1)
    c=2**(a-1) if kind=='Q' else 0
    def mul(g,h):
        k,x=divmod(g,m); l,y=divmod(h,m)
        return ((k+l)%2)*m+(x+(u if k else 1)*y+c*k*l)%m
    return table(2*m,mul)


def cyclic(n):
    return table(n,lambda x,y:(x+y)%n)


def direct(A,B):
    m=len(B)
    def mul(g,h):
        x,y=divmod(g,m); r,s=divmod(h,m)
        return A[x][r]*m+B[y][s]
    return table(len(A)*m,mul)


def bits(mask):
    while mask:
        bit=mask&-mask; mask-=bit
        yield bit.bit_length()-1


class Literal:
    def __init__(self,T):
        self.T=T; self.n=len(T)
        self.inv=[row.index(0) for row in T]
        self.c=[[T[T[T[x][y]][self.inv[x]]][self.inv[y]]
                 for y in range(self.n)] for x in range(self.n)]
        self.central=[sum(1<<y for y in range(self.n) if T[x][y]==T[y][x])
                      for x in range(self.n)]
    def power(self,x,k):
        ans=0; T=self.T
        while k:
            if k&1: ans=T[ans][x]
            x=T[x][x]; k//=2
        return ans
    def normal_klein(self):
        T=self.T; inv=self.inv
        invol=[x for x in range(1,self.n) if T[x][x]==0]
        for x in invol:
            for y in invol:
                if x>=y or T[x][y]!=T[y][x]: continue
                E={0,x,y,T[x][y]}
                if all(T[T[g][h]][inv[g]] in E for g in range(self.n) for h in E):
                    return E
        return None
    def hom(self,p,e,d):
        cap=p**e; commcap=cap//2 if p==2 else cap
        eligible=[x for x in range(self.n) if self.power(x,cap)==0]
        A=sum(1<<x for x in eligible)
        cp=[self.power(x,commcap)==0 for x in range(self.n)]
        C=self.c; Z=self.central
        P=[0]*self.n
        for x in eligible:
            P[x]=sum(1<<y for y in eligible if cp[C[x][y]]
                     and (Z[C[x][y]]>>x)&1 and (Z[C[x][y]]>>y)&1)
        @lru_cache(None)
        def triple(x,y):
            cand=P[x]&P[y]&Z[C[x][y]]
            return sum(1<<z for z in bits(cand)
                       if (Z[C[x][z]]>>y)&1 and (Z[C[y][z]]>>x)&1)
        def rec(prefix,allow):
            if len(prefix)+1==d: return allow.bit_count()
            total=0
            for x in bits(allow):
                nxt=allow&P[x]
                for y in prefix: nxt&=triple(x,y)
                total+=rec(prefix+(x,),nxt)
            return total
        return rec((),A)


def gf(a,d):
    b=min(a,4)
    return 2**(b*d)+(2**d-1)*2**(a+b*(d-1))+(4**d-2**d)*2**(a+2*(d-1))


def run():
    n=0
    for a in range(2,7):
        G=Literal(gaussian(a))
        for d in range(1,5 if a<=3 else 4):
            actual=G.hom(2,2,d)
            assert actual==gf(a,d),(a,d,actual,gf(a,d))
            assert actual%2**(3*d)==0
            n+=1
    print('Gaussian literal tuples:',n)
    n=0
    for a in range(2,7):
        for kind in ('D','Q','SD'):
            if kind=='SD' and a<3: continue
            G=Literal(cyclic_index_two(a,kind))
            for e in range(2,5):
                for d in range(1,4):
                    pred=2**(min(a,e)*d)+(2**d-1)*2**(a+2*(d-1))
                    assert G.hom(2,e,d)==pred,(a,kind,e,d)
                    n+=1
    print('Cyclic-index-two literal tuples:',n)
    n=0
    groups=[direct(cyclic(4),cyclic(2)),direct(cyclic(4),cyclic(4)),
            cyclic_index_two(2,'D'),cyclic_index_two(3,'M'),
            cyclic_index_two(4,'M'),direct(cyclic_index_two(3,'D'),cyclic(2)),
            direct(cyclic_index_two(3,'Q'),cyclic(2)),
            direct(cyclic_index_two(3,'SD'),cyclic(2)),
            direct(cyclic_index_two(2,'D'),cyclic_index_two(2,'Q'))]
    for T in groups:
        G=Literal(T)
        assert G.normal_klein() is not None
        for e in range(2,5):
            for d in range(1,4):
                assert G.hom(2,e,d)%2**(3*d)==0,(G.n,e,d)
                n+=1
    print('Other normal-Klein literal divisibility cases:',n)
    n=0
    for p,a in [(3,2),(3,3),(3,4),(5,2),(5,3),(7,2)]:
        X=cyclotomic(p,a); G=Literal(table(X.n,X.mul))
        for e in range(2,4):
            for d in range(1,4 if G.n<=100 else 3):
                pred=p**(min(a,e*(p-1))*d)+(p**d-1)*p**(a+2*(d-1))
                assert G.hom(p,e,d)==pred,(p,a,e,d)
                n+=1
    print('Odd higher-exponent literal tuples:',n)
    n=0
    for d in range(2,41):
        for j in range(1,d):
            a=j+2
            assert valuation(gf(a,d),2)==3*d+j
            for e in (3,4,10):
                count=2**(min(a,e)*d)+(2**d-1)*2**(a+2*(d-1))
                assert valuation(count,2)==2*d+j
            for p in (3,5,7,11):
                for e in (2,3,7):
                    count=p**(min(a,e*(p-1))*d)+(p**d-1)*p**(a+2*(d-1))
                    assert valuation(count,p)==2*d+j
            n+=16
    print('Exact scalar interval choices:',n)
    print('PASS')


if __name__=='__main__': run()
