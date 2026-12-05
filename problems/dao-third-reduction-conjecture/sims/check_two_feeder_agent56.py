#!/usr/bin/env python3
"""Finite diagnostics for the two-feeder Gorenstein model (not a proof).

Construct the entire finite-free multiplication table, including the canonical
idealization, over F_p[X_1,...,X_n].  Independently compute kernels in the
finite quotient by the proposed explicit Q_k=I*m^k.  No external packages.
"""
from collections import defaultdict
from itertools import product
import argparse


def monomials(n, d):
    if n == 1:
        yield (d,)
    else:
        for a in range(d + 1):
            for b in monomials(n - 1, d - a):
                yield (a,) + b


def plus(a, b):
    return tuple(x + y for x, y in zip(a, b))


class Echelon:
    def __init__(self, p):
        self.p = p
        self.rows = {}

    def reduce(self, v):
        p = self.p
        v = {i: c % p for i, c in v.items() if c % p}
        # Every row has its smallest index as pivot.  Earlier eliminations
        # cannot introduce an already processed pivot.
        for i in sorted(self.rows.keys() & v.keys()):
            # This first loop is just an optimization; subsequent pivots can
            # be introduced by elimination and are handled below.
            if i in v:
                self._sub(v, self.rows[i], v[i])
        while True:
            pivots = self.rows.keys() & v.keys()
            if not pivots:
                return v
            i = min(pivots)
            self._sub(v, self.rows[i], v[i])

    def _sub(self, v, row, scale):
        for i, c in row.items():
            z = (v.get(i, 0) - scale * c) % self.p
            if z:
                v[i] = z
            else:
                v.pop(i, None)

    def add(self, v):
        v = self.reduce(v)
        if v:
            i = min(v)
            scale = pow(v[i], -1, self.p)
            self.rows[i] = {j: c * scale % self.p for j, c in v.items()}


def build(n, L, d):
    e = d - 2
    M = 2 * e + n
    z = (0,) * n
    X = [tuple(int(i == j) for i in range(n)) for j in range(n)]
    y = X[1]
    V = [(e-k, k, 0) + (0,) * (n-3) for k in range(e+1)]
    V += [(e-k, 0, k) + (0,) * (n-3) for k in range(1, e+1)]
    at = {v: i for i, v in enumerate(V)}
    u = (e,e,e) + (0,) * (n-3)
    vs = [tuple(a-b for a,b in zip(u,v)) for v in V]
    cols = []
    for arm in (1, 2):
        for k in range(e):
            v = [0]*n; v[0] = e-k; v[arm] = k
            w = v.copy(); w[0] -= 1; w[arm] += 1
            i,j = at[tuple(v)],at[tuple(w)]
            cap = tuple(max(a,b) for a,b in zip(vs[i],vs[j]))
            cols.append([(i,tuple(a-b for a,b in zip(cap,vs[i])),1),
                         (j,tuple(a-b for a,b in zip(cap,vs[j])),-1)])
    for i in range(n):
        corner = (1,2,0)[i] if i<3 else 0
        v = [0]*n; v[corner] = e
        cols.append([(at[tuple(v)],X[i],1)])
    assert len(cols)==M
    labels = [('b',a) for a in range(L)] + [('c',0)]
    labels += [(t,i) for t,m in [('s',M),('u',M),('w',M),('D',M-1)] for i in range(m)]
    assert len(labels)==L+4*M
    N=len(labels); idx={t:i for i,t in enumerate(labels)}
    F=[[(idx['D',j],a,c) for j,a,c in col] for col in cols]
    table=[[[] for _ in range(2*N)] for _ in range(2*N)]
    def put(i,j,v):
        table[i][j]=v; table[j][i]=v
    for i in range(N):
        put(0,i,[(i,z,1)])
    for a in range(1,L):
        for b in range(a,L):
            if a+b<L: put(a,b,[(a+b,z,1)])
            elif a+b==L: put(a,b,[(L,y,1)])
    for i in range(M):
        s,U,w=(idx[t,i] for t in ('s','u','w'))
        put(1,s,[(U,y,1)]); put(1,U,[(w,z,1)]); put(1,w,F[i])
        put(2,s,[(w,y,1)]); put(2,U,F[i])
        if L>3: put(3,s,[(j,plus(y,a),c) for j,a,c in F[i]])
        if L==3: put(L,s,F[i])
    # Independent canonical transpose action, no dual-dual products.
    for i in range(N):
        for j in range(N):
            for h,a,c in table[i][j]:
                table[i][N+h].append((N+j,a,c))
    for i in range(N):
        for j in range(N,2*N): table[j][i]=table[i][j]
    return labels,N,table,F,X


class Quotient:
    def __init__(self, n,L,d,k,p,model):
        self.n,self.L,self.k,self.p=n,L,k,p
        self.labels,self.N,self.table,self.F,self.X=model
        self.coords=[]; self.at={}
        # Enumerate ordinary parameter monomials not removed by the pure
        # power and monomial parts of Q_k.  Linear terminal J-relations are
        # reduced separately below.
        for i in range(2*self.N):
            typ,a=self.labels[i%self.N]; dual=i>=self.N
            if not dual:
                top=(k+1 if typ=='b' and a==0 else max(k-a,0)+1 if typ=='b'
                     else k-1 if typ=='w' else k)
                mixed=max(k-L,0)+1 if typ=='c' else None
            else:
                top=(max(k-L+a,0)+1 if typ=='b' else k-1 if typ=='u' else k)
                mixed=max(k-3,0)+1 if typ=='s' else None
            for degree in range(top):
                for mon in monomials(n,degree):
                    if mixed is not None and mon[1] and degree>=mixed+1: continue
                    self.at[i,mon]=len(self.coords); self.coords.append((i,mon))
        self.rel=Echelon(p)
        if k>=3:
            for mon in monomials(n,k-2):
                for col in self.F:
                    v=defaultdict(int)
                    for i,a,c in col:
                        j=self.at.get((i,plus(a,mon)))
                        if j is not None: v[j]+=c
                    self.rel.add(v)
        self.free=[i for i in range(len(self.coords)) if i not in self.rel.rows]
        self.remainder={}

    def rem(self,i,a):
        j=self.at.get((i,a))
        if j is None: return {}
        if j not in self.rel.rows: return {j:1}
        if j not in self.remainder: self.remainder[j]=self.rel.reduce({j:1})
        return self.remainder[j]

    def map_column(self,col,mult):
        i,a=self.coords[col]; out=defaultdict(int)
        for b,h,c in mult:
            for j,g,u in self.table[i][b]:
                for t,v in self.rem(j,plus(plus(a,h),g)).items(): out[t]+=c*u*v
        return {i:c%self.p for i,c in out.items() if c%self.p}

    def rank(self,mults):
        # Stack rows of the multiplication matrices.  This computes the
        # common kernel, not just the kernel of one random linear combination.
        rank=Echelon(self.p)
        for mult in mults:
            rows=defaultdict(dict)
            for col in self.free:
                for i,c in self.map_column(col,mult).items(): rows[i][col]=c
            for row in rows.values(): rank.add(row)
        return len(rank.rows)

    def generators(self):
        z=(0,)*self.n
        return [[(0,a,1)] for a in self.X]+[[(i,z,1)] for i in range(1,2*self.N)]

    def parameter(self): return [(0,a,1) for a in self.X]

    def witness(self):
        return self.parameter()+([(1,(0,)*self.n,1)] if self.k<self.L else [])


def check(n,L,d,p):
    model=build(n,L,d)
    lens={}
    for k in range(2,d+2):
        Q=Quotient(n,L,d,k,p,model)
        size=len(Q.free); lens[k]=size
        ker=size-Q.rank([Q.witness()]); soc=size-Q.rank(Q.generators())
        assert ker==soc,(n,L,d,p,k,'fullness',ker,soc)
        if k==d:
            assert soc>size-lens[k-1],(n,L,d,p,'weak failure',soc,size-lens[k-1])
        if k==d+1:
            assert ker==size-lens[k-1],(n,L,d,p,'m-fullness',ker,size-lens[k-1])
        print(f'n={n} L={L} d={d} p={p} k={k}: length={size} kernel=socle={ker}',flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(); parser.add_argument('--case',nargs=4,type=int,action='append')
    args=parser.parse_args()
    for case in args.case or [(3,3,4,2),(3,3,5,3),(3,4,5,2),(3,5,6,3),(4,3,4,2)]: check(*case)
    print('PASS: all tested finite quotients',flush=True)
