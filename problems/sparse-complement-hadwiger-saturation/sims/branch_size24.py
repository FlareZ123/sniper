#!/usr/bin/env python3
"""Independent exact clique-minor branch-size checks.
Requires networkx for its graph atlas (all unlabeled graphs through 7 vertices).
The actual minor search uses connected subsets and a bitset compatibility clique
search, not the forest-charging proof.
"""
from itertools import combinations
from collections import Counter
from random import Random
import networkx as nx


def bits(x):
    while x:
        y = x & -x
        yield y.bit_length()-1
        x ^= y


def mask(xs):
    return sum(1 << x for x in xs)


def cap(a,b):
    if a>b: a,b=b,a
    if a==1: return 1 if b==1 else max(2,b-2)
    return a+b-(2 if b<=3 else 3)


class Graph:
    def __init__(self,n,edges):
        self.n=n; self.all=(1<<n)-1
        self.A=[0]*n
        for i,j in edges:
            assert i!=j
            self.A[i]|=1<<j; self.A[j]|=1<<i
        self.H=[self.all ^ (1<<i) ^ self.A[i] for i in range(n)]

    def forbidden(self,a,b):
        """True iff complement contains K_{a,b} as a subgraph."""
        if a>b:a,b=b,a
        if a+b>self.n:return False
        for X in combinations(range(self.n),a):
            c=self.all
            for i in X:c &= self.H[i]
            if c.bit_count()>=b:return True
        return False

    def connected(self,S):
        seen=S&-S;new=seen
        while new:
            nb=0
            for i in bits(new):nb |= self.A[i]
            new=nb&S&~seen;seen|=new
        return seen==S

    def prepare(self):
        # Every complete minor model is a clique in this auxiliary graph.
        B=[];N=[]
        for k in range(1,self.n+1):
            for I in combinations(range(self.n),k):
                S=mask(I)
                if self.connected(S):
                    nb=0
                    for i in I:nb |= self.A[i]
                    B.append(S);N.append(nb)
        self.B=B;self.N=N;self.compat=[0]*len(B)
        for i,S in enumerate(B):
            self.compat[i]=mask(j for j in range(len(B)) if S&B[j]==0 and S&N[j])

    def max_minor(self,k=None,stop=None):
        if not hasattr(self,'compat'):self.prepare()
        B=self.B;C=self.compat
        R=mask(i for i,S in enumerate(B) if k is None or S.bit_count()<=k)
        best=[]
        def search(R,S,unused):
            nonlocal best
            if len(S)>len(best):best=S[:]
            if stop is not None and len(best)>=stop:return True
            # Greedy coloring of the compatibility graph bounds clique size.
            colors=[];order=[];left=R;c=0
            while left:
                c+=1;avail=left
                while avail:
                    l=avail&-avail;i=l.bit_length()-1
                    left^=l;avail^=l;avail &= ~C[i]
                    order.append(i);colors.append(c)
            for i,ub in reversed(list(zip(order,colors))):
                if len(S)+min(ub,unused.bit_count())<=len(best):return False
                if search(R&C[i],S+[i],unused^B[i]):return True
                R ^= 1<<i
            return False
        search(R,[],self.all)
        return len(best),[B[i] for i in best]

    def verify(self,model,k=None):
        used=0;prev=[]
        for S in model:
            assert S and not used&S and self.connected(S)
            if k is not None:assert S.bit_count()<=k
            nb=0
            for i in bits(S):nb|=self.A[i]
            assert all(nb&T for T in prev)
            prev.append(S);used|=S


def path_core(k):
    assert k>=2
    return Graph(k+4,list(combinations(range(4),2)) + [(0,4),(1,4),(2,k+3),(3,k+3)]+[(j,j+1) for j in range(4,k+3)])


def extreme(a,b):
    k=cap(a,b)
    if k==1:return Graph(1,[]),1
    if k==2:return Graph(4,[(0,1),(1,2),(2,3),(3,0)]),3
    return path_core(k),5


def main():
    Gs=nx.graph_atlas_g();hist=Counter();checks=0
    for ng in Gs:
        n=ng.number_of_nodes();g=Graph(n,ng.edges())
        h,M=g.max_minor();g.verify(M)
        k=0 if h==0 else next(k for k in range(1,n+1) if g.max_minor(k,stop=h)[0]==h)
        hist[(n,k)]+=1
        for a in range(1,n+1):
            for b in range(a,n+1):
                if not g.forbidden(a,b):
                    assert k<=cap(a,b),(n,list(ng.edges()),a,b,k,h)
                    checks+=1
    print('atlas graphs',len(Gs),'forbidden biclique implications',checks,'minimum-cap histogram',sorted(hist.items()),flush=True)
    rng=Random(17024);random_checks=0
    for n in (8,9,10):
        for p in (0.25,0.5,0.75,0.9):
            for _ in range(12):
                g=Graph(n,[(i,j) for i,j in combinations(range(n),2) if rng.random()<p])
                h,M=g.max_minor();g.verify(M)
                k=next(k for k in range(1,n+1) if g.max_minor(k,stop=h)[0]==h)
                for a in range(1,5):
                    for b in range(a,7):
                        if not g.forbidden(a,b):
                            assert k<=cap(a,b),(n,a,b,k,h)
                            random_checks+=1
    print('random graphs 144 implications',random_checks,flush=True)
    examples=0;exact=0
    for a in range(1,9):
        for b in range(a,9):
            g,h=extreme(a,b);k=cap(a,b)
            assert not g.forbidden(a,b),(a,b,k)
            if k>=3:
                M=[1<<i for i in range(4)]+[g.all^15]
            elif k==2:
                M=[1,2,12]
            else:M=[1]
            g.verify(M,k)
            assert len(M)==h
            if g.n<=13:
                assert g.max_minor(k,stop=h)[0]==h
                assert g.max_minor(k-1,stop=h)[0]<h
                assert g.max_minor(stop=h+1)[0]==h
                exact+=1
            examples+=1
    print('sharp constructions',examples,'full minor searches',exact,flush=True)
    print('PASS',flush=True)

if __name__=='__main__':main()
