"""Exact graph-atlas checks for WOWII 320 and 321. Requires networkx."""
from fractions import Fraction
from collections import Counter
import networkx as nx

def tds_sizes(g):
    vs=list(g)
    pos={v:i for i,v in enumerate(vs)}
    masks=[sum(1<<pos[w] for w in g[v]) for v in vs]
    full=(1<<len(vs))-1
    dom=[0]*(full+1)
    sizes=set()
    for x in range(1,full+1):
        bit=x&-x
        dom[x]=dom[x^bit]|masks[bit.bit_length()-1]
        if dom[x]==full and all(dom[x^(1<<i)]!=full for i in range(len(vs)) if x>>i&1):
            sizes.add(x.bit_count())
    return sizes

def stats(g):
    d=dict(nx.all_pairs_shortest_path_length(g))
    diff=min(sum(row.values()) for row in d.values())-max(sum(k%2==0 for k in row.values()) for row in d.values())
    ratio=Fraction(sum(max(row.values()) for row in d.values()),len(g)*max(sum(row.values()) for row in d.values()))
    return diff,ratio

def main():
    atlas=[g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g)]
    counts=Counter()
    bad=[]
    for g in atlas:
        diff,ratio=stats(g)
        sizes=tds_sizes(g)
        uleaf=any(g.degree(v)==1 and g.degree(next(iter(g[v])))==len(g)-1 for v in g)
        assert (diff==0)==uleaf and diff>=0
        assert (diff==1)==(max(dict(g.degree()).values())==len(g)-1 and min(dict(g.degree()).values())==2)
        original=ratio>=Fraction(1,3)
        stronger=ratio>Fraction(8,25)
        if diff==0 or original or stronger:
            assert len(sizes)==1
        counts["320"]+=diff==0
        counts["321"]+=original
        counts["321strong"]+=stronger
        if len(sizes)>1:
            bad.append((ratio,g))
    assert len(atlas)==995
    assert counts=={"320":53,"321":16,"321strong":16},counts
    assert len(bad)==525
    maxbad=max(r for r,g in bad)
    assert maxbad==Fraction(8,25)
    extremals=[g for r,g in bad if r==maxbad]
    assert len(extremals)==1 and nx.is_isomorphic(extremals[0],nx.path_graph(5))
    g=nx.windmill_graph(2,3)
    assert stats(g)[0]==1 and tds_sizes(g)=={2,4}
    print(len(atlas),counts,"non-WTD:",len(bad),"sharp ratio:",maxbad,"PASS")
if __name__=="__main__":
    main()
