#!/usr/bin/env python3
"""Exact small-field replay of the deterministic trace-thinned medial family.
All tests are integer tests; the all-q theorem is analytic, not extrapolated.
Uses a standalone implementation of finite-field arithmetic and assignment.
"""
from collections import Counter, deque
from itertools import product, combinations
from math import isqrt
import argparse

MOD = {2: 7, 3: 11, 4: 19, 5: 37, 6: 67}

class Field:
    def __init__(self, m):
        self.q = 1 << m
        self.mod = MOD[m]
        q = self.q
        self.mul = [[self.times(a,b) for b in range(q)] for a in range(q)]
        self.inv = [0]+[self.mul[a].index(1) for a in range(1,q)]
        self.cube = [self.mul[a][self.mul[a][a]] for a in range(q)]
        self.trace = []
        for a in range(q):
            v, tr = a, 0
            for _ in range(m):
                tr ^= v
                v = self.mul[v][v]
            assert tr in (0,1)
            self.trace.append(tr)
        assert 1 in self.trace
    def times(self,a,b):
        r = 0
        while b:
            if b&1: r ^= a
            b >>= 1
            a <<= 1
            if a&self.q: a ^= self.mod
        return r
    def norm(self,d):
        u = self.inv[next(a for a in d if a)]
        return tuple(self.mul[u][a] for a in d)
    def dot(self,d,l):
        return self.mul[d[0]][l[0]]^self.mul[d[1]][l[1]]^self.mul[d[2]][l[2]]
    def fermat(self,a):
        return self.cube[a[0]]^self.cube[a[1]]^self.cube[a[2]]


def construct(F, full):
    q, mul, tr = F.q, F.mul, F.trace
    s = isqrt(q-1)+1
    E, U = (q+1)*s+2*q, q*s
    # Every additive cubic character sum, after absorbing the t^2 term.
    maxS = 0
    for c in range(1,q):
        for l in range(q):
            S = sum(1-2*tr[mul[c][F.cube[t]]^mul[l][t]] for t in range(q))
            assert S*S<=4*q
            maxS=max(maxS,abs(S))
    dirs = [(1,x,y) for x,y in product(range(q),repeat=2)]
    dirs += [(0,1,x) for x in range(q)]+[(0,0,1)]
    labels = [(t,x) for t,x in product(range(2),range(q)) if t or x]
    forms = [(x,mul[x][x],mul[mul[x][x]][mul[x][x]]^t) for t,x in labels]
    assert len({F.norm(l) for l in forms})==2*q-1
    neigh = [[j for j,l in enumerate(forms) if F.dot(d,l)==0] for d in dirs]
    assert all(len(js) in (1,3,7) for js in neigh)
    assert all(sum(F.fermat(d)==0 for d in dirs if F.dot(d,l)==0)<=3 for l in forms)
    cap = (5*q+15)//7
    own = [set() for _ in forms]
    alloc = [-1]*len(dirs)
    for i in range(len(dirs)):
        todo=deque([i]); seen={i}; parent={}; end=None
        while todo and end is None:
            d=todo.popleft()
            for j in neigh[d]:
                if j in parent: continue
                parent[j]=d
                if len(own[j])<cap:
                    end=j; break
                for old in sorted(own[j]):
                    if old not in seen: seen.add(old); todo.append(old)
        assert end is not None
        j=end
        while True:
            d=parent[j]; old=alloc[d]
            if old>=0: own[old].remove(d)
            own[j].add(d); alloc[d]=j
            if old<0: break
            j=old
    w=[(q-1)*len(v) for v in own]
    W=max(w); P=max(sum(w[j] for j in js) for js in neigh)
    w0=w[labels.index((1,0))]
    A=[a for a in product(range(q),repeat=3) if tr[F.fermat(a)]==0]
    S0=sum(1-2*tr[F.cube[t]] for t in range(q))
    assert 2*len(A)==q**3+S0**3
    N=len(A); M=2*q*q; n=N+M+1
    print(f'q={q}: |A|={N}, n={n}, max cubic sum={maxS}, W={W}, P={P}, w0={w0}')
    if not full: return
    B=list(product(range(2),range(q),range(q)))
    star=N+M; lookup={d:i for i,d in enumerate(dirs)}
    def bindex(t,x,y): return N+(t*q+x)*q+y
    def g(a,t,x):
        x2=mul[x][x]
        return mul[a[0]][x]^mul[a[1]][x2]^mul[a[2]][mul[x2][x2]^t]^F.cube[x]
    def op(i,j):
        if i>j: i,j=j,i
        if i>=N or j==star or i==j: return star
        a=A[i]
        if j>=N:
            t,b,u=B[j-N]
            x=a[0] if a[1]==b else mul[a[2]^u][F.inv[a[1]^b]]
            return bindex(t,x,mul[b][x]^u)
        d=F.norm(tuple(x^y for x,y in zip(a,A[j])))
        t,x=labels[alloc[lookup[d]]]
        y=g(a,t,x)
        assert y==g(A[j],t,x)
        return bindex(t,x,y)
    rows=[Counter(op(i,j) for j in range(n)) for i in range(n)]
    for i,a in enumerate(A):
        h=Counter(op(i,j) for j in range(N) if i!=j)
        for (t,x),weight in zip(labels,w):
            assert 2*h[bindex(t,x,g(a,t,x))]<=weight+2*E
        mix=Counter(op(i,j) for j in range(N,star))
        expected=Counter()
        for t,x in product(range(2),range(q)):
            expected[bindex(t,x,mul[a[1]][x]^a[2])]+=q-1
        for t,y in product(range(2),range(q)):
            expected[bindex(t,a[0],y)]+=1
        assert mix==expected and rows[i]==h+mix+Counter({star:2})
    for i,(t,b,u) in enumerate(B,N):
        assert rows[i][star]==M+1
        allowed={bindex(t,x,mul[b][x]^u) for x in range(q)}
        assert set(rows[i])<=allowed|{star}
        assert all(2*rows[i][z]<=q*q+2*U for z in allowed)
    assert rows[star]==Counter({star:n})
    assert all(sum(row.values())==n and min(row)>=N for row in rows)
    assert all(op(i,j)==star for i,j in product(range(N,n),repeat=2))
    maxima=Counter()
    for i,j in combinations(range(n),2):
        if j==star: kind='star'; bound=4*q*q+2
        elif j<N:
            if A[i][1:]==A[j][1:]: kind='AA-same'; bound=w0+2*E+4*q*q+32*q
            else: kind='AA-diff'; bound=P+14*E+40*q
        elif i<N: kind='AB'; bound=4*W+8*E+2*q*q+4
        else: kind='BB'; bound=5*q*q+2*U+2
        overlap=sum((rows[i]&rows[j]).values())
        assert 2*overlap<=bound<=5*q*q+14*E+55*q+4
        ri,rj=rows[i].copy(),rows[j].copy(); z=op(i,j)
        ri[z]-=1; rj[z]-=1
        assert sum((ri&rj).values())==overlap-1
        maxima[kind]=max(maxima[kind],overlap)
    print(f'  full {n*(n-1)//2} row pairs: {dict(maxima)}, r={max(maxima.values())-1}')

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--m',nargs='+',type=int,default=[2,3,4,5,6])
    p.add_argument('--full',nargs='*',type=int,default=[2,3])
    a=p.parse_args()
    for m in a.m: construct(Field(m),m in a.full)
