#!/usr/bin/env python3
"""Independent exact checker for Miotk P5.8 and A29 nonleaf sensitivity.
All graph sets use literal original-vertex bitmasks, including deletion.
Run Python 3; NetworkX is optional (atlas/random cases are extra).
"""
import itertools
import random
from collections import Counter

def bits(x):
    while x:
        b=x & -x
        yield b.bit_length()-1
        x^=b

def submasks(x):
    s=x
    while True:
        yield s
        if not s:
            break
        s=(s-1)&x

def adjacency(n, edges):
    A=[0]*n
    for i,j in edges:
        assert i!=j
        A[i]|=1<<j
        A[j]|=1<<i
    return A

def components(A,V):
    while V:
        F=V & -V
        C=F
        while F:
            u=F & -F
            F^=u
            v=u.bit_length()-1
            q=A[v]&V&~C
            C|=q
            F|=q
        yield C
        V^=C

def brute(A,V):
    # Literal definition, no support assumptions or reduction.
    best=V.bit_count()
    for D in submasks(V):
        k=D.bit_count()
        if k>=best:
            continue
        O=V^D
        if any((A[u]&O).bit_count()==1 for u in bits(D)):
            continue
        if any(not (A[u]&D) for u in bits(O)):
            continue
        best=k
    return best

class Residual:
    def __init__(self,A,V):
        self.A=A
        self.V=V
        self.deg={u:(A[u]&V).bit_count() for u in bits(V)}
        self.L=sum(1<<u for u in bits(V) if self.deg[u]==1)
        self.S=sum(1<<u for u in bits(V) if A[u]&self.L)
        self.W=sum(1<<u for u in bits(self.S) if (A[u]&self.L).bit_count()==1)
        assert not self.L&self.S and min(self.deg.values())>=1
        self.R=V&~(self.S|self.L)
        self.U=sum(1<<u for u in bits(self.R) if not A[u]&self.S)
        self.F={w:A[w]&self.R for w in bits(self.S)}
        self.P={s:sum(1<<u for u in bits(self.R) if A[u]&self.S==1<<s)
                for s in bits(self.S)}
        self.ts=[]
        for X in submasks(self.R):
            B=sum(1<<u for u in bits(self.R) if not ((A[u]|(1<<u))&X))
            if B&self.U:
                continue
            marks=sum(1<<w for w in bits(self.W) if not self.F[w]&~X)
            self.ts.append((X,X.bit_count()+marks.bit_count(),marks,B))
        self.m=min(f for X,f,M,B in self.ts)
        self.opt=[(X,M) for X,f,M,B in self.ts if f==self.m]
        self.val=self.S.bit_count()+self.m
    def leaf_drop(self,l):
        A,V=self.A,self.V
        s=next(bits(A[l]&V))
        ell=(A[s]&self.L).bit_count()
        if ell>=3:
            return 0,"strong3"
        if ell==2:
            if V.bit_count()==3:
                return -1,"P3"
            return self.m-min(f+int(not self.F[s]&~X) for X,f,M,B in self.ts),"strong2"
        if self.deg[s]>=3:
            Q=A[s]&self.W
            ka=max(self.m-f+int(bool(M&(1<<s))) for X,f,M,B in self.ts)
            kb=max((1+self.m-f+int(bool(M&(1<<s)))+(M&Q).bit_count()
                    for X,f,M,B in self.ts
                    if not (B&self.P[s]) and (A[s]&((self.S&~(1<<s))|X))),
                   default=-10**9)
            return max(ka,kb),"weak3"
        t=next(bits(A[s]&V&~(1<<l)))
        if self.S&(1<<t):
            return 2+max(self.m-f+int(bool(M&(1<<t))) for X,f,M,B in self.ts),"weak2support"
        assert self.R&(1<<t)
        return max(2+self.m-f-int(not (A[t]&self.R)&~X)
                   for X,f,M,B in self.ts if X&(1<<t)),"weak2residual"
    def critical_nonleaf(self,v):
        A=self.A
        if self.S&(1<<v):
            return any(M&(1<<v) for X,M in self.opt)
        assert self.R&(1<<v)
        return bool(self.U&(1<<v)) and any(
            X&(1<<v) and not A[v]&X and
            all(A[u]&(self.S|(X&~(1<<v))) for u in bits(A[v]&self.V))
            for X,M in self.opt)
    def nonleaf_profile(self,v):
        # A29 exact formula for supports not adjacent to degree-two residuals.
        # All other nonleaf deletions use the new residual instance, whose
        # residual vertex set cannot increase.
        A,V=self.A,self.V
        if self.S&(1<<v) and not any(self.deg[u]==2 for u in bits(A[v]&self.R)):
            ell=(A[v]&self.L).bit_count()
            delta=min(f-int(bool(M&(1<<v))) for X,f,M,B in self.ts if not B&self.P[v])
            return self.S.bit_count()+ell-1+delta,"generic_support"
        R0=0
        for C in components(A,V&~(1<<v)):
            if C.bit_count()>=3:
                R0|=Residual(A,C).R
        assert R0&~(self.R&~(1<<v))==0
        return residual_value(A,V&~(1<<v)),"exceptional"

def residual_value(A,V):
    return sum(C.bit_count() if C.bit_count()<=2 else Residual(A,C).val
               for C in components(A,V))

counts=Counter()

def test(A):
    V=(1<<len(A))-1
    old=brute(A,V)
    assert residual_value(A,V)==old
    counts["graphs"]+=1
    for C in components(A,V):
        if C.bit_count()<=2:
            for v in bits(C):
                assert brute(A,C&~(1<<v))==C.bit_count()-1
                counts["small"]+=1
            continue
        d=Residual(A,C)
        assert d.val==brute(A,C)
        for v in bits(C):
            cnew=brute(A,C&~(1<<v))
            counts["vertices"]+=1
            if d.L&(1<<v):
                drop,case=d.leaf_drop(v)
                assert drop==d.val-cnew,(A,C,v,drop,d.val-cnew,case)
                counts[case]+=1
            else:
                assert bool(d.critical_nonleaf(v))==(cnew<d.val),(A,C,v)
                assert cnew>=d.val-1
                value,case=d.nonleaf_profile(v)
                assert value==cnew,(A,C,v,value,cnew,case)
                counts[case]+=1

def all_labeled():
    for n in range(7):
        es=list(itertools.combinations(range(n),2))
        for mask in range(1<<len(es)):
            test(adjacency(n,(es[j] for j in bits(mask))))

def extra():
    import networkx as nx
    for G in nx.graph_atlas_g():
        if len(G)==7:
            test(adjacency(len(G),G.edges()))
    rng=random.Random(292026)
    for _ in range(240):
        n=rng.randrange(8,12)
        prob=rng.choice([.12,.25,.4,.65])
        test(adjacency(n,((u,v) for u,v in itertools.combinations(range(n),2)
                          if rng.random()<prob)))
    # Stress weak attachments and many supports, using a mix of sparse cores,
    # leaves and added residual triangles rather than only Erdős–Rényi graphs.
    for _ in range(160):
        n=rng.randrange(3,7)
        es=[(i,i+1) for i in range(n-1)]
        for u,v in itertools.combinations(range(n),2):
            if v!=u+1 and rng.random()<.30:
                es.append((u,v))
        nxt=n
        for u in range(n):
            for _ in range(rng.randrange(3)):
                if nxt>=13:
                    break
                es.append((u,nxt))
                nxt+=1
        test(adjacency(nxt,es))

if __name__=="__main__":
    all_labeled()
    print("labeled",dict(sorted(counts.items())),flush=True)
    try:
        extra()
    except ModuleNotFoundError:
        print("NetworkX not installed; extra checks skipped")
    print("PASS",dict(sorted(counts.items())))
