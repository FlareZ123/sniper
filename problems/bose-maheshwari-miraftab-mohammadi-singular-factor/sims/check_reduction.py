"""Executable illustrations of OP8 reduction, not a proof of NP-hardness.
Pure Python: independent exact DSATUR color search and integer product checks.
"""
import random
from itertools import combinations

def cubic(n, edges):
    edges = [tuple(sorted(e)) for e in edges]
    assert len(set(edges)) == len(edges) and all(0 <= u < v < n for u,v in edges)
    degree = [0]*n
    for u,v in edges: degree[u]+=1; degree[v]+=1
    assert degree == [3]*n
    return n, sorted(edges)

def solve_coloring(n, pairs):
    adj=[set() for _ in range(n)]
    for i,j in pairs:
        assert i != j
        adj[i].add(j);adj[j].add(i)
    val=[-1]*n
    def search():
        remaining=[v for v in range(n) if val[v] < 0]
        if not remaining: return val.copy()
        forbidden=lambda v: {val[u] for u in adj[v] if val[u]>=0}
        v=max(remaining,key=lambda u:(len(forbidden(u)),len(adj[u]),-u))
        for k in range(3):
            if k not in forbidden(v):
                val[v]=k
                result=search()
                if result is not None:return result
                val[v]=-1
        return None
    return search()

def from_triples(n, triples):
    return solve_coloring(n, [e for t in triples for e in combinations(t,2)])

def check(n, edges, label):
    n,edges=cubic(n,edges)
    assert not has_k4_component(n,edges)
    m=3*len(edges); assert 3*n+len(edges)==m
    vcopy=lambda v,i:3*v+i
    dummy=lambda e:3*n+e
    ecopy=lambda e,i:3*e+i
    u_neighbors=[[] for _ in range(m)]
    v_neighbors=[]
    for j,(u,v) in enumerate(edges):
        for i in range(3):
            t=[vcopy(u,i),vcopy(v,i),dummy(j)]
            q=ecopy(j,i);assert q==len(v_neighbors)
            v_neighbors.append(t)
            for w in t:u_neighbors[w].append(q)
    assert all(len(t)==3 for t in u_neighbors+v_neighbors)
    edge_triples=[[j for j,e in enumerate(edges) if u in e] for u in range(n)]
    source=from_triples(len(edges),edge_triples)
    uc=from_triples(m,v_neighbors)
    vc=from_triples(m,u_neighbors)
    assert uc is not None, (label,"Brooks side failed")
    assert (source is not None)==(vc is not None), (label,"reduction mismatch")
    if vc is not None:
        N=2*m+6
        B=[set() for _ in range(N)];C=[set() for _ in range(N)];A=[set() for _ in range(N)]
        def edge(M,i,j):M[i].add(j);M[j].add(i)
        for q,t in enumerate(v_neighbors):
            for u in t:edge(B,u,m+q)
        L=range(2*m,2*m+3); R=range(2*m+3,N)
        for l in L:
            for r in R:edge(B,l,r)
        for u in range(m):
            edge(C,u,2*m+uc[u])
            edge(C,m+u,2*m+3+vc[u])
            for r in R:edge(A,u,r)
            for l in L:edge(A,m+u,l)
        assert all(len(row)==3 for row in B)
        assert all(len(C[i])==1 for i in range(2*m))
        assert all(len(C[i])==m//3 for i in range(2*m,N))
        for i in range(N):
            row=[0]*N
            for w in B[i]:
                for j in C[w]:row[j]+=1
            assert row==[int(j in A[i]) for j in range(N)],(label,i)
    return source is not None

def has_k4_component(n,edges):
    adj=[set() for _ in range(n)]
    for u,v in edges:adj[u].add(v);adj[v].add(u)
    return any(all((S-{v})<=adj[v] for v in S) for S in ({u}|adj[u] for u in range(n)))

def random_cubic(n,rng):
    for _ in range(20000):
        stubs=list(range(n))*3;rng.shuffle(stubs)
        e=[tuple(sorted(stubs[i:i+2])) for i in range(0,len(stubs),2)]
        if any(u==v for u,v in e) or len(set(e))!=len(e) or has_k4_component(n,e):continue
        return e
    raise RuntimeError("sampling failed")

if __name__=="__main__":
    k33=[(u,v) for u in range(3) for v in range(3,6)]
    prism=[(i,(i+1)%3) for i in range(3)]+[(i+3,(i+1)%3+3) for i in range(3)]+[(i,i+3) for i in range(3)]
    petersen=[(i,(i+1)%5) for i in range(5)]+[(5+i,5+(i+2)%5) for i in range(5)]+[(i,5+i) for i in range(5)]
    assert check(6,k33,"K3,3")
    assert check(6,prism,"triangular prism")
    assert not check(10,petersen,"Petersen")
    rng=random.Random(134)
    yes=no=0
    for n in (6,8,10,12,14):
        for t in range(8):
            result=check(n,random_cubic(n,rng),f"random-{n}-{t}")
            yes+=int(result);no+=int(not result)
    print(f"PASS: K3,3 and prism YES, Petersen NO, 40 sampled cubic graphs: {yes} YES, {no} NO; literal BC=A on every YES.")
