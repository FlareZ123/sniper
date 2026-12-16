"""Finite independent checks of GE critical-family coordinates; requires networkx."""
import networkx as nx
from collections import Counter

def check(G):
    n=len(G);N=1<<n;allv=N-1
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    ind=[False]*N;ind[0]=True;nb=[0]*N;alpha=[0]*N;mu=[0]*N
    for s in range(1,N):
        x=s&-s;i=x.bit_length()-1;r=s^x
        ind[s]=ind[r] and not(adj[i]&r);nb[s]=nb[r]|adj[i]
        alpha[s]=max(alpha[r],1+alpha[r&~adj[i]])
        mu[s]=mu[r];c=r&adj[i]
        while c:
            y=c&-c;c^=y;mu[s]=max(mu[s],1+mu[r^y])
    D=sum(1<<i for i in range(n) if mu[allv^(1<<i)]==mu[-1]);A=nb[D]&~D;C=allv&~(D|A)
    Q=[sum(1<<i for i in v) for v in nx.connected_components(G.subgraph(i for i in range(n) if D>>i&1))]
    R=sum(q for q in Q if q.bit_count()==1);T=[q for q in Q if q.bit_count()>1];r=R.bit_count();t=len(T)
    s=n-2*mu[-1];assert s==len(Q)-A.bit_count()
    d=max(z.bit_count()-nb[z].bit_count() for z in range(N) if ind[z])
    crit={z for z in range(N) if ind[z] and z.bit_count()-nb[z].bit_count()==d}
    maxS={z for z in range(N) if z&R==z and z.bit_count()-(nb[z]&A).bit_count()==d}
    assert maxS
    pred={S|J for S in maxS for J in range(N) if J&C==J and ind[J] and J.bit_count()==(nb[J]&C).bit_count() and (nb[J]&A)&~nb[S]==0}
    assert pred==crit,(list(G.edges()),crit,pred)
    Sstar=0;kerR=R
    for S in maxS:Sstar|=S;kerR&=S
    assert Sstar in maxS
    Ker=allv;Dia=0;ac=max(z.bit_count() for z in crit);Nuc=allv
    for z in crit:
        Ker&=z;Dia|=z
        if z.bit_count()==ac:Nuc&=z
    assert kerR==Ker
    bip=nx.Graph();la=[i for i in range(n) if A>>i&1];ra=list(range(n,n+len(Q)))
    bip.add_nodes_from(la,bipartite=0);bip.add_nodes_from(ra,bipartite=1)
    bip.add_edges_from((i,n+j) for i in la for j,q in enumerate(Q) if adj[i]&q)
    def bsize(which):
        B=bip.subgraph(la+[n+j for j,q in enumerate(Q) if which(q)])
        return len(nx.algorithms.bipartite.maximum_matching(B,top_nodes=la))//2
    b=bsize(lambda q:q.bit_count()==1);f=bsize(lambda q:q.bit_count()>1)
    assert d==r-b
    poss=set()
    def assign(k,used):
        if k==len(la):
            poss.add(sum(not(used>>j&1) for j,q in enumerate(Q) if q.bit_count()>1));return
        for j,q in enumerate(Q):
            if not(used>>j&1) and adj[la[k]]&q:assign(k+1,used|1<<j)
    assign(0,0)
    assert poss==set(range(t-f,s-d+1))
    assert (d==s)==(t==0)==(Ker==D)
    Gc=G.subgraph(i for i in range(n) if C>>i&1);mate={}
    for i,j in nx.max_weight_matching(Gc,maxcardinality=True):mate[i]=j;mate[j]=i
    assert len(mate)==C.bit_count()
    arc=nx.DiGraph();arc.add_nodes_from(Gc)
    arc.add_edges_from((i,mate[j]) for i in Gc for j in Gc[i])
    forbidden={i for i in Gc if adj[i]&A&~nb[Sstar]}
    feasible=set()
    for i in Gc:
        L={i}|nx.descendants(arc,i)
        if not(L&forbidden) and all(mate[j] not in L for j in L):feasible.add(i)
    feasiblemask=sum(1<<i for i in feasible)
    assert Dia==Sstar|feasiblemask
    assert ac==Sstar.bit_count()+sum(1 for i in Gc if i<mate[i] and (i in feasible or mate[i] in feasible))
    assert Nuc==Sstar|sum(1<<i for i in feasible if mate[i] not in feasible)
    gap=n-alpha[-1]-mu[-1]
    assert gap>=s-d
    if gap==1 and d==s:
        assert t==0 and alpha[C]==C.bit_count()//2-1
    if crit=={0} and gap==1:
        if s==0:
            assert n%2==0 and len(Q)==0 and nx.is_strongly_connected(arc)
            assert any(alpha[C^((1<<i)|(1<<mate[i]))]==C.bit_count()//2-1 for i in Gc)
        else:
            assert s==1 and C==0 and ind[A]
            assert all((nb[z]&A).bit_count()>z.bit_count() for z in range(1,N) if z&R==z)
            assert all(alpha[q&~nb[A]]==q.bit_count()//2 for q in T)
    return gap,s-d,crit=={0}

if __name__=='__main__':
    ct=Counter()
    for G in nx.graph_atlas_g():ct[check(G)]+=1
    print('PASS',sum(ct.values()),'graphs',sorted(ct.items()))
