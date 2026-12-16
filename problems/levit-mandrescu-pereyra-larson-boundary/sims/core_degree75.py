import networkx as nx
from itertools import combinations

def gadget4(d):
    assert d>=3
    G=nx.Graph()
    G.add_nodes_from([('p',1),('p',d)])
    for i in range(1,d):
        a,b=('a',i),('b',i);G.add_edge(a,b)
        for j in (i,i+1):
            if j in (1,d):G.add_edges_from([(a,('p',j)),(b,('p',j))])
            else:G.add_edges_from([(a,('A',j)),(b,('C',j))])
    for i in range(2,d):
        A,B,C,u,w,s=[(x,i) for x in ('A','B','C','u','w','s')]
        G.add_edges_from([(A,u),(A,w),(B,u),(B,w),(u,w),(B,s),(C,s)])
    return G

def gadget3(d):
    G=gadget4(d)
    H=nx.Graph()
    def rep(v,neighbor):
        x,i=v;y,j=neighbor
        if x=='A':return ('Ap' if y=='u' or (y=='a' and j==i-1) else 'Ar',i)
        if x=='B':return ('Bp' if y in ('u','s') else 'Br',i)
        return v
    for u,v in G.edges():H.add_edge(rep(u,v),rep(v,u))
    for i in range(2,d):
        H.add_edges_from([(('Ap',i),('Aq',i)),(('Ar',i),('Aq',i)),(('Bp',i),('Bq',i)),(('Br',i),('Bq',i))])
    return H

def strict_test(G):
    # all nonempty sets, not just independent; maximum difference via forced source-side flow
    V=list(G);N=len(V);L=lambda x:('L',x);R=lambda x:('R',x)
    base=nx.DiGraph();base.add_nodes_from(['s','t'])
    for v in V:base.add_edge('s',L(v),capacity=1);base.add_edge(R(v),'t',capacity=1)
    for u,v in G.edges():
        base.add_edge(L(u),R(v),capacity=N+2);base.add_edge(L(v),R(u),capacity=N+2)
    for v in V:
        base['s'][L(v)]['capacity']=N+2
        cut,(S,T)=nx.minimum_cut(base,'s','t')
        base['s'][L(v)]['capacity']=1
        if cut<=N:
            X={x for x in V if L(x) in S}
            # Non-independent X may have 0 delta while strict independent expansion holds, e.g., X=V!
            # force R(v) sink-side as well to extract independent X minus N(X) with v.
            base.add_edge(R(v),'t',capacity=N+2)
            base['s'][L(v)]['capacity']=N+2
            cut,(S,T)=nx.minimum_cut(base,'s','t')
            base['s'][L(v)]['capacity']=1;base[R(v)]['t']['capacity']=1
            if cut<=N:
                X={x for x in V if L(x) in S}
                I=X-set().union(*(set(G.neighbors(x)) for x in X))
                assert v in I
                return False,I
    return True,None

def reduce3(G):
    H=nx.Graph();portmap={};base=0;portverts={}
    for v in G:
        d=max(3,G.degree(v));base+=5*d-9
        g=gadget3(d)
        H.add_nodes_from((v,*x) for x in g)
        H.add_edges_from(((v,*x),(v,*y)) for x,y in g.edges)
        portverts[v]={(v,'p',1),(v,'p',d)}|{(v,x,i) for i in range(2,d) for x in ('Ap','Ar','Bp','Br','C')}
        for i,u in enumerate(G.neighbors(v),1):
            portmap[v,u]=(v,'p' if i in (1,d) else 'Br',i)
    H.add_edges_from((portmap[v,u],portmap[u,v]) for v,u in G.edges)
    return H,base,portverts

def cubic_complete(G):
    H=G.copy();caps={};k=0
    for v in list(G):
        for _ in range(3-G.degree(v)):
            r,a,b,c,d=[('cap',k,i) for i in range(5)]
            # a,b endpoints of subdivided edge; c,d the other original vertices.
            H.add_edges_from([(r,a),(r,b),(a,c),(a,d),(b,c),(b,d),(c,d),(v,r)])
            caps[k]=(v,a,b);k+=1
    assert all(H.degree(v)==3 for v in H)
    return H,2*k,caps

def exact_alpha_core(G):
    from functools import lru_cache
    vertices=list(G);ix={v:i for i,v in enumerate(vertices)}
    adj=[sum(1<<ix[w] for w in G[v]) for v in vertices]
    @lru_cache(maxsize=1_000_000)
    def alpha(mask):
        if not mask:return 0
        vs=[];m=mask
        while m:
            bit=m&-m;m^=bit;v=bit.bit_length()-1
            deg=(adj[v]&mask).bit_count()
            if deg<=1:return 1+alpha(mask&~(bit|adj[v]))
            vs.append((deg,v))
        # Split connected components, which drastically helps these block graphs.
        first=mask&-mask;comp=first;todo=first
        while todo:
            bit=todo&-todo;todo^=bit;v=bit.bit_length()-1
            new=adj[v]&mask&~comp;comp|=new;todo|=new
        if comp!=mask:return alpha(comp)+alpha(mask^comp)
        # Prefer an articulation so attached caps and other small blocks separate.
        disc={};low={};cuts=[]
        def dfs(u,parent):
            disc[u]=low[u]=len(disc);children=0
            mm=adj[u]&mask
            while mm:
                bb=mm&-mm;mm^=bb;w=bb.bit_length()-1
                if w==parent:continue
                if w in disc:low[u]=min(low[u],disc[w]);continue
                children+=1;dfs(w,u);low[u]=min(low[u],low[w])
                if parent is not None and low[w]>=disc[u]:cuts.append(u)
            if parent is None and children>1:cuts.append(u)
        dfs(first.bit_length()-1,None)
        v=cuts[-1] if cuts else max(vs)[1];bit=1<<v
        return max(alpha(mask^bit),1+alpha(mask&~(bit|adj[v])))
    full=(1<<len(vertices))-1;a=alpha(full)
    core={v for i,v in enumerate(vertices) if alpha(full^(1<<i))<a}
    return a,core

def tests():
    import random,time
    start=time.monotonic();cases=[G for G in nx.graph_atlas_g() if len(G)<=4]
    cases += [G for G in nx.graph_atlas_g() if len(G)==5 and G.number_of_edges()<=3]
    # Check every small graph, including both core-empty and nonempty instances.
    for k,G in enumerate(cases):
        a,core=exact_alpha_core(G)
        H,base,p=reduce3(G)
        assert max(dict(H.degree()).values(),default=0)<=3
        b,c=exact_alpha_core(H)
        pred=set().union(*(p[v] for v in core))
        assert (b,c)==(a+base,pred),(G.edges,a,core,b,c,pred)
        C,extra,caps=cubic_complete(H)
        b2,c2=exact_alpha_core(C)
        expected=c|{x for v,a1,b1 in caps.values() if v in c for x in (a1,b1)}
        assert (b2,c2)==(b+extra,expected),(G.edges,b2,c2,expected)
        if (k+1)%10==0:print('checked',k+1,'elapsed',round(time.monotonic()-start,2),flush=True)
    print('passed',len(cases),'exact alpha/core comparisons (subcubic and cubic)',flush=True)
    for d in range(3,9):
        g=gadget3(d);assert strict_test(g)==(True,None)
    print('passed exact flow strict-expansion checks for gadget d=3..8')

if __name__=='__main__':tests()
