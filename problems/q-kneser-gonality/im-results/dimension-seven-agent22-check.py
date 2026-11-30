#!/usr/bin/env python3
"""Independent exact sanity check of six centers in K_q(7,3,1)."""
from itertools import product
import argparse

FIELDS = {2: (2, [1, 1]), 3: (3, [1, 0]), 4: (2, [1, 1, 0, 0]),
          5: (5, [2, 0]), 8: (2, [1, 1, 0, 0, 0, 0])}

class Field:
    def __init__(self, q):
        p, f = FIELDS[q]
        d = len(f); Q = p ** d
        assert Q == q*q
        self.p, self.q, self.Q = p, q, Q
        def coeff(x):
            c = []
            for i in range(d):
                c.append(x % p); x //= p
            return c
        cs = [coeff(x) for x in range(Q)]
        def enc(c): return sum(x*p**i for i,x in enumerate(c))
        self.add = [[enc([(x+y)%p for x,y in zip(a,b)]) for b in cs] for a in cs]
        self.neg = [enc([(-x)%p for x in a]) for a in cs]
        def mul(a,b):
            c = [0]*(2*d-1)
            for i,x in enumerate(a):
                for j,y in enumerate(b): c[i+j] = (c[i+j]+x*y)%p
            for i in range(2*d-2,d-1,-1):
                for j,y in enumerate(f): c[i-d+j] = (c[i-d+j]-c[i]*y)%p
            return enc(c[:d])
        self.mul = [[mul(a,b) for b in cs] for a in cs]
        self.inv = [0]*Q
        for x in range(1,Q):
            assert self.mul[x].count(1)==1
            self.inv[x] = self.mul[x].index(1)
        self.F = [x for x in range(Q) if self.pow(x,q)==x]
        assert len(self.F)==q
        self.a = next(x for x in range(2,Q) if len({self.pow(x,k) for k in range(Q-1)})==Q-1)
        assert self.a not in self.F
        self.coords = {self.add[u][self.mul[v][self.a]]:(u,v) for u in self.F for v in self.F}
        assert len(self.coords)==Q
    def pow(self,x,n):
        z=1
        while n:
            if n&1: z=self.mul[z][x]
            x=self.mul[x][x]; n//=2
        return z
    def vadd(self,x,y): return tuple(self.add[a][b] for a,b in zip(x,y))
    def smul(self,a,x): return tuple(self.mul[a][b] for b in x)
    def vec(self,x): return tuple(c for a in x for c in self.coords[a])
    def norm(self,x):
        a=next(a for a in x if a)
        return self.smul(self.inv[a],x)
    def extend(self,basis,v):
        for p,row in basis:
            if v[p]: v=self.vadd(v,self.smul(self.neg[v[p]],row))
        if not any(v): return basis
        p=next(i for i,x in enumerate(v) if x)
        v=self.norm(v)
        rows=[(j,self.vadd(row,self.smul(self.neg[row[p]],v)) if row[p] else row) for j,row in basis]
        return tuple(sorted(rows+[(p,v)]))

def verify(q):
    K=Field(q); A,M,N=K.add,K.mul,K.neg
    Q=K.Q; a=K.a; b=A[a][1]
    assert b not in (0,1,a)
    div=lambda x,y:M[x][K.inv[y]]
    ratios=[a,b,div(b,a),div(A[b][N[1]],A[a][N[1]]),
            div(M[b][A[a][N[1]]],M[a][A[b][N[1]]])]
    assert all(x not in K.F for x in ratios)
    c,d=next((c,d) for c,d in product(range(Q),repeat=2)
             if all(A[A[M[x][x]][M[c][x]]][d] for x in range(Q)))
    I=(1,0,0,1); C=(0,N[d],1,N[c])
    assert c or A[1][1]
    def trace(x): return A[x[0]][x[3]]
    def det(x): return A[M[x[0]][x[3]]][N[M[x[1]][x[2]]]]
    def lines(X):
        return {K.norm(K.vec(x)) for x in X if any(x) and trace(x) in K.F}
    S=[(1,0),(0,1),(1,1),(a,1),(b,1)]
    centers=[]
    for u,v in S:
        X=[(M[u][y],M[u][z],M[v][y],M[v][z]) for y,z in product(range(Q),repeat=2)]
        assert all(det(x)==0 for x in X)
        centers.append(lines(X))
    X=[K.vadd(K.smul(y,I),K.smul(z,C)) for y,z in product(range(Q),repeat=2)]
    assert all(not any(x) or det(x) for x in X)
    centers.append(lines(X))
    assert all(len(U)==q*q+q+1 for U in centers)
    assert sum(map(len,centers))==len(set.union(*centers))
    # If the span already meets the next center, retain it. Otherwise
    # add every line and reject rank above three. Merge exact row spaces.
    states={()}; counts=[]
    for i,U in enumerate(centers):
        nxt=set()
        for W in states:
            if any(K.extend(W,v)==W for v in U):
                nxt.add(W)
                continue
            if len(W)==3: continue
            for v in U: nxt.add(K.extend(W,v))
        states=nxt; counts.append(len(states))
        if i==4:
            expected=set()
            for u,v in [(1,0)]+[(r,1) for r in range(Q)]:
                X=[(M[u][y],M[v][y],M[u][z],M[v][z])
                   for y,z in product(range(Q),repeat=2)]
                W=()
                for x in lines(X): W=K.extend(W,x)
                assert len(W)==3
                expected.add(W)
            assert len(expected)==q*q+1 and states==expected
    assert not states, (q,states)
    print(f'q={q}: a={a}, b={b}, c={c}, d={d}; center lines={q*q+q+1}; state counts={counts}',flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('q',nargs='*',type=int,default=[2,3,4,5])
    args=parser.parse_args()
    for q in args.q: verify(q)
