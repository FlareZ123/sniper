#!/usr/bin/env python3
# Independent terminal-product integer witness replay and graph-automorphism quotient.
import sys,math
from collections import defaultdict, Counter
from functools import lru_cache
import networkx as nx
import numpy as np
from numba import njit
Q=4096
B=7
P=18

def load(path):
    rows=[list(map(int,l.split())) for l in open(path)]
    assert rows[0][0]==len(rows)-1
    return [list(zip(l[::2],l[1::2])) for l in rows[1:]]
@njit(cache=True)
def subset_rank(E,V):
    P=len(E);r=np.zeros(1<<P,np.int64);pop=np.zeros(1<<P,np.int64)
    for mask in range(1,1<<P):
        pop[mask]=pop[mask//2]+mask%2
        par=np.arange(V);cc=V
        for i in range(P):
            if mask>>i&1:
                u,v=E[i]
                while par[u]!=u:u=par[u]
                while par[v]!=v:v=par[v]
                if u!=v:par[u]=v;cc-=1
        r[mask]=pop[mask]-V+cc
    return r,pop

def mul(A,B):
    a,b,c=A; d,e,f=B
    return a*d,a*e+b*d,a*f+2*b*e+c*d

def replay(E,mask,p,rank,pop):
    # y=a/b, z=p/Q; all jets scaled by b^M, derivatives w.r.t. y.
    a,b=Q-p,p;g=math.gcd(a,b);a//=g;b//=g;A=a+b
    L=mask.bit_count();M=3*P+L
    long=pop[np.arange(1<<P)&mask];short=pop-long
    counts=np.bincount((rank*(P+1)+short)*(L+1)+long,minlength=(B+1)*(P+1)*(L+1)).reshape(B+1,P+1,L+1)
    shortjet=(A**3-b**3,3*b*A**2,6*b*b*A)
    longjet=(A**4-b**4,4*b*A**3,12*b*b*A*A)
    sj=[(1,0,0)];lj=[(1,0,0)]
    for i in range(P-L):sj.append(mul(sj[-1],shortjet))
    for i in range(L):lj.append(mul(lj[-1],longjet))
    J=[0,0,0]
    for c,s,l in zip(*np.nonzero(counts)):
        c,s,l=int(c),int(s),int(l);ct=int(counts[c,s,l]);assert 3*s+4*l>=c
        q=(-a)**c
        q1=-c*b*(-a)**(c-1) if c else 0
        q2=c*(c-1)*b*b*(-a)**(c-2) if c>=2 else 0
        j=mul(mul((q,q1,q2),sj[P-L-s]),lj[L-l]);w=ct*b**(3*s+4*l-c)
        for k in range(3):J[k]+=w*j[k]
    H0,H1,H2=J
    assert H0>0
    numerator=a*a*(H0*H2-H1*H1)+(B-1)*b*b*H0*H0
    assert numerator>0
    return numerator, a*a*H0*H0

def main():
    G=load(sys.argv[1]);W=defaultdict(dict)
    for f in sys.argv[2:]:
        for l in open(f):
            if l.startswith('WITNESS '):
                _,i,n,s,m,p=l.split();i,n,s,m,p=map(int,(i,n,s,m,p));assert n==51 and s==3 and m.bit_count()==3
                assert m not in W[i];W[i][m]=p
    total=bi=0;worst=None
    for i,w in sorted(W.items()):
        E=G[i];g=nx.Graph(E);idx={e:k for k,e in enumerate(E)}
        aut=[]
        for a in nx.algorithms.isomorphism.GraphMatcher(g,g).isomorphisms_iter():aut.append(tuple(idx[tuple(sorted((a[u],a[v])))] for u,v in E))
        def imgs(m):return {sum(1<<a[k] for k in range(P) if m>>k&1) for a in aut}
        reps=[];bip=0;rank,pop=subset_rank(np.array(E,np.int64),g.number_of_nodes())
        for m,p in w.items():
            o=imgs(m);assert o<=w.keys()
            if m!=min(o):continue
            reps.append(m);num,den=replay(E,m,p,rank,pop)
            if worst is None or num*worst[1]<worst[0]*den:worst=(num,den)
            h=nx.Graph();v=g.number_of_nodes()
            for k,(u,t) in enumerate(E):
                l=3+(m>>k&1);path=[u]+list(range(v,v+l-1))+[t];v+=l-1;h.add_edges_from(zip(path,path[1:]))
            assert len(h)==51 and h.number_of_edges()==57
            bip+=nx.is_bipartite(h)
            print('ORBIT',i,m,p,len(o),int(nx.is_bipartite(h)))
        fixed=sum(sum(1 for m in w if sum(1<<a[k] for k in range(P) if m>>k&1)==m) for a in aut)
        assert fixed==len(reps)*len(aut)
        print('KERNEL',i,'labelled',len(w),'aut',len(aut),'orbits',len(reps),'bip',bip,flush=True)
        total+=len(reps);bi+=bip
    print('TOTAL',total,'bip',bi,'minimum replay curvature',float(worst[0]/worst[1]))
if __name__=='__main__':main()
