#!/usr/bin/env python3
"""Exact small-field replay for the regulus-switch profile construction.
No external packages.  Field order Q=p^a, K has order Q^2.
The projective subline count is checked independently by all triples avoiding
0,1,infinity.  The construction is then tested point by point, with integer
weights 1 and Q^3-1 on the opposite rulings.
"""
from itertools import product, combinations
from collections import Counter

class Field:
    def __init__(self,p,m):
        self.p=p;self.m=m;self.n=p**m
        def rem(f,g):
            f=list(f)
            for i in range(len(f)-1,len(g)-2,-1):
                c=f[i]%p
                for j,v in enumerate(g): f[i-len(g)+1+j]=(f[i-len(g)+1+j]-c*v)%p
            return f[:len(g)-1]
        factors=[list(c)+[1] for d in range(1,m//2+1) for c in product(range(p),repeat=d)]
        self.mod=next(list(c)+[1] for c in product(range(p),repeat=m) if c[0] and all(any(rem(list(c)+[1],g)) for g in factors))
        self.digits=[tuple((x//p**i)%p for i in range(m)) for x in range(self.n)]
        self.add=[[self.enc([(u+v)%p for u,v in zip(a,b)]) for b in self.digits] for a in self.digits]
        self.neg=[self.enc([(-u)%p for u in a]) for a in self.digits]
        self.mul=[[self.product(a,b) for b in self.digits] for a in self.digits]
        self.inv=[0]+[self.mul[x].index(1) for x in range(1,self.n)]
    def enc(self,c): return sum(x*self.p**i for i,x in enumerate(c))
    def product(self,a,b):
        p=self.p;m=self.m; c=[0]*(2*m-1)
        for i,u in enumerate(a):
            for j,v in enumerate(b): c[i+j]=(c[i+j]+u*v)%p
        for i in range(2*m-2,m-1,-1):
            for j,v in enumerate(self.mod): c[i-m+j]=(c[i-m+j]-c[i]*v)%p
        return self.enc(c[:m])
    def sub(self,a,b): return self.add[a][self.neg[b]]
    def pow(self,x,n):
        r=1
        while n:
            if n&1:r=self.mul[r][x]
            x=self.mul[x][x];n//=2
        return r

def test(p,a):
    Q=p**a;F=Field(p,2*a);n=F.n;inf=n
    A=F.add;M=F.mul;S=F.sub
    base=[x for x in range(n) if F.pow(x,Q)==x]
    assert len(base)==Q
    def mob(a,b,c):
        return (M[a][S(c,b)],M[b][S(a,c)],S(c,b),S(a,c))
    def image(co,t):
        a,b,c,d=co
        if t==inf: u,v=a,c
        else: u,v=A[M[a][t]][b],A[M[c][t]][d]
        assert u or v
        return M[u][F.inv[v]] if v else inf
    subs={}
    for a,b,c in combinations(range(2,n),3):
        co=mob(a,b,c)
        row=frozenset(image(co,t) for t in base+[inf])
        assert len(row)==Q+1 and {a,b,c}<=row
        if not (row&{0,1,inf}): subs[row]=co
    expected=Q**3-3*Q**2+Q+2
    assert len(subs)==expected,(Q,len(subs),expected)
    if not subs:
        print(f'Q={Q}: no avoiding subline, exact count=0')
        return
    slopes,co=next(iter(subs.items()))
    def graph(s):
        if s==inf:return {(0,y) for y in range(1,n)}
        return {(x,M[s][x]) for x in range(1,n)}
    orig=[graph(s) for s in slopes]
    reps=[];covered=set()
    for u in range(1,n):
        if u not in covered:
            reps.append(u);covered.update(M[t][u] for t in base if t)
    assert len(reps)==Q+1
    a,b,c,d=co
    def transform(x,y):return A[M[d][x]][M[c][y]],A[M[b][x]][M[a][y]]
    opp=[{transform(M[x][u],M[y][u]) for x in base for y in base if x or y} for u in reps]
    assert all(len(v)==n-1 for v in orig+opp)
    assert all(not (x&y) for L in (orig,opp) for x,y in combinations(L,2))
    assert all(len(x&y)==Q-1 for x in orig for y in opp)
    assert set.union(*orig)==set.union(*opp)
    weight=Q**3;cnt=Counter()
    for s in range(n+1):
        if s not in slopes:
            for z in graph(s):cnt[z]+=weight
    for L,w in ((orig,1),(opp,weight-1)):
        for V in L:
            for z in V:cnt[z]+=w
    assert len(cnt)==n*n-1 and set(cnt.values())=={weight}
    for V in orig+opp:
        assert all(not (V&graph(s)) for s in (0,1,inf))
    print(f'Q={Q}: {len(subs)} avoiding sublines, {len(orig)+len(opp)} switched members, {len(cnt)} exact point weights PASS')

if __name__=='__main__':
    for p,a in [(2,1),(3,1),(2,2),(5,1),(7,1),(2,3),(3,2)]: test(p,a)
