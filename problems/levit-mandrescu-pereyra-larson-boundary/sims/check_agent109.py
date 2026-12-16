"""Finite checks for weighted Larson theorem; Python 3, NetworkX."""
import networkx as nx
from itertools import product
from random import Random
from collections import Counter

def data(G,w):
    n=len(G);N=1<<n;adj=[sum(1<<j for j in G[i]) for i in range(n)]
    ind=[False]*N;ind[0]=True;nb=[0]*N;wt=[0]*N
    for s in range(1,N):
        x=s&-s;i=x.bit_length()-1;r=s^x
        ind[s]=ind[r] and not(adj[i]&r);nb[s]=nb[r]|adj[i];wt[s]=wt[r]+w[i]
    sets=[s for s in range(N) if ind[s]];a=max(wt[s] for s in sets);d=max(wt[s]-wt[nb[s]] for s in sets)
    crit=[s for s in sets if wt[s]-wt[nb[s]]==d];ac=max(wt[s] for s in crit);maxcrit=[s for s in crit if wt[s]==ac]
    maxI=[s for s in sets if wt[s]==a];core=N-1;nucleus=N-1;corona=diadem=0
    for s in maxI:core&=s;corona|=s
    for s in maxcrit:nucleus&=s
    for s in crit:diadem|=s
    A=maxcrit[0];B=nb[A];L=A|B;R=N-1^L
    return locals()

def check(G,w):
    t=data(G,w);n=t['n'];N=t['N'];adj=t['adj'];sets=t['sets'];wt=t['wt'];nb=t['nb'];d=t['d'];A=t['A'];B=t['B'];L=t['L'];R=t['R'];a=t['a'];ac=t['ac'];nuc=t['nucleus'];dia=t['diadem'];core=t['core'];cor=t['corona'];crit=t['crit'];maxcrit=t['maxcrit']
    assert all((s|nb[s])==L for s in maxcrit)
    assert all(any(s&m==s for m in maxcrit) for s in crit)
    boundary=L&nb[R]
    rsets=[s for s in sets if s&R==s];ra=max(wt[s] for s in rsets);rc=R
    for s in rsets:
        if wt[s]==ra:rc&=s
    assert a==ac+ra
    assert (core==nuc)==(rc==0 and boundary&cor==0),(G.edges(),w,core,nuc,rc,boundary,cor)
    assert set(maxcrit)=={s for s in sets if s&L==s and not s&boundary and wt[s]==ac}
    flow=nx.DiGraph();flow.add_nodes_from(['s','t']);W=sum(w)
    for i in range(n):
        if B>>i&1:flow.add_edge('s',i,capacity=w[i])
        if A>>i&1:flow.add_edge(i,'t',capacity=w[i])
    for i in range(n):
        if B>>i&1:
            for j in G[i]:
                if A>>j&1:flow.add_edge(i,j,capacity=W+1)
    val,F=nx.maximum_flow(flow,'s','t');assert val==wt[B]
    slack=sum(1<<i for i in range(n) if A>>i&1 and F[i]['t']<w[i]);support=[(i,j) for i in range(n) if B>>i&1 for j in F[i] if F[i][j]>0]
    pred={s for s in sets if s&L==s and not s&boundary and s&slack==slack and all(((s>>i)&1)+((s>>j)&1)==1 for i,j in support)}
    assert pred==set(maxcrit)
    if n<=5:
        base=nx.DiGraph();base.add_nodes_from(['src','snk']);inf=2*W+1
        for i in range(n):
            base.add_edge('src',(0,i),capacity=w[i]);base.add_edge((1,i),'snk',capacity=w[i]);base.add_edge((0,i),(1,i),capacity=0)
        for i,j in G.edges():base.add_edge((0,i),(1,j),capacity=inf);base.add_edge((0,j),(1,i),capacity=inf)
        assert nx.minimum_cut_value(base,'src','snk')==W-d
        for s in sets:
            net=base.copy()
            for i in range(n):
                if s>>i&1:net['src'][(0,i)]['capacity']=inf
                if nb[s]>>i&1:net.add_edge((0,i),'snk',capacity=inf)
            pred=nx.minimum_cut_value(net,'src','snk')==W-d
            assert pred==any(s&c==s for c in crit),(G.edges(),w,s,pred)

def main():
    rng=Random(109);ct=Counter()
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<=4:
            for w in product(range(1,4),repeat=n):check(G,w);ct['exhaustive weighted n<=4']+=1
        if n<=5:check(G,[1]*n);ct['atlas n<=5']+=1
        if 5<=n<=7:
            for _ in range(3):check(G,[rng.randrange(1,10) for i in G]);ct['weighted atlas n5..7']+=1
    print('PASS',dict(ct),sum(ct.values()))
if __name__=='__main__':main()
