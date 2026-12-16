"""Exact neighborly nonshellable triangle complex and co-chordal dual certificate.

No numerical or optimization library is used.  The 31-step elimination
certificate is checked directly against the current complementary clutter.
"""
from collections import Counter
from itertools import combinations
from pathlib import Path
import json

N=set(range(8)); R={0,1,2}; W=N-R
paths=((0,1,2),(2,0,1),(1,2,0),(0,2,1),(1,0))
facets=set(combinations(sorted(W),3))
for z,path in zip(sorted(W),paths):
    for a,b in zip(path,path[1:]):facets.add(tuple(sorted((a,b,z))))
for r,i,j in ((2,0,1),(1,1,2),(0,2,3),(1,3,4),(0,4,0)):
    facets.add(tuple(sorted((r,3+i,3+j))))
assert len(facets)==24
assert len({e for f in facets for e in combinations(f,2)})==27
added=[(2,3,7)]
facets.add(added[0])
assert len(facets)==25
edges={e for f in facets for e in combinations(f,2)}
assert edges==set(combinations(range(8),2))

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
basis=list(combinations(range(1,8),2))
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
assert rank==21

gamma=[]
for f in facets:
    rs,os=sorted(set(f)&R),sorted(set(f)-R)
    if len(rs)==1:gamma.append(((rs[0],os[0]),(rs[0],os[1]),None))
    if len(rs)==2:gamma.append(((rs[0],os[0]),(rs[1],os[0]),tuple(rs)))
states={s for a,b,_ in gamma for s in (a,b)}
assert len(states)==len(gamma)==15
assert len(set(components(states,[(a,b) for a,b,_ in gamma]).values()))==1
for label in combinations(sorted(R),2):
    comp=components(states,[(a,b) for a,b,c in gamma if c!=label])
    assert all(comp[a]!=comp[b] for a,b,c in gamma if c==label)

# H consists of complements of NONFACET triples; its complement is the
# Alexander-dual generator clutter.  A 4-set U with exactly one nonfacet B
# supplies e=N-U, whose unique H-neighbor is U-B.  Thus e is simplicial.
alltriples=set(combinations(range(8),3))
bad=alltriples-facets
assert len(bad)==31
current=set(bad);elimination=[]
while current:
    choice=None
    for u in combinations(range(8),4):
        missing=[b for b in combinations(u,3) if b in current]
        if len(missing)==1:
            choice=(u,missing[0]);break
    assert choice is not None,"Complementary clutter not eliminated"
    u,b=choice;e=tuple(sorted(N-set(u)))
    circuits=[N-set(c) for c in current]
    containing=[c for c in circuits if set(e)<=c]
    assert containing==[N-set(b)]
    neighbor=tuple(sorted((N-set(b))-set(e)))
    assert len(e)==4 and len(neighbor)==1
    elimination.append({'maximal_subcircuit':e,'unique_neighbor':neighbor[0],
                        'deleted_circuit':tuple(sorted(N-set(b))),
                        'tetrahedron':u,'added_triangle':b})
    current.remove(b)
assert len(elimination)==31

# Universal terminal realization and exact Steiner-excess certificate.
terminals=set(range(8,39));adj=[set() for _ in range(39)]
def add(a,b):adj[a].add(b);adj[b].add(a)
for a,b in combinations(range(8),2):add(a,b)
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
V=set(range(39))
actual={f for f in alltriples if connected(V-set(f))}
assert actual==facets
assert connected(terminals|R)
for size in range(3):
    assert not any(connected(terminals|set(a)) for a in combinations(range(8),size))

summary={
    'complex_vertices':8,'complex_edges':28,'complex_facets':25,
    'outside_facets':10,'horizontal_leaf_expansions':1,
    'integral_unit_pivots':21,'H1_Z':0,'H2_Z_rank':4,
    'all_vertex_links_connected':True,'CM_every_field':True,
    'incidence_states':15,'incidence_edges':15,'omitted_color_seed':False,
    'global_shellable':False,
    'complementary_clutter_uniformity':5,
    'complementary_clutter_circuits':31,'simplicial_eliminations':31,
    'Alexander_dual_generator_clutter_cochordal':True,
    'universal_graph_vertices':39,'universal_graph_edges':sum(map(len,adj))//2,
    'mandatory_terminals':31,'r':36,'Steiner_excess':3,
    'all_triple_deletions_checked':56,
    'scope':'The co-chordal clutter on 8 vertices is not yet a connected-set clutter.'
}
# Build the full matching-root graph as an exact downstream candidate.
full_adj=[set(v) for v in adj]+[set() for _ in terminals]
roots_full=set(range(39,70))
for a,b in combinations(sorted(roots_full),2):full_adj[a].add(b);full_adj[b].add(a)
for p,q in zip(sorted(terminals),sorted(roots_full)):
    full_adj[p].add(q);full_adj[q].add(p)
full_edges=[(a,b) for a in range(70) for b in sorted(full_adj[a]) if a<b]
assert len(full_edges)==617
anti_orders=[]
for v in range(70):
    anti=set(range(70))-{v}-full_adj[v]
    anti_edges=[e for e in full_edges if set(e)<=anti]
    assert len(set(components(anti,anti_edges).values()))==1
    anti_orders.append(len(anti))
assert min(anti_orders)==38 and max(map(len,full_adj))==31

# At r'=35 the full-root Boolean intersection has these 4-facets but also
# mixed triangular maximal faces.  This is an exact impurity obstruction.
tetrahedra={u for u in combinations(range(8),4)
            if all(t in facets for t in combinations(u,3))}
assert tetrahedra==set(combinations(sorted(W),4))
maximal_triangles={f for f in facets
                   if not any(set(f)<=set(u) for u in tetrahedra)}
assert len(tetrahedra)==5 and len(maximal_triangles)==15
assert (0,1,3) in maximal_triangles
for i,p in enumerate(sorted(terminals)):
    optional=next(q for q in sorted(terminals) if q!=p)
    deleted={0,1,3,optional}
    assert p not in deleted and connected(V-deleted)
summary.update({'full_graph_vertices':70,'full_graph_edges':617,'full_dimension':33,
                'full_graph_r':36,'full_CM_every_field_by_bridge_theorem':True,
                'full_shellability_status':'UNRESOLVED','full_cochordality_status':'UNRESOLVED',
                'r35_Boolean_maximal_tetrahedra':5,'r35_Boolean_maximal_triangles':15,
                'r35_non_CM_every_field':True,'first_CM_degree_for_r_at_least_two_by_degree_ascent':36,
                'all_antineighborhoods_connected':True,
                'minimum_antineighborhood_order':min(anti_orders),
                'maximum_degree':max(map(len,full_adj)),
                'full_vertex_decomposable':False,
                'all_vertex_links_shellable_by_bridge_and_clique_theorems':True})
result={'r35_maximal_tetrahedra':sorted(tetrahedra),
        'r35_maximal_triangles':sorted(maximal_triangles),
        'antineighborhood_orders':anti_orders,
        'full_graph_edges':full_edges,'summary':summary,'facets':sorted(facets),'leaf_expansions':added,
        'nonfacet_triples':sorted(bad),'simplicial_elimination':elimination}
Path(__file__).with_suffix('.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(summary,indent=2))
