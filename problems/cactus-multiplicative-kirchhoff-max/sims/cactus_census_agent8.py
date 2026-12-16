"""Generate every unlabeled simple connected cactus through a bounded order.
No external graph dataset. Rooted end-block deletion proves generation coverage.
R* is computed from an exact grounded Laplacian inverse, not the proof formula.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations
import networkx as nx
import argparse


def cactus_census(N):
    pools={1:[nx.empty_graph(1)]}
    for n in range(2,N+1):
        buckets=defaultdict(list)
        for k in range(1,n):
            # k new vertices, one bridge if k=1, or one (k+1)-cycle.
            for g in pools[n-k]:
                for root in g:
                    h=g.copy(); fresh=list(range(n-k,n)); h.add_edge(root,fresh[0]);h.add_edges_from(zip(fresh,fresh[1:]))
                    if k>1:h.add_edge(fresh[-1],root)
                    sig=nx.weisfeiler_lehman_graph_hash(h)
                    if not any(nx.is_isomorphic(h,a) for a in buckets[sig]):buckets[sig].append(h)
        pools[n]=[g for b in buckets.values() for g in b]
        yield n,pools[n]


def resistance_index(g):
    n=len(g); d=[g.degree[i] for i in range(n)]; k=n-1
    if k==0:return Q(0)
    a=[[Q((d[i] if i==j else -int(g.has_edge(i,j)))) for j in range(k)] + [Q(int(i==j)) for j in range(k)] for i in range(k)]
    for i in range(k):
        p=next(j for j in range(i,k) if a[j][i]);a[i],a[p]=a[p],a[i]
        z=a[i][i];a[i]=[x/z for x in a[i]]
        for j in range(k):
            if i==j or not a[j][i]:continue
            z=a[j][i];a[j]=[x-z*y for x,y in zip(a[j],a[i])]
    inv=[row[k:]+[Q(0)] for row in a]+[[Q(0)]*n]
    return sum(d[i]*d[j]*(inv[i][i]+inv[j][j]-inv[i][j]-inv[j][i]) for i,j in combinations(range(n),2))


def chain(w):
    g=nx.empty_graph(1);v=0
    for c in w:
        q=len(g)
        if c=='B':g.add_edge(v,q);v=q
        else:g.add_edges_from([(v,q),(q,q+1),(q+1,v)]);v=q
    return g,v


def attach(g,root,w):
    h,end=chain(w); mapping={0:root};mapping.update({i:len(g)+i-1 for i in range(1,len(h))});g.add_edges_from((mapping[u],mapping[v]) for u,v in h.edges)


def prediction(e,t):
    m=e+3*t;k=t//2;l=t-k;w='T'*k+'B'*e+'T'*l
    g0,_=chain(w)
    if t<2:
        # Known tree/unicyclic cases, optional diagnostics, not the new theorem.
        if t==0:return g0,(Q(4*(e-2)) if e>=3 else None),[]
        if e==0:return g0,None,[]
        return g0,{1:Q(1,3),2:Q(26,3)}.get(e,Q(4*(e+1))),[]
    candidates=[]
    if e:
        if t%2==0:
            gap=Q(28,3)*(e+2)
            if e==1:w2='T'*(k-1)+'B'+'T'*(l+1)
            else:w2='T'*k+'B'*(e-1)+'T'+'B'+'T'*(l-1)
        else:
            gap=Q(56) if e==1 else Q(28,3)*(e-1)
            w2='T'*(k-1)+'B'+'T'*(l+1) if e==1 else 'T'*k+'B'+'T'+'B'*(e-1)+'T'*(l-1)
        candidates.append((gap,chain(w2)[0],'chain'))
    if t>=3:
        for j in {k,l}:
            if j<2:continue
            g=nx.empty_graph(1);attach(g,0,'T');attach(g,0,'T');attach(g,0,'T'*(j-2)+'B'*e+'T'*(t-j))
            candidates.append((Q(8*(m-6)),g,'Vbranch'))
    if t>=4 and (e==0 or t>=5):
        for j in ({t} if e==0 else {k,l}):
            if j<3:continue
            g=nx.complete_graph(3);attach(g,0,'T');attach(g,1,'T');attach(g,2,'T'*(j-3)+'B'*e+'T'*(t-j))
            candidates.append((Q(8*(m-9)),g,'Tbranch'))
    if not candidates:return g0,None,[]
    gap=min(v[0] for v in candidates);second=[]
    for x,g,kind in candidates:
        if x==gap and not any(nx.is_isomorphic(g,h) for h in second):second.append(g)
    return g0,gap,second


def test(N):
    count=0; classes=0; allsecond=0
    for n,graphs in cactus_census(N):
        groups=defaultdict(list)
        for g in graphs:groups[g.number_of_edges()-n+1].append((resistance_index(g),g))
        count+=len(graphs);classes+=len(groups)
        for t,vals in groups.items():
            g0, gap, sec=prediction(n-1-2*t,t);best=resistance_index(g0);tops=[g for q,g in vals if q==best]
            assert max(q for q,_ in vals)==best and len(tops)==1 and nx.is_isomorphic(tops[0],g0),(n,t,'max')
            if gap is None:assert len(vals)==1,(n,t,'no second');continue
            second=max(q for q,g in vals if q<best);assert best-second==gap,(n,t,best-second,gap)
            if t>=2:
                observed=[g for q,g in vals if q==second]
                assert len(observed)==len(sec) and all(any(nx.is_isomorphic(g,h) for h in sec) for g in observed),(n,t,'second class',len(observed),len(sec))
                allsecond+=len(observed)
        print(n,len(graphs),len(groups),flush=True)
    print('PASS',count,'cacti,',classes,'order/cycle classes,',allsecond,'multi-cycle second-max graph classes',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-order',type=int,default=10);a=ap.parse_args();test(a.max_order)
