#!/usr/bin/env python3
"""Exact diagnostics for the cyclic defect lemma and coordinate densification.
No computation is a premise of the analytic theorem. Prime base fields only.
"""
from itertools import combinations, product
from random import Random
from math import gcd


def defect_census(n):
    V = range(n)
    triples = list(combinations(V, 3))
    def rep(t):
        return min(tuple(sorted((x+i) % n for x in t)) for i in V)
    orbits = sorted(set(map(rep, triples)))
    idx = {o:i for i,o in enumerate(orbits)}
    bits = {t:1 << idx[rep(t)] for t in triples}
    tets = [tuple(bits[t] for t in combinations(u, 3))
            for u in combinations(V, 4)]
    good = 0
    blocks = set()
    for mask in range(1, 1 << len(orbits)):
        if any(sum(bool(mask & b) for b in tet) == 1 for tet in tets):
            continue
        good += 1
        largest = []
        for i in V:
            unseen = set(V) - {i}
            comps = []
            while unseen:
                c = {unseen.pop()}
                todo = list(c)
                while todo:
                    j = todo.pop()
                    nxt = {k for k in unseen
                           if mask & bits[tuple(sorted((i,j,k)))]}
                    unseen -= nxt
                    c |= nxt
                    todo.extend(nxt)
                comps.append(c)
            comps.sort(key=len, reverse=True)
            assert len(comps[0]) >= (n+2)//2
            assert len(comps) == 1 or len(comps[0]) > len(comps[1])
            largest.append(comps[0])
        H = set(V) - largest[0]
        assert 0 in H and all((a-b)%n in H for a in H for b in H)
        for i in V:
            assert set(V)-largest[i] == {(i+h)%n for h in H}
        blocks.add(n//len(H))
    return len(orbits), good, sorted(blocks)


class Field:
    def __init__(self, p, n):
        self.p, self.n, self.Q = p, n, p**n
        def remainder(a, b):
            a = list(a)
            for i in range(len(a)-1, len(b)-2, -1):
                c = a[i] % p
                for j,v in enumerate(b):
                    a[i-len(b)+1+j] = (a[i-len(b)+1+j]-c*v)%p
            return any(a[:len(b)-1])
        divisors = [(*a,1) for d in range(1,n//2+1)
                    for a in product(range(p),repeat=d)]
        self.mod = next(a for a in product(range(p),repeat=n)
                        if a[0] and all(remainder((*a,1),b) for b in divisors))
    def digits(self, a):
        out = []
        for _ in range(self.n):
            out.append(a%self.p)
            a //= self.p
        return out
    def enc(self, a):
        v = 0
        for x in reversed(a):
            v = v*self.p+x%self.p
        return v
    def add(self,a,b):
        return self.enc([x+y for x,y in zip(self.digits(a),self.digits(b))])
    def neg(self,a):
        return self.enc([-x for x in self.digits(a)])
    def mul(self,a,b):
        n,p = self.n,self.p
        c = [0]*(2*n-1)
        for i,x in enumerate(self.digits(a)):
            for j,y in enumerate(self.digits(b)):
                c[i+j] = (c[i+j]+x*y)%p
        for i in range(2*n-2,n-1,-1):
            for j,v in enumerate(self.mod):
                c[i-n+j] = (c[i-n+j]-c[i]*v)%p
        return self.enc(c[:n])
    def power(self,a,e):
        b=1
        while e:
            if e&1: b=self.mul(b,a)
            a=self.mul(a,a); e>>=1
        return b
    def frob(self,a):
        out=[a]
        for _ in range(1,self.n): out.append(self.power(out[-1],self.p))
        return out
    def dickson(self,f):
        ff=[self.frob(a) for a in f]
        return [[ff[(j-i)%self.n][i] for j in range(self.n)] for i in range(self.n)]
    def transformed(self,D,c):
        n=self.n; C=self.frob(c)
        M=[[self.add(int(i==j),self.mul(D[i][j],C[j])) for j in range(n)] + list(D[i]) for i in range(n)]
        for i in range(n):
            r=next((r for r in range(i,n) if M[r][i]),None)
            if r is None: return None
            M[i],M[r]=M[r],M[i]
            z=self.power(M[i][i],self.Q-2)
            M[i]=[self.mul(z,a) for a in M[i]]
            for r in range(n):
                if r==i or not M[r][i]: continue
                z=self.neg(M[r][i]); M[r]=[self.add(a,self.mul(z,b)) for a,b in zip(M[r],M[i])]
        return M[0][n:]


def check_field(p,n,exhaustive=False,samples=60):
    K=Field(p,n); rng=Random(20261205+p*100+n)
    if exhaustive:
        fs=((0,*a) for a in product(range(K.Q),repeat=n-1))
    else:
        fs=[]
        for _ in range(samples):
            active=rng.sample(range(1,n),rng.randint(1,n-1))
            f=[0]*n
            for s in active: f[s]=rng.randrange(1,K.Q)
            fs.append(f)
    count=0; max_c=0
    for f in fs:
        g=n
        for s in range(1,n):
            if f[s]: g=gcd(g,s)
        if g!=1: continue
        D=K.dickson(f)
        for c in range(K.Q):
            h=K.transformed(D,c)
            if h is not None and all(h[1:]):
                max_c=max(max_c,c); count+=1; break
        else: raise AssertionError((p,n,f))
    print('densification',p,n,'mod',K.mod,'maps',count,'max_first_c',max_c,'PASS')


if __name__=='__main__':
    for n in range(3,12): print('defect',n,*defect_census(n),'PASS')
    check_field(2,2,True)
    check_field(3,3,True)
    check_field(5,4,samples=60)
    check_field(5,5,samples=60)
    check_field(7,7,samples=20)
    K=Field(2,3); D=K.dickson([0,1,0])
    assert all((h:=K.transformed(D,c)) is None or not all(h[1:]) for c in range(K.Q))
    print('binary degree-three primitive monomial: no dense shear PASS (outside theorem q>=n)')
