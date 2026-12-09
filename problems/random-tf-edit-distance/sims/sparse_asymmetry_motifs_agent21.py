"""Exact finite marked-diamond optimization (optional analytic cross-check).
Requires networkx. Every graph is labelled by four classes of three vertices.
Gauge the residues on edges 01,02,12,03 to zero. The remaining residue
vector must be nonzero. Diamond's missing nonconstant edge is 23.
"""
from itertools import product, combinations
import networkx as nx
PAIRS=list(combinations(range(4),2))
BASIS={(0,1),(0,2),(1,2),(0,3)}

def graph(edges, signs, residues, const):
    g=nx.Graph();g.add_nodes_from(range(12))
    for i,j in PAIRS:
        for x,y in product(range(3),repeat=2):
            val=(((x+y)%3==residues[i,j]) ^ signs[i,j]) if (i,j) in edges else const
            if val:g.add_edge(3*i+x,3*j+y)
    return g

def rigid(g,mark):
    for x in g:g.nodes[x]['color']=x//3+1 if (mark>>(x//3))&1 else 0
    gm=nx.algorithms.isomorphism.GraphMatcher(g,g,node_match=lambda a,b:a['color']==b['color'])
    return not any(any(x!=y for x,y in h.items()) for h in gm.isomorphisms_iter())

def census():
    best={'sparse':(999,None),'dense':(999,None)}
    count=0
    for kind in ('diamond','K4'):
        edges=set(PAIRS)-({(2,3)} if kind=='diamond' else set())
        free=sorted(edges-BASIS);elist=sorted(edges)
        for cs in product(range(3),repeat=len(free)):
            if not any(cs):continue
            res={e:0 for e in BASIS};res.update(zip(free,cs))
            for ss in product((False,True),repeat=len(edges)):
                signs=dict(zip(elist,ss))
                for const in range(2 if kind=='diamond' else 1):
                    count+=1;g=graph(edges,signs,res,const); E=g.number_of_edges()
                    for mark in range(16):
                        if not rigid(g,mark):continue
                        k=mark.bit_count()
                        witness=(kind,tuple(sorted(res.items())),tuple(sorted(signs.items())),const,mark,E)
                        for regime,base in [('sparse',E),('dense',66-E)]:
                            if regime=='sparse' and not k:continue
                            if base+k<best[regime][0]:best[regime]=(base+k,witness)
    assert count==640
    assert (best['sparse'][0],best['dense'][0])==(17,29)
    print('normalized motifs:',count,'minima:',best)
    return best
if __name__=='__main__':census()
