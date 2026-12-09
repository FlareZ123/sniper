"""Finite diagnostics for WOWII 180; the all-order proof is analytic."""
import itertools
import random
import networkx as nx

def exact(g):
    n=len(g); a=[sum(1<<j for j in g[i]) for i in range(n)]; f=(1<<n)-1
    ind=[False]*(f+1); ind[0]=True; al=[0]*(f+1); cover=[0]*(f+1)
    for m in range(1,f+1):
        v=m&-m; i=v.bit_length()-1; q=m^v
        ind[m]=ind[q] and not (q&a[i]); al[m]=max(al[q],1+al[q&~a[i]])
        cover[m]=cover[q]|v|a[i]
    alpha=al[f]; b=max(m.bit_count()+al[f^m] for m in range(f+1) if ind[m])
    ks=[al[f^m] for m in range(f+1) if ind[m] and m.bit_count()==alpha]
    d=n
    for m in range(1,f+1):
        if m.bit_count()>=d or cover[m]!=f: continue
        s=m&-m; reached=s
        while s:
            v=s&-s; s^=v; t=a[v.bit_length()-1]&m&~reached; reached|=t; s|=t
        if reached==m:d=m.bit_count()
    return (n-d if n>2 else 2),b,alpha,min(ks),max(ks)

def block_dp(g,r):
    blocks=[set(C) for C in nx.biconnected_components(g)]
    assert all(g.subgraph(C).number_of_edges()==len(C)*(len(C)-1)//2 for C in blocks)
    at={v:[C for C in blocks if v in C] for v in g}
    def visit(v,parent):
        children=[C for C in at[v] if C is not parent]; k=len(children)
        a0=0; a1=1; b0=0; b1=1; Fe=int(k>0); Fo=-int(k==0)
        for C in children:
            sub=[visit(w,C) for w in C-{v}]
            sa=sum(x[1]>x[0] for x in sub); sb=sum(x[3]>x[2] for x in sub)
            xa=sum(x[0] for x in sub); xb=sum(x[2] for x in sub)
            a0+=xa+min(1,sa); a1+=xa; b0+=xb+min(2,sb); b1+=xb+min(1,sb)
            Fe+=sum(x[5] for x in sub); Fo+=sum(x[4] for x in sub)
        a=int(a1>a0); b=int(b1>b0); D0=b0-a0
        assert a1-a0<=1 and b1-b0<=1
        assert D0-Fe>=1-b and D0-Fo>=a+1-b
        if k: assert D0-Fe>=k+1-b-1
        return a0,a1,b0,b1,Fe,Fo,k
    a0,a1,b0,b1,Fe,Fo,k=visit(r,None)
    return max(a0,a1),max(b0,b1),Fe,k

def main():
    atlas=blocks=roots=short=eq=0
    for g in nx.graph_atlas_g():
        if len(g)<2 or not nx.is_connected(g): continue
        atlas+=1; L,b,a,kmin,kmax=exact(g); n=len(g)
        ok=all(g.subgraph(C).number_of_edges()==len(C)*(len(C)-1)//2 for C in nx.biconnected_components(g)); blocks+=ok
        M=0
        for r in g:
            ds=nx.single_source_shortest_path_length(g,r); E=sum(x%2==0 for x in ds.values()); M=max(M,E)
            if max(ds.values())<=3: short+=1; assert L+b>=a+E+1
            if ok:
                roots+=1; a1,b1,Fe,k=block_dp(g,r)
                assert (a1,b1)==(a,b); c=len(list(nx.articulation_points(g))); assert L==(n-max(1,c) if n>2 else 2)
                assert Fe==c-(n-E)+int(k==1)
                assert L+b>=a+E+max(1,k-1)
        assert L+b>=a+M+1; eq+=L+b==a+M+1
    rng=random.Random(38180); large=0
    for t in range(300):
        g=nx.Graph();g.add_node(0)
        for i in range(rng.randint(1,35)):
            v=rng.choice(list(g));C=[v]+list(range(len(g),len(g)+rng.randint(1,6)))
            g.add_edges_from(itertools.combinations(C,2))
        n=len(g); c=len(list(nx.articulation_points(g))); L=n-max(1,c) if n>2 else 2
        for r in rng.sample(list(g),min(n,5)):
            a,b,Fe,k=block_dp(g,r); E=sum(x%2==0 for x in nx.single_source_shortest_path_length(g,r).values())
            assert Fe==c-(n-E)+int(k==1);assert L+b>=a+E+max(1,k-1);large+=1
    G=nx.Graph([(0,1),(0,4),(0,6),(1,4),(2,3),(2,6),(3,7),(4,5)])
    assert exact(G)==(3,7,4,2,3)
    assert sum(x%2==0 for x in nx.single_source_shortest_path_length(G,5).values())==5
    H=nx.Graph([(0,5),(0,7),(1,2),(2,5),(2,8),(3,6),(3,7),(4,6),(5,8),(6,7)])
    assert exact(H)[:3]==(4,7,5)
    sizes=[]
    for i in range(1,len(H)):
        for e in itertools.combinations(H,i):
            e=set(e); cross=nx.Graph();cross.add_nodes_from(H);cross.add_edges_from((u,v) for u,v in H.edges() if (u in e)!=(v in e))
            if nx.is_connected(cross):sizes.append(i)
    assert max(sizes)==6 and max(sum(d%2==0 for d in nx.single_source_shortest_path_length(H,r).values()) for r in H)==5
    print('atlas connected',atlas,'original equality',eq,'block graphs',blocks,'block roots',roots,'ecc<=3 roots',short,'random block roots',large,'PASS')
if __name__=='__main__':main()
