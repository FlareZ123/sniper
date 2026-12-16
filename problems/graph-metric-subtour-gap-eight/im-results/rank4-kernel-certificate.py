"""Exact parametric rank-four/rank-five graphic TSP certificate generator.

Usage: python rank4-kernel-certificate.py 4 all
       python rank4-kernel-certificate.py 5
Dependencies: Python 3, NetworkX, NumPy, SciPy. HiGHS only proposes
certificates; Fraction inequalities verify them independently.
"""
from itertools import combinations, permutations, product
from fractions import Fraction as Q
from collections import Counter
from math import floor
import sys
import networkx as nx
import numpy as np
from scipy.optimize import linprog

def parts(s,k,lo=3):
    if k==0:
        if s==0: yield ()
    else:
        for a in range(lo,s//k+1):
            for t in parts(s-a,k-1,a): yield (a,)+t

def multigraphs(d):
    k=len(d); E=list(combinations(range(k),2))
    v=[0]*len(E); rem=list(d)
    def rec(i):
        if i==len(E):
            if not any(rem): yield tuple(v)
            return
        a,b=E[i]
        lo=rem[a] if b==k-1 else 0
        hi=min(rem[a],rem[b])
        for x in range(lo,hi+1):
            v[i]=x; rem[a]-=x; rem[b]-=x
            yield from rec(i+1)
            rem[a]+=x; rem[b]+=x
        v[i]=0
    yield from rec(0)

def kernels(r):
    for k in range(2,2*r-1):
        m=k+r-1; E=list(combinations(range(k),2)); idx={e:i for i,e in enumerate(E)}
        for d in parts(2*m,k):
            pp=[p for p in permutations(range(k)) if all(d[i]==d[p[i]] for i in range(k))]
            maps=[[idx[tuple(sorted((p[i],p[j])))] for i,j in E] for p in pp]
            seen=set()
            for v in multigraphs(d):
                if v in seen: continue
                seen.update(tuple(v[j] for j in z) for z in maps)
                G=nx.Graph(); G.add_nodes_from(range(k))
                G.add_edges_from(e for e,n in zip(E,v) if n)
                if not nx.is_biconnected(G): continue
                yield k,[e for e,n in zip(E,v) for _ in range(n)]

def structure(k,E):
    m=len(E); cuts=[]; fs=[]
    for s in range(1,1<<(k-1)):
        cuts.append([int(bool(s>>u&1)!=bool(s>>v&1)) for u,v in E])
    for f in range(1<<m):
        p=list(range(k)); par=0
        def root(v):
            while p[v]!=v: v=p[v]
            return v
        for i,(u,v) in enumerate(E):
            if f>>i&1: par^=(1<<u)|(1<<v); p[root(v)]=root(u)
        if not par:
            fs.append(([int(not f>>i&1) for i in range(m)],2*(len({root(v) for v in range(k)})-1)))
    return cuts,fs

def lower(cuts,D):
    m=len(D)
    b=[max(0,2-sum(v*(not d) for v,d in zip(c,D))) for c in cuts]
    if not any(b): return Q(0)
    c=[1 if d else 2 for d in D]
    A=np.array(cuts,dtype=np.int64)
    res=linprog(c,A_ub=-A,b_ub=-np.array(b),bounds=(0,None),method='highs')
    assert res.success
    y=[Q(float(-v)).limit_denominator(10000) for v in res.ineqlin.marginals]
    assert all(v>=0 for v in y)
    assert all(sum(y[i]*cuts[i][j] for i in range(len(cuts)))<=c[j] for j in range(m))
    return sum(v*z for v,z in zip(y,b))

def upper(fs,D,rho=Q(1,3)):
    c=[p-sum(v*d for v,d in zip(row,D)) for row,p in fs]
    ii=[i for i,d in enumerate(D) if not d]
    A=np.array([[row[i] for row,p in fs] for i in ii])
    kw=dict(A_ub=A,b_ub=np.full(len(ii),float(rho))) if ii else {}
    res=linprog(c,**kw,A_eq=np.ones((1,len(fs))),b_eq=[1],bounds=(0,None),method='highs')
    assert res.success
    x=[Q(float(v)).limit_denominator(10000) for v in res.x]
    assert all(v>=0 for v in x) and sum(x)==1
    assert all(sum(v*row[i] for v,(row,p) in zip(x,fs))<=rho for i in ii)
    return sum(v*w for v,w in zip(x,c))

def target(n):
    return Q(1) if n<=6 else Q(4,3)-2/(Q(n)+Q(n%3,2))

def patterns(k,E,orbits):
    first=[i for i,e in enumerate(E) if i==0 or e!=E[i-1]]
    if not orbits:
        for bits in product((0,1),repeat=len(first)):
            D=[0]*len(E)
            for i,x in zip(first,bits): D[i]=x
            yield tuple(D)
        return
    edges=[E[i] for i in first]
    G=nx.Graph(); G.add_nodes_from(range(k))
    G.add_edges_from((a,b,{'m':E.count((a,b))}) for a,b in edges)
    M=nx.algorithms.isomorphism.GraphMatcher(G,G,edge_match=lambda a,b:a['m']==b['m'])
    idx={e:i for i,e in enumerate(edges)}
    perms=[tuple(idx[tuple(sorted((p[a],p[b])))] for a,b in edges) for p in M.isomorphisms_iter()]
    # Explicitly check each reported permutation is an automorphism; even an
    # incomplete automorphism generator only causes redundant patterns.
    assert all(sorted(p)==list(range(len(edges))) for p in perms)
    assert all(E.count(edges[i])==E.count(edges[j]) for p in perms for i,j in enumerate(p))
    seen=set()
    for mask in range(1<<len(first)):
        if mask in seen: continue
        seen.update(sum(((mask>>i)&1)<<j for i,j in enumerate(p)) for p in perms)
        D=[0]*len(E)
        for j,i in enumerate(first): D[i]=(mask>>j)&1
        yield tuple(D)

def run(r,orbits=True):
    ks=list(kernels(r)); print('kernels',len(ks),Counter(k for k,E in ks),flush=True)
    eq=[]; total=ham=0; bad=[]
    for idx,(k,E) in enumerate(ks):
        cuts,fs=structure(k,E); m=len(E); npatt=0
        for D in patterns(k,E,orbits):
            n0=2*m-sum(D)-(r-1)
            non=[i for i,d in enumerate(D) if not d]
            c=[p-sum(v*d for v,d in zip(row,D)) for row,p in fs]
            cc=min((p for (row,_),p in zip(fs,c) if not any(row[i] for i in non)),default=999)
            npatt+=1; total+=1
            if cc<=-(r-1):
                ham+=1
                continue
            h=max(Q(0),Q(r-1-sum(D))+lower(cuts,D))
            C=upper(fs,D)
            if not non:
                if Q(n0+r-1+min(c),n0+h)>target(n0): bad.append((idx,D,n0,h,C,'all direct'))
                continue
            def U(n): return n+r-1+floor(Q(n-n0,3)+C)
            def A(n,t): return U(n)*(n+Q(t,2))-(Q(4,3)*(n+Q(t,2))-2)*(n+h)
            errs=[]
            for t in range(3):
                n=max(n0,7); n+=(t-n)%3
                a,b=A(n,t),A(n+3,t)-A(n,t)
                if a>0 or b>0: errs.append((n,a,b))
                if a==0 and b<=0: eq.append((idx,D,t,n,cc,h,C))
            for n in range(n0,7):
                if Q(U(n),n+h)>1: errs.append((n,'small'))
            if errs: bad.append((idx,k,E,D,n0,h,C,cc,errs))
        print('kernel',idx,'k',k,'patterns',npatt,'bad so far',len(bad),'ham',ham,flush=True)
    print('total',total,'bad',len(bad),'ham',ham,'eq',len(eq))
    for b in bad: print('BAD',b)
    for e in eq: print('EQ',e)
    assert not bad
    if r==4 and not orbits: assert len(ks)==17 and total==2130
    if r==5 and orbits: assert len(ks)==118 and total==26390
    return ks,eq

if __name__=='__main__':
    run(int(sys.argv[1]),'all' not in sys.argv[2:])
