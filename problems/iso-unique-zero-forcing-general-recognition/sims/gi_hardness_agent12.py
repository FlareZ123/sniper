"""Finite regression for the GI-hardness gadget; requires NetworkX.
The proof rules out every smaller seed set; finite checks examine all candidates
at the claimed bound modulo independently swappable leaf pairs.
"""
import itertools
import networkx as nx

def gadget(a,b):
    g=nx.Graph(); g.add_edges_from([(('p',1),('p',2)),(('p',2),('p',3))]); supports=[]
    for tag,h,ends in [('A',a,(1,2)),('B',b,(2,3))]:
        g.add_edges_from(((tag,u),(tag,v)) for u,v in h.edges)
        for v in h:
            s=(tag,v); supports.append(s)
            g.add_edges_from([(s,('p',i)) for i in ends])
            g.add_edges_from([(s,('leaf',tag,v,i)) for i in (0,1)])
    base={('leaf',tag,v,0) for tag,v in supports}
    return g,base

def closure(g,s):
    s=set(s)
    while True:
        q={next(iter(w)) for u in s if len(w:=set(g[u])-s)==1}
        if not q:return s
        s.update(q)

def check(a,b):
    g,base=gadget(a,b)
    assert len(closure(g,base))<len(g)
    wins={v for v in g if v not in base and len(closure(g,base|{v}))==len(g)}
    assert wins=={('p',1),('p',3)}, (a.edges,b.edges,wins)
    aa=g.copy();bb=g.copy()
    nx.set_node_attributes(aa,{v:int(v in base|{('p',1)}) for v in aa},'seed')
    nx.set_node_attributes(bb,{v:int(v in base|{('p',3)}) for v in bb},'seed')
    assert nx.is_isomorphic(aa,bb,node_match=lambda x,y:x['seed']==y['seed'])==nx.is_isomorphic(a,b)
    assert nx.diameter(g)==4
    if nx.is_chordal(a) and nx.is_chordal(b):assert nx.is_chordal(g)

def split_encode(h):
    g=nx.Graph();v=[('v',u) for u in h];g.add_nodes_from(v);g.add_edges_from(itertools.combinations(v,2))
    for i,(u,w) in enumerate(h.edges):g.add_edges_from([(('e',i),('v',u)),(('e',i),('v',w))])
    return g

if __name__=='__main__':
    atlas=[g for g in nx.graph_atlas_g() if 1<=len(g)<=5]; n=0
    for a,b in itertools.combinations_with_replacement(atlas,2):
        check(a,b);n+=1
    print('atlas gadget pairs:',n)
    atlas4=[g for g in atlas if len(g)==4]
    for a,b in itertools.combinations_with_replacement(atlas4,2):
        sa,sb=split_encode(a),split_encode(b)
        assert nx.is_isomorphic(sa,sb)==nx.is_isomorphic(a,b)
        check(sa,sb)
    print('split-encoded order-4 pairs:',len(atlas4)*(len(atlas4)+1)//2)
