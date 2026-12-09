#!/usr/bin/env python3
"""Exact cubic synchronization certificate and explicit regularization.

Python standard library only. Arithmetic is integral, and all 3^8 boundary
assignments are checked. The construction itself is justified in the proof.
"""
from collections import deque
from itertools import product
import json

EDGES = [[0,1],[0,2],[0,3],[1,4],[1,5],[2,6],[2,7],[3,8],[3,9],[4,10],[4,11],[5,12],[5,13],[14,22],[15,25],[16,26],[17,23],[18,24],[19,29],[21,28],[14,23],[15,28],[16,24],[17,26],[18,29],[19,27],[20,22],[21,25],[14,26],[15,24],[16,28],[20,23],[21,27],[6,29],[7,25],[8,22],[9,27],[10,19],[11,20],[12,18],[13,17]]
RESPONSE = [[220,268,396,140,-196,60,156,-68],[104,-104,-8,-200,280,472,56,376],[-342,-390,-30,226,74,-182,-278,-54],[18,226,-358,-166,-158,-350,66,-254],[-26,-218,-242,-194,-314,-362,230,150],[-298,54,-146,254,230,-170,-442,-458],[-491,613,-103,-135,-299,221,-11,205],[613,-491,-263,-231,421,-99,133,-83],[-103,-263,-771,733,633,-383,-215,369],[-135,-231,733,-707,-279,673,-7,-47],[-299,421,633,-279,-683,717,-283,-227],[221,-99,-383,673,717,-827,-3,-299],[-11,133,-215,-7,-283,-3,-203,589],[205,-83,369,-47,-227,-299,589,-507],[213,-91,-7,313,245,-563,293,-403],[-35,157,-63,-111,253,-187,-291,277],[-119,-247,-19,13,-311,145,377,161],[93,29,-223,-207,-3,469,-147,-11],[309,-187,361,-247,53,173,-331,-131],[325,-203,-391,473,21,-355,53,77],[-195,317,625,-479,-403,213,-227,149],[-307,429,33,337,-179,5,13,-331],[85,37,153,-567,-475,733,149,-115],[-111,-255,-395,373,161,-119,81,265],[-155,277,-279,345,5,-131,245,-307],[-271,-95,293,5,-495,281,145,137],[-187,309,249,-119,69,-51,-523,253],[117,5,-375,-103,437,-323,-59,301],[461,-339,49,-239,237,37,-99,-107],[-143,-223,133,-91,225,-39,289,-151]]
PORTS = list(range(6,14))
LEFT = {0,4,5,6,7,8,9,14,15,16,17,18,19,20,21}
Q = [1,1,-1,-1,-1,-1]+[0]*24
COEFFICIENTS = [-491,613,-103,-135,-299,221,-11,205]
SCALE = 976

def bareiss(matrix):
    a=[row[:] for row in matrix]
    previous=1
    sign=1
    for k in range(len(a)-1):
        pivot=next((i for i in range(k,len(a)) if a[i][k]),None)
        if pivot is None:
            return 0
        if pivot!=k:
            a[k],a[pivot]=a[pivot],a[k]
            sign=-sign
        current=a[k][k]
        for i in range(k+1,len(a)):
            for j in range(k+1,len(a)):
                numerator=a[i][j]*current-a[i][k]*a[k][j]
                assert numerator%previous==0
                a[i][j]=numerator//previous
            a[i][k]=0
        previous=current
    return sign*a[-1][-1]

def adjacency(n,edges):
    a=[set() for _ in range(n)]
    for u,v in edges:
        assert 0<=u<n and 0<=v<n and u!=v and v not in a[u]
        a[u].add(v)
        a[v].add(u)
    return a

def connected(adj):
    seen={0}
    todo=deque([0])
    while todo:
        for v in adj[todo.popleft()]:
            if v not in seen:
                seen.add(v)
                todo.append(v)
    return len(seen)==len(adj)

def is_bdf(adj,labels):
    return (len(labels)==len(adj) and all(x in (-1,0,1) for x in labels)
            and all(labels[v]+sum(labels[w] for w in adj[v])==0 for v in range(len(adj))))

def regularize(n,edges,colors):
    """Return (new_edges,new_colors,gadget_records); each record is (old_v,start)."""
    adj=adjacency(n,edges)
    assert connected(adj) and len(colors)==n and set(colors)<={0,1}
    assert all(len(a)<=3 for a in adj)
    assert all(colors[u]!=colors[v] for u,v in edges)
    if all(len(a)==3 for a in adj):
        return list(edges),list(colors),None
    new_edges=[(u+r*n,v+r*n) for r in range(8) for u,v in edges]
    new_colors=[colors[v]^int(r>=4) for r in range(8) for v in range(n)]
    records=[]
    for v in range(n):
        for _ in range(3-len(adj[v])):
            start=len(new_colors)
            new_edges.extend((start+a,start+b) for a,b in EDGES)
            new_colors.extend(0 if a in LEFT else 1 for a in range(30))
            external_left=[r*n+v for r in range(8) if new_colors[r*n+v]==0]
            external_right=[r*n+v for r in range(8) if new_colors[r*n+v]==1]
            assert len(external_left)==len(external_right)==4
            new_edges.extend((start+p,w) for p,w in zip(PORTS[:4],external_right))
            new_edges.extend((start+p,w) for p,w in zip(PORTS[4:],external_left))
            records.append((v,start))
    return new_edges,new_colors,records

def main():
    adj=adjacency(30,EDGES)
    assert len(EDGES)==41 and connected(adj)
    assert all((u in LEFT)!=(v in LEFT) for u,v in EDGES)
    assert [len(adj[v]) for v in range(30)]==[2 if v in PORTS else 3 for v in range(30)]
    matrix=[[int(u==v or v in adj[u]) for v in range(30)] for u in range(30)]
    assert bareiss(matrix)==-976
    assert len(RESPONSE)==30 and all(len(row)==8 for row in RESPONSE)
    for v in range(30):
        for j,p in enumerate(PORTS):
            assert RESPONSE[v][j]+sum(RESPONSE[w][j] for w in adj[v])==-SCALE*int(v==p)
        assert Q[v]+sum(Q[w] for w in adj[v])==-int(v in PORTS)
    assert all(Q[p]==0 for p in PORTS)
    assert RESPONSE[6]==COEFFICIENTS
    admissible=[]
    for boundary in product((-1,0,1),repeat=8):
        if sum(a*b for a,b in zip(COEFFICIENTS,boundary))%SCALE:
            continue
        assert len(set(boundary))==1
        admissible.append(boundary)
        response=[sum(a*b for a,b in zip(row,boundary)) for row in RESPONSE]
        assert response==[SCALE*boundary[0]*q for q in Q]
    assert admissible==[(-1,)*8,(0,)*8,(1,)*8]
    halves=[]
    for coefficients in (COEFFICIENTS[:4],[-x for x in COEFFICIENTS[4:]]):
        residues={}
        for word in product((-1,0,1),repeat=4):
            residue=sum(a*b for a,b in zip(coefficients,word))%SCALE
            assert residue not in residues
            residues[residue]=word
        assert len(residues)==81
        halves.append(residues)
    common=sorted(halves[0].keys() & halves[1].keys())
    assert common==[0,116,860]
    assert all(halves[0][r]==halves[1][r] and len(set(halves[0][r]))==1 for r in common)
    examples=[
        (1,[],[0],[0]),
        (2,[(0,1)],[0,1],[1,-1]),
        (3,[(0,1),(1,2)],[0,1,0],[0,0,0]),
        (4,[(0,1),(0,2),(0,3)],[0,1,1,1],[0,0,0,0]),
        (6,[(0,1),(0,2),(0,3),(1,4),(1,5)],[0,1,1,1,0,0],[1,1,-1,-1,-1,-1]),
        (6,[(u,v) for u in range(3) for v in range(3,6)],[0,0,0,1,1,1],[0]*6),
    ]
    sizes=[]
    for n,edges,colors,labels in examples:
        source=adjacency(n,edges)
        assert is_bdf(source,labels)
        new_edges,new_colors,records=regularize(n,edges,colors)
        target=adjacency(len(new_colors),new_edges)
        assert connected(target) and all(len(a)==3 for a in target)
        assert all(new_colors[u]!=new_colors[v] for u,v in new_edges)
        if records is None:
            extension=labels
            assert len(target)==n
        else:
            extension=labels*8
            for v,start in records:
                assert len(extension)==start
                extension.extend(labels[v]*q for q in Q)
            assert len(target)==8*n+30*sum(3-len(a) for a in source)
        assert is_bdf(target,extension) and sum(extension)==0
        assert any(extension)==any(labels)
        sizes.append([n,len(target)])
    print(json.dumps({
        "all_exact_checks_passed":True,"gadget_vertices":30,"gadget_edges":41,
        "determinant":-976,"boundary_assignments_checked":6561,
        "admissible_boundary_patterns":3,"all_external_values_equal":True,
        "all_port_labels_zero":True,"half_residue_sets":[81,81],
        "common_half_residues":common,"source_target_vertex_counts":sizes,
    },indent=2))

if __name__=="__main__":
    main()
