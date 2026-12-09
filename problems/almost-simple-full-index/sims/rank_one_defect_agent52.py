#!/usr/bin/env python3
"""Independent exact permutation-group regression of the rank-one theorem.
Enumerate each subgroup and its conjugacy orbits, not just torus witnesses.
No external dependencies. Coefficient lists are low-to-high.
"""
from collections import deque
from math import gcd


def mulperm(a, b):
    return tuple(a[i] for i in b)


def invperm(a):
    out = [0] * len(a)
    for i, j in enumerate(a):
        out[j] = i
    return tuple(out)


class Field:
    def __init__(self, p, modulus):
        self.p, self.modulus = p, modulus
        self.f = len(modulus) - 1
        self.q = p ** self.f
        self.digits = [tuple((a // p**i) % p for i in range(self.f))
                       for a in range(self.q)]
        self.add = [[self.encode([(x+y) % p for x, y in zip(a,b)])
                     for b in self.digits] for a in self.digits]
        self.mul = [[self.product(a,b) for b in self.digits] for a in self.digits]
        self.neg = [self.encode([-x % p for x in a]) for a in self.digits]
        self.inv = [None] + [self.mul[a].index(1) for a in range(1,self.q)]
        assert all(self.mul[a][self.inv[a]] == 1 for a in range(1,self.q))

    def encode(self, a):
        return sum(x * self.p**i for i,x in enumerate(a))

    def product(self, a, b):
        p, f = self.p, self.f
        c = [0] * (2*f-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):
                c[i+j] = (c[i+j]+x*y) % p
        for i in range(2*f-2, f-1, -1):
            for j in range(f):
                c[i-f+j] = (c[i-f+j]-c[i]*self.modulus[j]) % p
        return self.encode(c[:f])

    def power(self, a, n):
        b = 1
        while n:
            if n&1:
                b = self.mul[a][b]
            a = self.mul[a][a]
            n >>= 1
        return b

    def primitive(self):
        for a in range(1,self.q):
            if len({self.power(a,n) for n in range(self.q-1)}) == self.q-1:
                return a
        raise AssertionError('no primitive element')

    def projectivity(self,a,b,c,d):
        q = self.q
        M,A,I = self.mul,self.add,self.inv
        out = []
        for x in range(q):
            u,v = A[M[a][x]][b], A[M[c][x]][d]
            out.append(q if v==0 else M[u][I[v]])
        out.append(q if c==0 else M[a][I[c]])
        assert len(set(out))==q+1
        return tuple(out)

    def field(self,k):
        return tuple(self.power(a,self.p**k) for a in range(self.q))+(self.q,)


def group(gens):
    ident=tuple(range(len(gens[0])))
    seen={ident}
    todo=deque([ident])
    while todo:
        x=todo.popleft()
        for g in gens:
            y=mulperm(g,x)
            if y not in seen:
                seen.add(y); todo.append(y)
    return seen


def defect(elements, gens):
    order=len(elements)
    unseen=set(elements)
    pairs=[(g,invperm(g)) for g in gens]
    result=0; sizes=[]
    while unseen:
        x=unseen.pop(); todo=deque([x]); size=1
        while todo:
            h=todo.popleft()
            for g,gi in pairs:
                y=mulperm(mulperm(g,h),gi)
                if y in unseen:
                    unseen.remove(y); todo.append(y); size+=1
        assert order%size==0
        sizes.append(size)
        result=gcd(result,order//size)
    assert sum(sizes)==order
    return result,len(sizes)


def run(p, poly):
    F=Field(p,poly); q,f=F.q,F.f
    # Upper and lower elementary matrices over an additive field basis generate SL2.
    S=[]
    for i in range(f):
        t=p**i
        S.extend([F.projectivity(1,t,0,1),F.projectivity(1,0,t,1)])
    delta=F.projectivity(F.primitive(),0,0,1)
    checks=0
    for m in range(1,f+1):
        if f%m: continue
        for full in ([True] if p==2 else [False,True]):
            for twist in ([0,1] if not full and m%2==0 else [0]):
                gens=S+([delta] if full and p!=2 else [])
                if m>1:
                    phi=F.field(f//m)
                    gens.append(mulperm(delta,phi) if twist else phi)
                G=group(gens)
                expected_order=q*(q*q-1)*m//(1 if full else 2)
                assert len(G)==expected_order,(q,m,full,twist,len(G),expected_order)
                d,nclasses=defect(G,gens)
                expected=2 if p!=2 and full and m%2==0 else 1
                assert d==expected,(q,m,full,twist,d,expected)
                print(f'q={q:2d} m={m} full={int(full)} twist={twist} order={len(G):6d} classes={nclasses:3d} D={d}',flush=True)
                checks+=1
    return checks


if __name__=='__main__':
    cases=[(2,[1,1,1]),(5,[0,1]),(7,[0,1]),(2,[1,1,0,1]),
           (3,[1,0,1]),(11,[0,1]),(13,[0,1]),(2,[1,1,0,0,1]),
           (5,[2,0,1]),(3,[1,2,0,1])]
    print('PASS',sum(run(p,poly) for p,poly in cases),'complete overgroups')
