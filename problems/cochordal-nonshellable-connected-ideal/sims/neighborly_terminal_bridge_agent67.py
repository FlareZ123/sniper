"""Exact neighborly nonshellable triangle complex and co-chordal dual certificate.

No numerical or optimization library is used.  The 136-step elimination
certificate is checked directly against the current complementary clutter.
"""
from collections import Counter
from itertools import combinations
from pathlib import Path
import json

N=set(range(13)); R={0,1,2}; W=N-R
walk=(0,1,2,0,1,2,0,2,1)
facets=set(combinations(sorted(W),3))
for i,r in enumerate(walk):
    z,z1=3+i,3+(i+1)%9
    facets.add(tuple(sorted((r,z,z1))))
    facets.add(tuple(sorted((r,walk[(i+1)%9],z1))))
added=[]
for r in sorted(R):
    anchor=3+r
    for z in sorted(W):
        if not any(r in f and z in f for f in facets):
            f=tuple(sorted((r,z,anchor)))
            assert f not in facets
            facets.add(f);added.append(f)
assert len(added)==12 and len(facets)==150
edges={e for f in facets for e in combinations(f,2)}
assert edges==set(combinations(range(13),2))

def components(vertices,edges):
    adj={v:set() for v in vertices}
    for a,b in edges:adj[a].add(b);adj[b].add(a)
    comp={}
    for v in adj:
        if v in comp:continue
        ident=len(set(comp.values()));stack=[v];comp[v]=ident
        while stack:
            a=stack.pop()
            for b in adj[a]:
                if b not in comp:comp[b]=ident;stack.append(b)
    return comp

for v in N:
    le={tuple(u for u in f if u!=v) for f in facets if v in f}
    lv={u for e in le for u in e}
    assert len(set(components(lv,le).values()))==1

# Integral cycle coordinates relative to the star rooted at vertex zero.
basis=list(combinations(range(1,13),2))
ix={e:i for i,e in enumerate(basis)}
matrix=[[0]*len(facets) for _ in basis]
for j,(a,b,c) in enumerate(sorted(facets)):
    for e,sgn in [((b,c),1),((a,c),-1),((a,b),1)]:
        if e in ix:matrix[ix[e]][j]=sgn
for k in range(len(basis)):
    pivot=next(((i,j) for i in range(k,len(basis))
                for j in range(k,len(facets)) if abs(matrix[i][j])==1),None)
    assert pivot is not None
    i,j=pivot;matrix[k],matrix[i]=matrix[i],matrix[k]
    for row in matrix:row[k],row[j]=row[j],row[k]
    if matrix[k][k]<0:matrix[k]=[-x for x in matrix[k]]
    for i in range(k+1,len(basis)):
        c=matrix[i][k]
        if c:
            for j in range(k,len(facets)):matrix[i][j]-=c*matrix[k][j]
rank=len(basis)
assert rank==66

gamma=[]
for f in facets:
    rs,os=sorted(set(f)&R),sorted(set(f)-R)
    if len(rs)==1:gamma.append(((rs[0],os[0]),(rs[0],os[1]),None))
    if len(rs)==2:gamma.append(((rs[0],os[0]),(rs[1],os[0]),tuple(rs)))
states={s for a,b,_ in gamma for s in (a,b)}
assert len(states)==len(gamma)==30
assert len(set(components(states,[(a,b) for a,b,_ in gamma]).values()))==1
for label in combinations(sorted(R),2):
    comp=components(states,[(a,b) for a,b,c in gamma if c!=label])
    assert all(comp[a]!=comp[b] for a,b,c in gamma if c==label)

# H consists of complements of NONFACET triples; its complement is the
# Alexander-dual generator clutter.  A 4-set U with exactly one nonfacet B
# supplies e=N-U, whose unique H-neighbor is U-B.  Thus e is simplicial.
alltriples=set(combinations(range(13),3))
bad=alltriples-facets
assert len(bad)==136
current=set(bad);elimination=[]
while current:
    choice=None
    for u in combinations(range(13),4):
        missing=[b for b in combinations(u,3) if b in current]
        if len(missing)==1:
            choice=(u,missing[0]);break
    assert choice is not None,"Complementary clutter not eliminated"
    u,b=choice;e=tuple(sorted(N-set(u)))
    circuits=[N-set(c) for c in current]
    containing=[c for c in circuits if set(e)<=c]
    assert containing==[N-set(b)]
    neighbor=tuple(sorted((N-set(b))-set(e)))
    assert len(e)==9 and len(neighbor)==1
    elimination.append({'maximal_subcircuit':e,'unique_neighbor':neighbor[0],
                        'deleted_circuit':tuple(sorted(N-set(b))),
                        'tetrahedron':u,'added_triangle':b})
    current.remove(b)
assert len(elimination)==136

# Universal terminal realization and exact Steiner-excess certificate.
terminals=set(range(13,149));adj=[set() for _ in range(149)]
def add(a,b):adj[a].add(b);adj[b].add(a)
for a,b in combinations(range(13),2):add(a,b)
for p,b in zip(sorted(terminals),sorted(bad)):
    for v in b:add(p,v)
def connected(vertices):
    vertices=set(vertices)
    if not vertices:return False
    seen={next(iter(vertices))};stack=list(seen)
    while stack:
        a=stack.pop()
        for b in (adj[a]&vertices)-seen:seen.add(b);stack.append(b)
    return seen==vertices
V=set(range(149))
actual={f for f in alltriples if connected(V-set(f))}
assert actual==facets
assert connected(terminals|R)
for size in range(3):
    assert not any(connected(terminals|set(a)) for a in combinations(range(13),size))

summary={
    'complex_vertices':13,'complex_edges':78,'complex_facets':150,
    'outside_facets':120,'horizontal_leaf_expansions':12,
    'integral_unit_pivots':66,'H1_Z':0,'H2_Z_rank':84,
    'all_vertex_links_connected':True,'CM_every_field':True,
    'incidence_states':30,'incidence_edges':30,'omitted_color_seed':False,
    'global_shellable':False,
    'complementary_clutter_uniformity':10,
    'complementary_clutter_circuits':136,'simplicial_eliminations':136,
    'Alexander_dual_generator_clutter_cochordal':True,
    'universal_graph_vertices':149,'universal_graph_edges':sum(map(len,adj))//2,
    'mandatory_terminals':136,'r':146,'Steiner_excess':3,
    'all_triple_deletions_checked':286,
    'scope':'The co-chordal clutter on 13 vertices is not yet a connected-set clutter.'
}
result={'summary':summary,'facets':sorted(facets),'leaf_expansions':added,
        'nonfacet_triples':sorted(bad),'simplicial_elimination':elimination}
Path(__file__).with_suffix('.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(summary,indent=2))
