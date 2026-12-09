"""Independent finite checks for the closed alternating residual formula.

Uses direct coefficient arrays and modular elimination, not the earlier
bit-plane full-residual algorithm. The analytic proof is all-field/all-rank;
these are finite checks of its graph closure and localized line generators.
"""
from itertools import product, combinations
import numpy as np


def residual(n, q):
    m, r = 1 << n, q**n
    odd = q % 2
    return ((r-1)*(r-q)*(n*m-n-1)
            + r*((n-1)*(m-1)+odd*(m-2*n))
            - odd*(n-1)*(n-2)//2)


class Algebra:
    def __init__(self, n, p, signatures):
        self.n, self.p, self.m = n, p, 1 << n
        self.N = n*self.m
        self.D = self.N+n
        self.S = len(signatures)
        self.ep = np.zeros((self.S, self.N), dtype=np.int16)
        for k, (a, t) in enumerate(signatures):
            for i in range(n):
                self.ep[k, i*self.m] = a[i]
                if t is not None:
                    for j in range(n):
                        self.ep[k, i*self.m+(1<<j)] = (a[i]+t[i])*t[j] % p
        self.src, self.dst, self.sign = [], [], []
        for j in range(n):
            source = np.array([i*self.m+z for i in range(n)
                               for z in range(self.m) if not z&(1<<j)])
            self.src.append(source)
            self.dst.append(source+(1<<j))
            self.sign.append(np.array([(-1)**((z&((1<<j)-1)).bit_count())
                                       for z in source%self.m], dtype=np.int16))

    def zero(self):
        return np.zeros((self.S,self.D), dtype=np.int16)

    def X(self,i):
        x = self.zero()
        x[:,i*self.m] = x[:,self.N+i] = 1
        return x

    def mul(self, x, y):
        n,p,N = self.n,self.p,self.N
        z = self.zero()
        for j in range(n):
            src,dst,sign = self.src[j],self.dst[j],self.sign[j]
            z[:,dst] += sign*(x[:,src]*y[:,N+j,None]-y[:,src]*x[:,N+j,None])
        ex=(x[:,:N]*self.ep).sum(axis=1)
        ey=(y[:,:N]*self.ep).sum(axis=1)
        z[:,N:] = (x[:,N:]*ey[:,None]-y[:,N:]*ex[:,None])%p
        return z%p


class Span:
    def __init__(self,A):
        self.A=A; self.p=A.p; self.basis={}; self.rows=[]
    def insert(self,x):
        # Prioritize the dual block, so dependent dual vectors reduce to pure U.
        v=np.concatenate((x[:,self.A.N:].ravel(),x[:,:self.A.N].ravel())).copy()
        while True:
            nz=np.flatnonzero(v)
            if not len(nz): return False
            k=int(nz[0]); c=int(v[k])
            if k not in self.basis:
                v=v*pow(c,-1,self.p)%self.p
                self.basis[k]=v
                a=self.A.zero(); s=self.A.S*self.A.n
                a[:,self.A.N:]=v[:s].reshape(self.A.S,self.A.n)
                a[:,:self.A.N]=v[s:].reshape(self.A.S,self.A.N)
                self.rows.append(a)
                return True
            v=(v-c*self.basis[k])%self.p


def graph_closure(n,p):
    a=list(product(range(p),repeat=n))
    A=Algebra(n,p,[(x,None) for x in a])
    G=Span(A)
    xs=[A.X(i) for i in range(n)]
    for i,j in combinations(range(n),2):G.insert(A.mul(xs[i],xs[j]))
    k=0; pairs=0
    while k<len(G.rows):
        x=G.rows[k]
        for y in xs:
            G.insert(A.mul(x,y)); pairs+=1
        for y in G.rows[:k]:
            if np.any(x[:,A.N:]) or np.any(y[:,A.N:]):
                G.insert(A.mul(x,y)); pairs+=1
        k+=1
    expected=p**n*((n-1)*((1<<n)-1)+(p%2)*((1<<n)-2*n))-(p%2)*(n-1)*(n-2)//2
    assert len(G.rows)==expected,(n,p,len(G.rows),expected)
    return len(G.rows),pairs


def line_ideal(n,p):
    # Normalized a=(1,0,...), t=(0,1,0,...).  Construct localized lifts P(z)
    # by the T_1^2 projection, and Q by T_2^3, inside a single formal factor.
    a=(1,)+(0,)*(n-1); t=(0,1)+(0,)*(n-2)
    A=Algebra(n,p,[(a,t)]); xs=[A.X(i) for i in range(n)]
    # Q from generator product with dual v_2, then three right multiplications.
    Q=-A.mul(xs[0],xs[1])%p
    for _ in range(3): Q=A.mul(Q,xs[1])
    assert Q[0,A.N+1]==1 and np.count_nonzero(Q)==2
    # The commutator on a product with lambda !=0 provides every ker(t) dual.
    seed=-A.mul(xs[0],xs[1])%p
    G=Span(A)
    for j in range(n):
        if j==1:continue
        x=(A.mul(A.mul(seed,xs[1]),xs[j])-
           A.mul(A.mul(seed,xs[j]),xs[1]))%p
        for _ in range(2):x=A.mul(x,xs[0])
        G.insert(x)
    # Close under generators and Q, and also the internal brackets of the ideal.
    k=0; pairs=0
    while k<len(G.rows):
        x=G.rows[k]
        for y in xs+[Q]:G.insert(A.mul(x,y)); pairs+=1
        for y in G.rows[:k]:
            if np.any(x[:,A.N:]) or np.any(y[:,A.N:]):G.insert(A.mul(x,y));pairs+=1
        k+=1
    assert len(G.rows)==A.N-n-1,(n,p,len(G.rows),A.N-n-1)
    for x in G.rows:
        assert x[0,A.N+1]==0
        assert all(x[0,i*A.m+z]==0 for i in range(n) for z in (0,2))
    return len(G.rows),pairs


if __name__=='__main__':
    for n,p in [(2,2),(2,3),(2,5),(3,2),(3,3),(4,2)]:
        print('graph',n,p,*graph_closure(n,p),flush=True)
    for n in range(2,7):
        for p in (2,3,5):print('line',n,p,*line_ideal(n,p),flush=True)
    assert [residual(2,2),residual(2,3),residual(3,2)]==[42,267,952]
    print('PASS')
