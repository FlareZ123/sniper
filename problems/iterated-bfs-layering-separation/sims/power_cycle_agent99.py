#!/usr/bin/env python3
"""Finite diagnostics for power-cycle charge and exact orientation norm exponent.
Analytic proofs have no computational premise. Python 3, NetworkX, NumPy.
"""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
import math
import random
import networkx as nx
import numpy as np


def rank(G,w,star):
    n=len(G); nodes=list(G); idx={v:i for i,v in enumerate(nodes)}
    nb=[sum(1<<idx[u] for u in G[v]) for v in nodes]
    def bits(S):
        while S:
            x=S&-S; yield x.bit_length()-1; S-=x
    def levels(S,x):
        seen=0; L=1<<x
        while L:
            yield L; seen|=L
            new=0
            for u in bits(L): new|=nb[u]
            L=new&S&~seen
    @lru_cache(None)
    def f(S):
        if S==0: return 0
        C=0
        for L in levels(S,(S&-S).bit_length()-1): C|=L
        if C!=S: return max(f(C),f(S^C))
        if all((nb[u]&S).bit_count()==S.bit_count()-1 for u in bits(S)):
            return 0 if star else S.bit_count()
        best=min(f(S^(1<<u)) for u in bits(S))
        for x in bits(S):
            layers=list(levels(S,x))
            if len(layers)<=w: continue
            best=min(best,max(f(sum(layers[j:j+w])) for j in range(len(layers))))
        return best+1
    return f((1<<n)-1)


def power_edges(G,w):
    return {frozenset((u,v)) for u,D in nx.all_pairs_shortest_path_length(G,cutoff=w)
            for v,d in D.items() if u!=v}


def arb(G,pairs):
    nodes=list(G); a=Fraction(0)
    for r in range(2,len(nodes)+1):
        for S in combinations(nodes,r):
            U=set(S)
            a=max(a,Fraction(sum(e<=U for e in pairs),r-1))
    return a


def charge_tests():
    nc=nr=na=0
    for G in nx.graph_atlas_g():
        if not len(G) or not nx.is_connected(G): continue
        n=len(G)
        for w in range(1,n+1):
            E=power_edges(G,w); b=len(E)-n+1; a=arb(G,E)
            D=np.eye(n)
            for u,v in map(tuple,E): D[u,v]=D[v,u]=1
            alpha=np.linalg.eigvalsh(D)[-1]
            assert float(2*a)<=alpha+1e-8
            if a>1:
                q=math.ceil(2*a)
                for star in (True,False):
                    k=rank(G,w,star); j=q-1 if star else q+1
                    if k>=j:
                        lb=1+Fraction(q-1,1)/(a-1)*(a/(a-1))**(k-j)
                        assert n>=lb,(G.edges,w,k,a,lb)
                    assert k <= (q-1 if star else q+1) + alpha/2*math.log(max(1,n-1))+1e-8
                    nr+=1
            na+=1
            for x in G:
                parent={v:u for u,v in nx.bfs_edges(G,x)}
                d=nx.single_source_shortest_path_length(G,x)
                T={frozenset((v,u)) for v,u in parent.items()}
                for s in range(1,max(d.values())+1):
                    V=[u for u in G if s<=d[u]<s+w]
                    for S in nx.connected_components(G.subgraph(V)):
                        J=G.subgraph(S); F=power_edges(J,w)
                        tree={e for e in T if e<=S}
                        charges=set()
                        for v in S:
                            if d[v]==s: continue
                            u=v
                            while d[u]>=s: u=parent[u]
                            e=frozenset((v,u))
                            assert e in E and e not in T and e not in F and e not in charges
                            charges.add(e)
                        assert len(charges)==len(tree)==len(S)-sum(d[v]==s for v in S)
                        assert (F-tree)|charges <= E-T
                        assert len(F)<=b,(G.edges,w,x,s,S,b,len(F))
                        nc+=1
    print('power charge PASS',na,'graph-width cases;',nr,'exact rank bounds;',nc,'literal nonroot child charges',flush=True)


def params(a,b,r,s):
    c=a-r; e=b-s; rho=math.sqrt((a-1)*(b-1)); Q=c*e/(r*s)
    if Q<=1: return rho,1.0,None,None
    z=Q**.25
    A=np.array([[r*z,(c-1)/z],[(r-1)*z,c/z]])
    B=np.array([[s*z,(e-1)/z],[(s-1)*z,e/z]])
    if r==s==1: return math.sqrt(rho),z,A,B
    vals,vecs=np.linalg.eig(A@B); j=vals.real.argmax(); lam=math.sqrt(vals[j].real)
    va=np.abs(vecs[:,j].real); vb=B@va/lam
    L=2*math.sqrt(r*s*c*e)+(c-1)*(s-1)+(r-1)*(e-1)
    exact=math.sqrt((L+math.sqrt(max(0,L*L-4*rho*rho)))/2)
    assert abs(exact-lam)<1e-9 and lam<rho+1e-10
    assert va[1]<=va[0]+1e-10 and vb[1]<=vb[0]+1e-10
    return lam,z,A,B


def strip_quotient(a,b,r,s,L):
    states=[(i,d) for i in range(L+1) for d in (-1,1) if 0<=i-d<=L]
    idx={x:i for i,x in enumerate(states)}; M=np.zeros((len(states),len(states)))
    sizes=[Fraction(1)]
    for i in range(L): sizes.append(sizes[-1]*((a-r) if i%2==0 else (b-s))/(s if i%2==0 else r))
    N=[]
    for k,(i,d) in enumerate(states):
        out=r if i%2==0 else s; cap=a if i%2==0 else b; inn=cap-out
        N.append(float(sizes[i]*(inn if d==-1 else out)))
        for j in (-1,1):
            if (i+j,j) not in idx: continue
            count=(out if j==-1 else inn)-(d!=j)
            M[k,idx[i+j,j]]=count
    return states,idx,M,np.array(N)


def orientation_tests():
    rowcases=stripcases=revchecks=bridges=0
    worst=0
    for a in range(2,12):
        for b in range(2,12):
            if (a-1)*(b-1)<=1: continue
            for r in range(1,a):
                for s in range(1,b):
                    c=a-r;e=b-s
                    lam,z,A,B=params(a,b,r,s)
                    if c*e<=r*s or r==s==1: continue
                    vals,vecs=np.linalg.eig(A@B); va=np.abs(vecs[:,vals.real.argmax()].real); vb=B@va/lam
                    for cap,out,v,vnext in [(a,r,va,vb),(b,s,vb,va)]:
                        for k in range(out+1):
                            for l in range(cap-k+1):
                                if l:
                                    assert k*z*vnext[0]+(l-1)/z*vnext[1]<=lam*v[0]+1e-9
                                    rowcases+=1
                                if k:
                                    assert (k-1)*z*vnext[0]+l/z*vnext[1]<=lam*v[1]+1e-9
                                    rowcases+=1
    # Include extreme asymmetric cases with zero switch counts on one side.
    for a,b,r,s in [(3,7,2,2),(4,5,2,2),(5,5,2,2),(3,12,1,3),(2,9,1,2),(6,3,2,1),(3,3,1,2),(10,10,2,2),(4,9,1,4),(5,12,3,2),(7,4,4,1),(5,20,1,9)]:
        if (a-r)*(b-s)<=r*s or r==s==1: continue
        lam,z,A,B=params(a,b,r,s)
        vals,vecs=np.linalg.eig(A@B); va=np.abs(vecs[:,vals.real.argmax()].real); vb=B@va/lam
        for L in (12,24,48,96):
            states,idx,M,N=strip_quotient(a,b,r,s,L)
            lev=np.array([i for i,d in states])
            # numpy bool scalar indexing can add a dimension; explicit index instead.
            v=np.array([(va if i%2==0 else vb)[int(d==1)] for i,d in states])
            P=M*z**(lev[:,None]-lev[None,:])*v[None,:]/v[:,None]/lam
            for k,(i,d) in enumerate(states):
                if 1<=i<L: assert abs(P[k].sum()-1)<1e-8
                else: assert P[k].sum()<=1+1e-8
            radius=max(abs(np.linalg.eigvals(P)))
            assert radius<=1+1e-8
            if L==96: worst=max(worst,1-radius)
            # Reversal of unweighted quotient paths counts actual arcs exactly.
            R=np.array([idx[(i-d,-d)] for i,d in states])
            assert np.allclose(N[:,None]*M, (N[:,None]*M)[np.ix_(R,R)].T,rtol=1e-8,atol=1e-8)
            revchecks+=1
            P3=P@P@P
            for i,(l,d) in enumerate(states):
                if 3<=l<=L-3:
                    assert P[i,R[i]]>0 or P3[i,R[i]]>0
                    bridges+=1
            stripcases+=1
    print('orientation PASS',rowcases,'actual weighted row cases;',stripcases,'strip spectra;',revchecks,'reversal matrix identities;',bridges,'short reversal bridges; max gap at L96',worst,flush=True)


if __name__=='__main__':
    charge_tests()
    orientation_tests()
