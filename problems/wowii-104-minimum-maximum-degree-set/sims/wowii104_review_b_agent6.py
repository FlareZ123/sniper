"""Independent WOWII104 enumeration. Python 3 + NetworkX 3.x.
Rows are sorted I-neighbourhoods (unlike the A review's sorted T-columns).
"""
from itertools import combinations
from collections import defaultdict
import networkx as nx


def row_patterns(q, coldegrees, m, d):
    """All row multisets of size m, rows of weight d, prescribed col sums."""
    choices = [(sum(1 << j for j in c), c) for c in combinations(range(q), d)]
    def visit(lo, left, caps, rows):
        if left == 0:
            if not any(caps): yield rows
            return
        must = sum(1 << j for j in range(q) if caps[j] == left)
        forbid = sum(1 << j for j in range(q) if caps[j] == 0)
        for i in range(lo, len(choices)):
            mask, c = choices[i]
            if mask & forbid or mask & must != must: continue
            nxt = list(caps)
            for j in c: nxt[j] -= 1
            yield from visit(i, left - 1, nxt, rows + (mask,))
    yield from visit(0, m, list(coldegrees), ())


def induced_independent(bits, adj):
    while bits:
        v = (bits & -bits).bit_length() - 1
        bits ^= 1 << v
        if adj[v] & bits: return False
    return True


def alpha_at_most(bits, adj, k):
    vertices = [i for i in range(len(adj)) if bits >> i & 1]
    return not any(induced_independent(sum(1 << i for i in C), adj)
                   for C in combinations(vertices, k + 1))


def radius_at_most(adj, R):
    allbits = (1 << len(adj)) - 1
    for i in range(len(adj)):
        seen = 1 << i
        for _ in range(R):
            prev = seen
            while prev:
                v = (prev & -prev).bit_length() - 1
                prev ^= 1 << v
                seen |= adj[v]
            if seen == allbits: return True
    return False


def cycles(lengths):
    edges, i = [], 0
    for n in lengths:
        edges.extend((i+j, i+(j+1)%n) for j in range(n))
        i += n
    return edges


def candidates(m, q, d, E, R, L):
    dt = [d] * q
    for a,b in E: dt[a]-=1; dt[b]-=1
    for rows in row_patterns(q, dt, m, d):
        adj = [0] * (m + q)
        for i, mask in enumerate(rows):
            adj[i] = mask << m
            for j in range(q):
                if mask >> j & 1: adj[m+j] |= 1 << i
        for a,b in E: adj[m+a] |= 1 << (m+b); adj[m+b] |= 1 << (m+a)
        yield adj, (radius_at_most(adj,R) and
                    all(alpha_at_most(bits,adj,L) for bits in adj) and
                    alpha_at_most((1 << (m+q))-1,adj,m))


def graph(adj):
    g=nx.Graph(); g.add_nodes_from(range(len(adj)))
    g.add_edges_from((i,j) for i in range(len(adj)) for j in range(i+1,len(adj)) if adj[i]>>j&1)
    return g


def add_class(g, classes):
    # Exact graph isomorphism, not a hash certificate.
    if not any(nx.is_isomorphic(g,h) for h in classes): classes.append(g)


def run():
    specs = [('cubic',6,6,3,[],3,3),
             ('L2-8',4,8,4,cycles([8]),2,2),
             ('L2-3+5',4,8,4,cycles([3,5]),2,2),
             ('L2-4+4',4,8,4,cycles([4,4]),2,2),
             ('L3',5,7,4,[(0,1),(0,2),(3,4),(5,6)],2,3)]
    counts = defaultdict(list)
    raw=[]
    for name,m,q,d,E,R,L in specs:
        total=accept=0
        reps=[]
        for adj,ok in candidates(m,q,d,E,R,L):
            total+=1
            if ok:
                accept+=1; g=graph(adj); add_class(g,reps)
        for g in reps: add_class(g,counts[name.split('-')[0]])
        raw.append((name,total,accept,len(reps)))
        print(raw[-1],flush=True)
    print('classes:',{k:len(v) for k,v in counts.items()},flush=True)
    assert {k:len(v) for k,v in counts.items()} == {'cubic':3,'L2':2,'L3':22}
    # Independently compare every published A representative, not its encoding.
    known={
      'cubic':'K???xXobE_[?,K???xXodEO[?,K???xXokEGX?',
      'L2':'K@CiZf?oKosc,K@HI_}gkEDWa',
      'L3':'K??ZRegsLWY_,K??yrQ`sMSU_,K??yrUOsN@T_,K?@Xpv?qN@U_,K?@ZPqHkMg[O,K?C`yz?wN@R_,K?CaZjAiLgZ?,K?CaZjAkLWZ?,K?CazZ?dN@V?,K?CazZ?kM`T_,K?CazZ?pL`V?,K?CbIzAeNGV?,K?CbIzApLoV?,K?CbIzAwKwV?,K?HPqyAwN@R_,K?S`iy_pM`TO,K@?IzZ?dN@V?,K@GyQeCqM`SW,K@KqIU@pMPUO,KAGi_}AwN@R_,KG?Wzq_qM`So,KGCXIuCqN@UO'}
    for k, s in known.items():
        H=[nx.from_graph6_bytes(t.encode()) for t in s.split(',')]
        mat=[[nx.is_isomorphic(g,h) for h in H] for g in counts[k]]
        assert all(sum(row)==1 for row in mat)
        assert all(sum(col)==1 for col in zip(*mat))
    print('All 27 A representatives matched bijectively.')
    # Independently compute invariants on original and irregular witnesses.
    g=nx.Graph(); g.add_nodes_from(range(12)); g.add_edges_from((i,6+(i+a)%6) for i in range(6) for a in (0,1,3))
    def invariants(g):
        n=len(g); adj=[sum(1<<j for j in g[i]) for i in range(n)]
        D=max(dict(g.degree()).values()); S={i for i in g if g.degree(i)==D}
        B={j for j in g if j not in S and any(not g.has_edge(j,i) for i in S)}
        A=next(k for k in range(n+1) if alpha_at_most((1<<n)-1,adj,k))
        L=max(next(k for k in range(D+1) if alpha_at_most(bits,adj,k)) for bits in adj)
        return n,len(S),D,nx.radius(g),L,A,len(B)
    assert invariants(g)==(12,12,3,3,3,6,0)
    g.remove_edge(0,6); g.add_edges_from([(0,12),(12,6),(12,13)])
    assert invariants(g)==(14,13,3,3,3,7,1)
    print('Both witnesses PASS')

if __name__=='__main__': run()
