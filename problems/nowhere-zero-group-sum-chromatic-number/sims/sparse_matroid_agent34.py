"""Deterministic matroid-partition/digit lift for forbidden group edge sums.
Dependency: networkx, only for the self-test. Constructor takes vertex and
edge lists. Forbidden residues are in row order: unit rows, then signed
adjacent-difference rows. No probabilistic search.
"""
from collections import deque
import random


def prime_power(q):
    p = next((p for p in range(2, q + 1) if q % p == 0), q)
    exponent = 0
    while q % p == 0:
        q //= p
        exponent += 1
    if q != 1:
        raise ValueError("factors must be prime powers")
    return p, exponent


def reduce_row(v, B, p):
    """Reduce a row; return remainder and coefficients in original basis."""
    v = [x % p for x in v]
    coeff = {}
    for i in sorted(B, reverse=True):
        c = v[i]
        if c:
            y, alpha = B[i]
            v = [(x-c*z) % p for x, z in zip(v, y)]
            for e, a in alpha.items():
                coeff[e] = (coeff.get(e, 0) + c*a) % p
    return v, {e:a for e,a in coeff.items() if a}


def basis(P, rows, p):
    B = {}
    for e in sorted(P):
        v, coeff = reduce_row(rows[e], B, p)
        piv = next((i for i in range(len(v)-1, -1, -1) if v[i]), None)
        assert piv is not None, "part must be independent"
        inv = pow(v[piv], -1, p)
        alpha = {i: (-a*inv) % p for i,a in coeff.items()}
        alpha[e] = inv
        B[piv] = ([x*inv % p for x in v], alpha)
    return B


def partition(rows, primes):
    """Edmonds matroid union augmenting paths for possibly distinct fields.
    Return independent row-index parts, or a violated union rank certificate.
    """
    parts = [set() for _ in primes]
    owner = {}
    for e in range(len(rows)):
        bases = [basis(P, rows, p) for P,p in zip(parts,primes)]
        queue, pred, end = deque([e]), {e:None}, None
        while queue and end is None:
            x = queue.popleft()
            for j,(B,p) in enumerate(zip(bases,primes)):
                if owner.get(x) == j:
                    continue
                v, coeff = reduce_row(rows[x], B, p)
                if any(v):
                    end = x,j
                    break
                for y in coeff:
                    if y not in pred:
                        pred[y] = x,j
                        queue.append(y)
        if end is None:
            ranks = [len(set(pred) & P) for P in parts]
            assert len(pred) > sum(ranks)
            return None, (sorted(pred), ranks)
        x,j = end
        while True:
            if x in owner:
                parts[owner[x]].remove(x)
            parts[j].add(x)
            owner[x] = j
            if pred[x] is None:
                break
            x,j = pred[x]
        for P,p in zip(parts,primes):
            assert len(basis(P,rows,p)) == len(P)
    return parts, None


def linear_solution(rows, rhs, p, m):
    """Solve independent rows over F_p; nonpivot variables set to zero."""
    B = {}
    for row, b in zip(rows,rhs):
        v = [x % p for x in row]
        for i in sorted(B,reverse=True):
            c = v[i]
            if c:
                y,t = B[i]
                v = [(x-c*z) % p for x,z in zip(v,y)]
                b = (b-c*t) % p
        i = next((i for i in range(m-1,-1,-1) if v[i]),None)
        assert i is not None
        inv = pow(v[i],-1,p)
        B[i] = ([x*inv % p for x in v], b*inv % p)
    solution = [0]*m
    for i,(v,b) in sorted(B.items()):
        solution[i] = (b-sum(x*y for x,y in zip(v,solution))) % p
    assert all((sum(x*y for x,y in zip(r,solution))-b) % p == 0 for r,b in zip(rows,rhs))
    return solution


def graph_rows(vertices,edges):
    m=len(edges)
    B={v:[0]*m for v in vertices}
    for i,(u,v) in enumerate(edges):
        assert u!=v
        B[u][i]=B[v][i]=1
    return [[int(i==j) for j in range(m)] for i in range(m)] + [
        [a-b for a,b in zip(B[u],B[v])] for u,v in edges]


def construct(vertices, edges, moduli, forbidden=None):
    """Return m tuples of residues, or None plus violated union rank set.
    moduli: prime powers for a decomposition of a finite Abelian group.
    """
    m=len(edges)
    rows=graph_rows(vertices,edges)
    if forbidden is None:
        forbidden=[(0,)*len(moduli) for _ in rows]
    digits=[(j,p,i) for j,q in enumerate(moduli)
            for p,a in [prime_power(q)] for i in range(a)]
    parts, cert = partition(rows,[p for j,p,i in digits])
    if parts is None:
        return None,cert
    X=[[0]*len(moduli) for _ in range(m)]
    for P,(j,p,i) in zip(parts,digits):
        power=p**i
        ids=sorted(P)
        rhs=[(forbidden[e][j]//power+1-sum(a*x[j] for a,x in zip(rows[e],X))//power)%p
             for e in ids]
        b=linear_solution([rows[e] for e in ids],rhs,p,m)
        for x,t in zip(X,b):x[j]+=power*t
    for r,target in zip(rows,forbidden):
        value=tuple(sum(a*x[j] for a,x in zip(r,X))%q for j,q in enumerate(moduli))
        assert value!=tuple(t%q for t,q in zip(target,moduli)),(r,target,value)
    return [tuple(x) for x in X],None


def self_test():
    import networkx as nx
    from itertools import combinations
    rng=random.Random(34)
    counts={}
    groups={2:[(4,),(2,2),(2,3),(9,),(3,3),(2,5)],
            3:[(8,),(4,2),(2,2,2),(2,3,5),(9,2),(27,)]}
    def test(G,k):
        for mods in groups[k]:
            E=list(G.edges())
            F=[tuple(rng.randrange(q) for q in mods) for _ in range(2*len(E))]
            X,cert=construct(list(G),E,mods,F)
            assert X is not None,(k,mods,nx.to_graph6_bytes(G,header=False),cert)
            counts[(k,mods)]=counts.get((k,mods),0)+1
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<3 or not nx.is_connected(G):continue
        for k in (2,3):
            good=all(G.subgraph(U).number_of_edges()<=k*(len(U)-2)
                     for s in range(3,n+1) for U in combinations(G,s))
            if not good: continue
            tree=nx.is_tree(G)
            if k==2 and tree and len(nx.max_weight_matching(G,maxcardinality=True))*2==n:continue
            test(G,k)
    for n in (10,15,20,25):
        test(nx.cycle_graph(n),2)
        test(nx.complete_bipartite_graph(2,n),2)
        test(nx.wheel_graph(n),3)
    print('PASS',counts, 'total',sum(counts.values()))


if __name__=='__main__':
    self_test()
