"""Finite diagnostics for the interior-switch pivot lemma. Python 3, NetworkX.
The manuscript proves the unbounded theorem; these are finite independent checks.
"""
from itertools import product, combinations
from random import Random
import networkx as nx

rng = Random(2401548)

def chain(word, twists=None):
    g=nx.Graph(); cells=[]; last=None
    for i,c in enumerate(word):
        n=len(g); l=(n,n+1); r=l if c=='R' else (n+2,n+3)
        g.add_edges_from([l] if c=='R' else product(l,r))
        if last is not None:
            if twists and twists[i-1]: last=last[::-1]
            g.add_edges_from(zip(last,l))
        cells.append((c,l,r)); last=r
    return g,cells

def check_pivot(word,twists):
    g,cells=chain(word,twists); corners=cells[0][1]+cells[-1][2]
    assert len(set(corners))==4
    count=0
    for j in range(1,len(cells)-1):
        if cells[j][0]!='S': continue
        pivot=set(cells[j][1]+cells[j][2]); nodes=set(g)
        for h in range(3):
            for d in combinations(g,h):
                d=set(d); p=pivot-d
                c=nx.node_connected_component(g.subgraph(nodes-d),next(iter(p)))
                assert p<=c, (word,j,d,p,c)
                assert sum(x not in c for x in corners)<=h,(word,j,d,c)
                count+=1
    return count

def pole(words):
    g=nx.Graph();g.add_nodes_from((0,1));ports=[];seams=[]
    for word in words:
        end=(0,1); pref=set(); rows=[]
        if word:
            h,cells=chain(word,[rng.randrange(2) for _ in range(len(word)-1)])
            off=len(g); h=nx.relabel_nodes(h,lambda x:x+off)
            g.add_edges_from(h.edges())
            g.add_edges_from(zip(end,[x+off for x in cells[0][1]])); end=tuple(x+off for x in cells[-1][2]);
            rows=[set(x+off for x in set(l+r)) for _,l,r in cells]
        p=len(g);g.add_edges_from((p,v) for v in end);ports.append(p)
        pref={p};seams.append(frozenset(pref))
        for X in reversed(rows):
            pref=pref|X;seams.append(frozenset(pref))
    return g,ports,set(seams)

def check_local(g,ports,expected):
    assert nx.edge_connectivity(g)==2
    comp=g.copy();comp.add_edges_from((len(g),p) for p in ports)
    assert nx.edge_connectivity(comp)==3
    assert all(d==(2 if v in ports else 3) for v,d in g.degree())
    found=set();count=0
    for e,f in combinations(g.edges(),2):
        q=g.copy();q.remove_edges_from([e,f]);cs=list(nx.connected_components(q))
        if len(cs)>1:
            assert len(cs)==2
            s=next(c for c in cs if len(set(ports)&c)==1)
            found.add(frozenset(s));count+=1
    assert found==expected and count==len(expected),(found,expected)
    return count

def exact_directed(G,A,k):
    """All cheap cuts, all size-(k-1) deletion components, exact CSP."""
    n=len(G);full=(1<<n)-1;am=sum(1<<v for v in A)
    nbr=[sum(1<<v for v in G[u]) for u in range(n)]
    w=[[(v,G.number_of_edges(u,v)) for v in G[u]] for u in range(n)]
    cheap=[];prev=cut=0
    for i in range(1,1<<(n-1)):
        m=i^(i>>1);v=(m^prev).bit_length()-1
        cut+=sum(c if not (prev>>u&1) else -c for u,c in w[v])*(1 if m>>v&1 else -1)
        if cut<k:cheap.append(m)
        prev=m
    cache={}
    def sig(c):
        if c not in cache:
            l=r=0
            for i,m in enumerate(cheap):
                if c&m==c:l|=1<<i
                if c&m==0:r|=1<<i
            cache[c]=(l,r)
        return cache[c]
    domains=set()
    for d in combinations(range(n),k-1):
        rem=full^sum(1<<v for v in d);out=set()
        while rem:
            c=0;front=rem&-rem
            while front:
                b=front&-front;front^=b
                if c&b:continue
                c|=b;front|=nbr[b.bit_length()-1]&rem&~c
            rem^=c
            if c&am:out.add(sig(c))
        if not out:return False
        domains.add(tuple(sorted(out)))
    domains=sorted(domains,key=len);seen=set()
    def dfs(l,r):
        if (l,r) in seen:return False
        while True:
            best=None;change=False
            for dom in domains:
                opts=[(a,b) for a,b in dom if not(a&r or b&l)]
                if not opts:return False
                if any(not(a&~l or b&~r) for a,b in opts):continue
                if len(opts)==1:
                    a,b=opts[0];l|=a;r|=b;change=True;break
                if best is None or len(opts)<len(best):best=opts
            if not change:break
        if best is None:return True
        seen.add((l,r))
        return any(dfs(l|a,r|b) for a,b in best)
    return dfs(0,0)

def join(b,ports,a,anchors):
    g=nx.disjoint_union(nx.MultiGraph(b),a);s=set(range(len(b),len(g)))
    g.add_edges_from((p,len(b)+v) for p,v in zip(ports,anchors))
    return g,s

def main():
    tests=words=cuts=contexts=yes=0
    for m in range(3,8):
        for row in product('RS',repeat=m):
            if 'S' not in row[1:-1]:continue
            word=''.join(row);words+=1
            tests+=check_pivot(word,[rng.randrange(2) for _ in range(m-1)])
    for _ in range(20):
        old=[''.join(rng.choice('RS') for _ in range(rng.randrange(1,6))) for i in range(3)]
        new=['RSR' if 'S' in w[1:-1] else w for w in old]
        for w in (old,new):
            cuts+=check_local(*pole(w))
    for i in range(10):
        k=4+i%2; a=nx.MultiGraph();a.add_nodes_from(range(k))
        for v in range(k):
            a.add_edge(v,(v+1)%k)
        for u,v in combinations(range(k),2):
            if i%4==0:
                for _ in range(k):a.add_edge(u,v)
            elif rng.random()<0.3:a.add_edge(u,v)
        anchors=rng.sample(range(k),3) if i%3 else [rng.randrange(k) for _ in range(3)]
        word=('SSR','RSS','RSRR','RRSR','SSS')[i%5]
        # SSS + k=5 gives 22 vertices; exact Gray enumeration is still finite.
        old,p,_=pole([word,'','']);new,q,_=pole(['RSR','',''])
        g,s=join(old,p,a,anchors);h,t=join(new,q,a,anchors)
        x=exact_directed(g,s,k);y=exact_directed(h,t,k)
        assert x==y,(word,i,k,x,y)
        contexts+=1;yes+=int(x)
    print('PASS: words, pivot/deletion checks, local cut-two cases, exact contexts, YES, NO:',words,tests,cuts,contexts,yes,contexts-yes)

if __name__=='__main__':main()
