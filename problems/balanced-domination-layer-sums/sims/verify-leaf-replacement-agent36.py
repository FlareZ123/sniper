"""Exact certificate for Agent 36's leaf gadget and high-girth orbit families.

No third-party packages are used. Finite graph checks validate the displayed
classified BDFs, not an exhaustive ternary-cube search. Completeness of the
classification is the analytic base theorem and the proved bijections.
"""
from collections import Counter, deque
from itertools import product
import json

H_B = ((1,1,0,0,0,0), (1,0,1,0,0,0), (0,0,1,1,0,0),
       (0,0,0,1,1,0), (1,0,0,1,0,1), (0,1,0,0,1,1))
H_Q = (-1,1,0,-1,0,1,0,0,-1,1,0,-1)
H_EDGES = [(i,6+j) for i in range(6) for j in range(6) if H_B[i][j]]
OLD_EDGES = ((0,4),(0,5),(0,6),(1,4),(1,5),(1,6),
             (2,4),(2,5),(2,7),(3,6),(3,8),(3,9))
OLD_Q = (1,1,-2,-1,0,0,-1,2,1,1)
OLD_T = (1,-1,0,-1,0,0,-1,0,1,1)

def adjacency(n, edges):
    adj = [set() for _ in range(n)]
    for edge in edges:
        u,v = edge[:2]
        assert u != v and v not in adj[u]
        adj[u].add(v)
        adj[v].add(u)
    return adj

def determinant(matrix):
    a = [row[:] for row in matrix]
    prev = sign = 1
    n = len(a)
    for k in range(n-1):
        if a[k][k] == 0:
            pivot = next((i for i in range(k+1,n) if a[i][k]), None)
            if pivot is None:
                return 0
            a[k],a[pivot] = a[pivot],a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                value = a[i][j]*pivot-a[i][k]*a[k][j]
                assert value % prev == 0
                a[i][j] = value//prev
            a[i][k] = 0
        prev = pivot
    return sign*a[-1][-1]

def connected_bipartite(adj):
    color = {0:0}
    queue = deque([0])
    while queue:
        u = queue.popleft()
        for v in adj[u]:
            if v not in color:
                color[v] = 1-color[u]
                queue.append(v)
            assert color[v] != color[u]
    assert len(color) == len(adj)

def girth(adj):
    best = len(adj)+1
    for root in range(len(adj)):
        dist = {root:0}
        parent = {root:-1}
        queue = deque([root])
        while queue:
            u = queue.popleft()
            for v in adj[u]:
                if v not in dist:
                    dist[v] = dist[u]+1
                    parent[v] = u
                    queue.append(v)
                elif parent[u] != v and parent[v] != u:
                    best = min(best,dist[u]+dist[v]+1)
    return best

def check_labeling(adj, labels, forcing=None):
    assert len(labels) == len(adj)
    assert all(x in (-1,0,1) for x in labels)
    target = forcing or [0]*len(adj)
    assert [labels[v]+sum(labels[w] for w in adj[v])
            for v in range(len(adj))] == target

def check_gadget():
    adj = adjacency(12,H_EDGES)
    connected_bipartite(adj)
    assert len(H_EDGES) == 14 and len(adj[0]) == 2
    assert all(len(row) in (2,3) for row in adj)
    matrix = [[int(i == j or j in adj[i]) for j in range(12)]
              for i in range(12)]
    assert determinant(matrix) == 1
    assert H_Q[0] == -1 and sum(H_Q) == -1
    check_labeling(adj,H_Q,[-1]+[0]*11)
    assert all(abs(H_Q[u]+H_Q[v]) <= 1 for u,v in H_EDGES)
    assert girth(adj) == 6
    for length in (7,13,19):
        labels = list(H_Q)
        edges = []
        for u,v in H_EDGES:
            chain = [u]
            for j in range(1,length):
                chain.append(len(labels))
                labels.append((H_Q[u],H_Q[v],-H_Q[u]-H_Q[v])[j%3])
            chain.append(v)
            edges.extend(zip(chain,chain[1:]))
        stretched = adjacency(len(labels),edges)
        assert len(labels) == 12+14*(length-1)
        assert labels[0] == -1 and sum(labels) == -1
        assert all(len(row) in (2,3) for row in stretched)
        connected_bipartite(stretched)
        check_labeling(stretched,labels,[-1]+[0]*(len(labels)-1))
        assert girth(stretched) == 6*length

def enhanced_base():
    q,t = list(OLD_Q[:7]),list(OLD_T[:7])
    edges = []
    # Records are (u,v,positive-sign,zero-sign,cyclic-shift).
    for u,v in OLD_EDGES:
        if v < 7:
            edges.append((u,v,int((u,v)==(1,6)),
                          int((u,v)==(1,5)),int((u,v)==(2,4))))
    for parent in (2,3,3):
        offset = len(q)
        q.extend(OLD_Q[parent]*x for x in H_Q)
        t.extend(OLD_T[parent]*x for x in H_Q)
        edges.extend((offset+u,offset+v,0,0,0) for u,v in H_EDGES)
        edges.append((parent,offset,0,0,0))
    assert len(q) == 43 and len(edges) == 54
    adj = adjacency(43,edges)
    assert Counter(map(len,adj)) == {2:21,3:22}
    assert sum(q) == 2 and max(map(abs,q)) == 2 and q[0] == 1
    return q,t,edges

def stretched_base(length):
    q,t,old_edges = enhanced_base()
    profile = q[:]
    records = [None]*43
    edges = []
    for u,v,sp,sz,shift in old_edges:
        if (u,v) == (3,6):
            edges.append((u,v,sp,sz,shift))
            continue
        previous = u
        for j in range(1,length):
            node = len(profile)
            profile.append((q[u],q[v],-q[u]-q[v])[j%3])
            records.append((u,v,sp,sz,shift,j))
            edges.append((previous,node,0,0,0))
            previous = node
        edges.append((previous,v,sp,sz,shift))
    assert len(profile) == 53*length-10
    assert len(edges) == 53*length+1
    assert sum(profile) == 2 and max(profile) == 2 and min(profile) == -2
    assert profile[0] == 1
    adj = adjacency(len(profile),edges)
    assert all(profile[v]+sum(profile[w] for w in adj[v]) == 0
               for v in range(len(profile)))
    return q,t,profile,records,edges

def lifted_graph(k,kind,base_edges,base_order):
    fibre = 2*k
    def index(v,e,j):
        return v*fibre+e*k+j
    edges = []
    for u,v,sp,sz,shift in base_edges:
        sigma = sp if kind == "P" else sz
        for e in range(2):
            for j in range(k):
                edges.append((index(u,e,j),index(v,e^sigma,(j+shift)%k)))
    return adjacency(base_order*fibre,edges),edges,index

def check_orbits(adj,edges,k):
    fibre = 2*k
    edge_set = {tuple(sorted(edge)) for edge in edges}
    def translate(v,flip,shift):
        base,remainder = divmod(v,fibre)
        e,j = divmod(remainder,k)
        return base*fibre+(e^flip)*k+(j+shift)%k
    for u,v in edges:
        for flip,shift in ((1,0),(0,1)):
            assert tuple(sorted((translate(u,flip,shift),
                                 translate(v,flip,shift)))) in edge_set
    for u,row in enumerate(adj):
        layers = [v//fibre for v in row]
        assert u//fibre not in layers
        assert len(layers) == len(set(layers))

def check_pointwise_bridges(adj,index,k,length):
    for e in range(2):
        for j in range(k):
            u,v = index(3,e,j),index(6,e,j)
            seen = {u}
            queue = deque([u])
            while queue:
                a = queue.popleft()
                for b in adj[a]:
                    if (a,b) in ((u,v),(v,u)):
                        continue
                    if b not in seen:
                        seen.add(b)
                        queue.append(b)
            assert v not in seen
            assert len(seen) == 30*length-5

def positive_labels(k,lam,mu,q,t,profile,records,index):
    labels = [0]*(2*k*len(profile))
    for v in range(43):
        for e in range(2):
            for j in range(k):
                numerator = lam*q[v]+(-1)**e*mu[j]*t[v]
                assert numerator % 2 == 0
                labels[index(v,e,j)] = numerator//2
    for v in range(43,len(profile)):
        u,w,sp,sz,shift,pos = records[v]
        for e in range(2):
            for j in range(k):
                a = labels[index(u,e,j)]
                b = labels[index(w,e^sp,(j+shift)%k)]
                labels[index(v,e,j)] = (a,b,-a-b)[pos%3]
    return labels

def main():
    check_gadget()
    summaries = []
    verified = 0
    for k,length in ((1,1),(2,1),(3,1),(6,1),(1,7),(2,7)):
        q,t,profile,records,base_edges = stretched_base(length)
        for kind in ("P","Z"):
            adj,edges,index = lifted_graph(k,kind,base_edges,len(profile))
            connected_bipartite(adj)
            assert len(adj) == (106*length-20)*k
            assert len(edges) == 2*k*(53*length+1)
            assert all(len(row) in (2,3) for row in adj)
            assert sum(len(row)==3 for row in adj) == 44*k
            check_orbits(adj,edges,k)
            check_pointwise_bridges(adj,index,k,length)
            if k == 1:
                assert girth(adj) == 4*length
            if kind == "Z":
                check_labeling(adj,[0]*len(adj))
                count = 1
                verified += 1
            else:
                distinct = set()
                weights = Counter()
                for lam in (-1,0,1):
                    values = (-2,0,2) if lam == 0 else (-1,1)
                    for mu in product(values,repeat=k):
                        labels = positive_labels(k,lam,mu,q,t,profile,records,index)
                        check_labeling(adj,labels)
                        assert sum(labels) == 2*k*lam
                        weights[sum(labels)] += 1
                        distinct.add(tuple(labels))
                        verified += 1
                count = len(distinct)
                assert count == 3**k+2**(k+1)
                assert weights == {-2*k:2**k,0:3**k,2*k:2**k}
            summaries.append({"k":k,"L":length,"kind":kind,"vertices":len(adj),
                              "classified_vectors_checked":count})
    print(json.dumps({"status":"PASS","gadget_determinant":1,
                      "classified_vectors_checked":verified,
                      "configurations":summaries,
                      "scope":"Completeness uses the analytic classification and bijections."},
                     sort_keys=True,indent=2))

if __name__ == "__main__":
    main()
