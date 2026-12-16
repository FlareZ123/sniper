"""Direct genuine odd-root cut-three palette constructor and diagnostics.
Uses pinned_factor21.py (ordinary matching constructor and exact criterion).
All edges here are ordinary positive incidence edges. Normals are independent,
even-degree vertices with arbitrary incidence-red parity; comparisons are the
simple bipartite graph induced by roots. No root-splitting is used.
"""
from collections import Counter, defaultdict
import random
import networkx as nx
from pinned_factor21 import construct, criterion, check


def root_cut(E, roots):
    G=nx.DiGraph()
    for u,v,t in E:
        assert t==0 and u!=v
        for a,b in [(u,v),(v,u)]:
            G.add_edge(a,b,capacity=G.get_edge_data(a,b,{}).get('capacity',0)+1)
    u=min(roots)
    return min(nx.minimum_cut_value(G,u,v,capacity='capacity') for v in roots if v!=u)


def solve(E, roots, normal, stats=None):
    """Theorem algorithm for a connected even-order exceptional genuine K."""
    if stats is None:stats=Counter()
    J=nx.Graph();J.add_nodes_from(roots)
    J.add_edges_from((u,v) for u,v,t in E if u in roots and v in roots)
    d=Counter(v for u,w,t in E for v in (u,w));B={v:d[v]//2%2 for v in roots}
    assert nx.is_connected(J) and nx.is_bipartite(J) and len(roots)%2==0
    assert all(d[v]%2==1 for v in roots) and all(d[v]%2==0 for v in normal)
    assert sum(B.values())%2==1
    c=nx.bipartite.color(J);p=dict(normal);p.update({v:c[v]^B[v] for v in roots})
    if sum(p.values())%2==0:
        out=construct(E,{},p);assert out is not None;stats['easy']+=1
        return out
    h=min(dict(J.degree()).values());stats[f'h{h}']+=1
    centers=[v for v in roots if J.degree(v)==h]
    for v in centers:
        cv={u:c[u]^c[v] for u in roots};cv[v]^=1
        p=dict(normal);p.update({u:cv[u]^B[u] for u in roots})
        L=list(J[v]);m=sum(B[u]!=B[v] for u in L)
        # Fewest high leaves; high center on tie. At h=1, use low
        # center, since all mixed-neighbor pins then have magnitude one.
        if h==1:s0=1
        elif h==2:s0=1 if m else -3
        else:s0=-3 if 2*m<=h else 1
        other=-3 if s0==1 else 1
        pins={v:s0};pins.update({u:s0 if B[u]!=B[v] else other for u in L})
        free={u:p[u] for u in p if u not in pins}
        assert all(((d[u]+s)//2)%2==p[u] for u,s in pins.items())
        assert all(abs(s)<=d[u] for u,s in pins.items())
        bits=construct(E,pins,free)
        if bits is None:
            stats['failed_stars']+=1;stats[f'failed_h{h}']+=1
            feasible,cert=criterion(E,pins,free);assert not feasible
            S,T,D=cert
            if h in (2,3):
                assert S|T==set(pins) and D==-4,(h,m,pins,cert)
                G=nx.Graph();G.add_nodes_from(p);G.add_edges_from((u,w) for u,w,t in E)
                comps=list(nx.connected_components(G.subgraph(set(p)-set(pins))))
                rootc=[C for C in comps if C&set(roots)]
                assert len(rootc)==(1 if h==2 else 2)
                assert all(sum((u in C)!=(w in C) for u,w,t in E)==3 for C in rootc)
            continue
        assert check(E,pins,free,bits)
        r=Counter()
        for (u,w,t),(a,b) in zip(E,bits):r[u]+=a;r[w]+=b
        assert all((d[u]//2+r[u]-d[w]//2-r[w])%4!=0 for u,w in J.edges)
        assert all(r[u]%2==p0 for u,p0 in normal.items())
        return bits
    raise AssertionError(('all preferred stars failed',E,roots,normal,h))


def make_case(J, rng, dense_passive=False, private_only=False):
    roots=sorted(J.nodes());n=len(roots);E=[(u,v,0) for u,v in J.edges];normal={}
    def add(stubs):
        z=n+len(normal);normal[z]=rng.randrange(2);E.extend((u,z,0) for u in stubs)
    if dense_passive:
        for i,u in enumerate(roots):add([u,roots[(i+1)%n]])
    if not private_only:
        for _ in range(rng.randrange(5)):
            add([rng.choice(roots) for j in range(2*rng.randrange(1,4))])
    d=Counter(v for u,w,t in E for v in (u,w))
    bad=[u for u in roots if d[u]%2==0];rng.shuffle(bad);assert len(bad)%2==0
    for u,v in zip(bad[::2],bad[1::2]):add([u,v])
    for u in rng.sample(roots,rng.randrange(n+1)):
        add([u,u])
    d=Counter(v for u,w,t in E for v in (u,w))
    if sum(d[u]//2 for u in roots)%2==0:add([rng.choice(roots)]*2)
    d=Counter(v for u,w,t in E for v in (u,w))
    if not normal:add([roots[0]]*4)
    c=nx.bipartite.color(J)
    if (sum(c[u]^(d[u]//2%2) for u in roots)+sum(normal.values()))%2==0:
        normal[min(normal)]^=1
    return E,roots,normal


def random_J(rng,n,p):
    a=rng.randrange(1,n);J=nx.Graph();J.add_nodes_from(range(n))
    # Random connected bipartite graph, then add independent cross edges.
    A=list(range(a));B=list(range(a,n));rng.shuffle(A);rng.shuffle(B)
    J.add_edge(A[0],B[0]);left=A[1:];right=B[1:];aa=[A[0]];bb=[B[0]]
    while left or right:
        if left and (not right or rng.randrange(2)==0):u=left.pop();J.add_edge(u,rng.choice(bb));aa.append(u)
        else:u=right.pop();J.add_edge(u,rng.choice(aa));bb.append(u)
    for u in A:
        for v in B:
            if rng.random()<p:J.add_edge(u,v)
    return J


def cubic_J(rng,k):
    for _ in range(1000):
        J=nx.Graph();J.add_nodes_from(range(2*k));A=list(range(k));B=list(range(k,2*k))
        for j in range(3):
            rng.shuffle(B);J.add_edges_from(zip(A,B))
        if all(d==3 for _,d in J.degree()) and nx.is_connected(J):return J
    return nx.complete_bipartite_graph(3,3)


def main():
    rng=random.Random(2104115);stats=Counter();pass_count=skip=0;global2=0
    for i in range(1600):
        if i%4==0:J=cubic_J(rng,rng.randrange(3,9));private=True;dense=False
        elif i%4==1:J=nx.cycle_graph(2*rng.randrange(2,8));private=False;dense=False
        elif i%4==2:J=random_J(rng,2*rng.randrange(1,8),rng.random());private=False;dense=True
        else:J=random_J(rng,2*rng.randrange(2,8),rng.random());private=False;dense=False
        E,R,N=make_case(J,rng,dense,private)
        if root_cut(E,R)<3:skip+=1;continue
        solve(E,R,N,stats);pass_count+=1
        global2+=any(sum(u==z or v==z for u,v,t in E)==2 for z in N)
    print(dict(seed=2104115,eligible=pass_count,ineligible_rootcut=skip,global_connectivity_two=global2,**stats),flush=True)

if __name__=='__main__':main()
