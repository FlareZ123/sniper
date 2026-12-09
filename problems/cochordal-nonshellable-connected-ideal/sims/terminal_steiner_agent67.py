"""Exact standard-library certificate for the sharp terminal-Steiner example."""
from itertools import combinations
import json

facets={tuple(map(int,s)) for s in
        ('012','013','024','035','045','125','134','145','234','235')}
free=set(range(6))
triples=list(combinations(range(6),3))
bad=[t for t in triples if t not in facets]
terminals=set(range(6,6+len(bad)))
adj=[set() for _ in range(6+len(bad))]
def edge(a,b):adj[a].add(b);adj[b].add(a)
for a,b in combinations(range(6),2):edge(a,b)
for terminal,b in zip(sorted(terminals),bad):
    for v in b:edge(terminal,v)
def connected(vertices,graph):
    vertices=set(vertices)
    if not vertices:return False
    seen={next(iter(vertices))};stack=list(seen)
    while stack:
        v=stack.pop()
        for w in (graph[v]&vertices)-seen:seen.add(w);stack.append(w)
    return seen==vertices
allvertices=set(range(len(adj)))
actual={f for f in triples if connected(allvertices-set(f),adj)}
assert actual==facets

edges=list(combinations(range(6),2))
assert all(sum(set(e)<=set(f) for f in facets)==2 for e in edges)
for v in free:
    link=[set() for _ in range(6)]
    for f in facets:
        if v in f:
            a,b=sorted(set(f)-{v});link[a].add(b);link[b].add(a)
    assert all(len(link[w])==2 for w in free-{v})
    assert connected(free-{v},link)

# Fundamental cycles relative to the star 0i are indexed by edges within 1..5.
basis=list(combinations(range(1,6),2))
index={e:i for i,e in enumerate(basis)}
matrix=[[0]*len(facets) for _ in basis]
for j,(a,b,c) in enumerate(sorted(facets)):
    for e,sgn in [((b,c),1),((a,c),-1),((a,b),1)]:
        if e in index:matrix[index[e]][j]=sgn
def determinant(a):
    a=[row[:] for row in a];sign=1;last=1;n=len(a)
    for k in range(n-1):
        if not a[k][k]:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        pivot=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                numerator=a[i][j]*pivot-a[i][k]*a[k][j]
                assert numerator%last==0
                a[i][j]=numerator//last
            a[i][k]=0
        last=pivot
    return sign*a[-1][-1]
det=determinant(matrix)
assert abs(det)==2

counts=[];witness=None
for size in range(7):
    good=[]
    for a in combinations(range(6),size):
        if connected(terminals|set(a),adj):good.append(a)
    counts.append(len(good))
    if good and witness is None:witness=good[0]
assert counts[:3]==[0,0,0] and len(witness)==3
assert connected(terminals|{3,4,5},adj)
assert (3,4,5) not in facets
print(json.dumps({
 'graph_vertices':len(adj),'graph_edges':sum(map(len,adj))//2,
 'terminals':len(terminals),'r':len(adj)-3,'facets':len(facets),
 'triple_deletions_checked':len(triples),'all_edge_degrees':2,
 'all_vertex_links':'five-cycles','cycle_boundary_determinant':det,
 'connector_counts_by_size':counts,'minimum_steiner_excess':len(witness),
 'connector_example':[3,4,5],'exact_realization':'PASS'},indent=2))

# An all-field sharp example: complete the outside block of a degree-one
# mapping-cylinder construction, without adding any root-containing facet.
roots={0,1,2}
walk=(0,1,2,0,1,2,0,2,1)
outside=set(range(3,13))
allfield=set(combinations(sorted(outside),3))
for i,root in enumerate(walk):
    z,z1=3+i,3+(i+1)%9
    allfield.add(tuple(sorted((root,z,z1))))
    allfield.add(tuple(sorted((root,walk[(i+1)%9],z1))))
assert len(allfield)==138
allfield_edges=sorted({e for f in allfield for e in combinations(f,2)})
assert len(allfield_edges)==66
for v in range(13):
    link=[set() for _ in range(13)]
    for f in allfield:
        if v in f:
            a,b=sorted(set(f)-{v});link[a].add(b);link[b].add(a)
    lv={w for w in range(13) if link[w]}
    assert connected(lv,link)

# Delete spanning-tree coordinates from oriented triangle boundaries.  Each
# remaining row is the coefficient of an integral fundamental graph cycle.
tree={tuple(sorted((12,v))) for v in range(3,12)}
tree.update((root,3+root) for root in range(3))
assert len(tree)==12 and tree<=set(allfield_edges)
basis=[e for e in allfield_edges if e not in tree]
index={e:i for i,e in enumerate(basis)}
matrix=[[0]*len(allfield) for _ in basis]
for j,(a,b,c) in enumerate(sorted(allfield)):
    for e,sgn in [((b,c),1),((a,c),-1),((a,b),1)]:
        if e in index:matrix[index[e]][j]=sgn
def unit_pivots(matrix):
    """Integer unimodular elimination; every accepted pivot is +1 or -1."""
    a=[row[:] for row in matrix]
    rows,cols=len(a),len(a[0])
    for k in range(min(rows,cols)):
        pivot=next(((i,j) for i in range(k,rows) for j in range(k,cols)
                    if abs(a[i][j])==1),None)
        if pivot is None:return k
        i,j=pivot
        a[k],a[i]=a[i],a[k]
        for row in a:row[k],row[j]=row[j],row[k]
        if a[k][k]==-1:a[k]=[-x for x in a[k]]
        for i in range(k+1,rows):
            c=a[i][k]
            if c:
                for j in range(k,cols):a[i][j]-=c*a[k][j]
        # Column subtraction clears the rest of pivot row and changes no
        # entry in the remaining submatrix, so it need not be materialized.
    return min(rows,cols)
rank=unit_pivots(matrix)
assert rank==len(basis)==54

# The incidence graph is an 18-cycle.  Removing any one root-pair label
# disconnects the endpoints of EVERY removed edge: there is no shelling seed.
gamma=[]
for f in allfield:
    rs,os=sorted(set(f)&roots),sorted(set(f)-roots)
    if len(rs)==1:gamma.append(((rs[0],os[0]),(rs[0],os[1]),None))
    if len(rs)==2:gamma.append(((rs[0],os[0]),(rs[1],os[0]),tuple(rs)))
states={s for u,v,_ in gamma for s in (u,v)}
assert len(states)==len(gamma)==18
assert all(sum(s in (u,v) for u,v,_ in gamma)==2 for s in states)
omitted={}
for label in combinations(sorted(roots),2):
    adjacency={s:set() for s in states}
    for u,v,color in gamma:
        if color!=label:adjacency[u].add(v);adjacency[v].add(u)
    comp={}
    for state in states:
        if state in comp:continue
        ident=len(set(comp.values()));stack=[state];comp[state]=ident
        while stack:
            u=stack.pop()
            for v in adjacency[u]:
                if v not in comp:comp[v]=ident;stack.append(v)
    assert all(comp[u]!=comp[v] for u,v,color in gamma if color==label)
    omitted[str(label)]=len(set(comp.values()))

# Universal realization, checked directly on all 286 possible deletions.
triples=list(combinations(range(13),3))
bad=[f for f in triples if f not in allfield]
terminals=set(range(13,13+len(bad)))
adj=[set() for _ in range(13+len(bad))]
for a,b in combinations(range(13),2):edge(a,b)
for terminal,b in zip(sorted(terminals),bad):
    for v in b:edge(terminal,v)
vertices=set(range(len(adj)))
actual={f for f in triples if connected(vertices-set(f),adj)}
assert actual==allfield
assert all(set(f)&roots for f in bad)
assert connected(terminals|roots,adj)
connector_counts=[]
for size in range(3):
    connector_counts.append(sum(connected(terminals|set(a),adj)
                                for a in combinations(range(13),size)))
assert connector_counts==[0,0,0]
assert len(adj)==161 and len(terminals)==148
assert sum(map(len,adj))//2==522
print(json.dumps({
 'example':'all_field_excess_three',
 'complex_vertices':13,'complex_edges':len(allfield_edges),
 'complex_facets':len(allfield),'root_free_facets':120,
 'integral_unit_pivots':rank,'H1_Z':0,'H2_Z_rank':len(allfield)-rank,
 'all_vertex_links_connected':True,'CM_over_every_field':True,
 'incidence_states':len(states),'incidence_edges':len(gamma),
 'components_after_each_label_deletion':omitted,'omitted_color_seed':False,
 'graph_vertices':len(adj),'graph_edges':sum(map(len,adj))//2,
 'terminals':len(terminals),'r':len(adj)-3,
 'triple_deletions_checked':len(triples),'minimum_steiner_excess':3,
 'connector_example':sorted(roots),'connectors_of_size_zero_one_two':connector_counts,
 'exact_realization':'PASS'},indent=2))
