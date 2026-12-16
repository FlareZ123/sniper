import itertools as it
import random
from fractions import Fraction
import networkx as nx
from signed_cut85 import rank2,null_basis
from averaged_support85 import parity,all_span,solve,averaged_data,calc
from two_defects85 import space_basis,polar_rows


def rank_parity(mats):
    n=len(mats[0]);k=len(mats)
    assert n==2*k
    answer=0
    for mask in range(1<<k):
        rows=[0]*n
        for i,B in enumerate(mats):
            if mask>>i&1:rows=[a^b for a,b in zip(rows,B)]
        answer^=int(rank2(rows,n)==n)
    return answer


def random_quadratic_checks():
    rng=random.Random(851212);cases=odd=targets=0
    for k in range(1,6):
        n=2*k;pairs=list(it.combinations(range(n),2))
        for _ in range(80):
            polys=[];mats=[]
            for i in range(k):
                c=rng.randrange(2);lin=rng.randrange(1<<n);quad=rng.randrange(1<<len(pairs))
                terms=[(1<<a)|(1<<b) for j,(a,b) in enumerate(pairs) if quad>>j&1]
                B=[0]*n
                for j,(a,b) in enumerate(pairs):
                    if quad>>j&1:B[a]^=1<<b;B[b]^=1<<a
                mats.append(B);polys.append((c,lin,terms))
            result=rank_parity(mats);counts=[0]*(1<<k)
            for x in range(1<<n):
                t=sum(((c+parity(lin&x)+sum(x&q==q for q in terms))%2)<<i for i,(c,lin,terms) in enumerate(polys))
                counts[t]+=1
            assert all(x%2==result for x in counts)
            cases+=1;odd+=result;targets+=len(counts)
    print('PASS critical rank parity',cases,'odd',odd,'targets',targets)


def graph_pair_checks():
    # Full cycle-space and orientation-enlarged critical dimension. Count
    # literal cut-edge pair selections which are generalized cographic bases.
    rng=random.Random(851213);cases=odd=selections=0
    for G in nx.graph_atlas_g():
        if not 3<=len(G)<=6 or not nx.is_connected(G):continue
        E=list(G.edges);H=nx.Graph();H.add_nodes_from(G);H.add_edges_from((u,v) for u,v in E if G.degree(u)%2==G.degree(v)%2)
        O0=[C for C in nx.connected_components(H) if len(C)%2==0]
        for O in [[],[J for J in O0 if rng.randrange(2)]]:
            d=len(E)-len(G)+1+len(O)
            if d%2 or not 2<=d<=6:continue
            k=d//2;T=list(nx.minimum_spanning_edges(H,data=False))
            if len(T)<k:continue
            F=rng.sample(T,k);S=[set(e) for e in F];basis=space_basis(G,O)
            assert len(basis)==d
            mats=[polar_rows(G,s,basis) for s in S];want=rank_parity(mats)
            cuts=[[i for i,(u,v) in enumerate(E) if (u in s)!=(v in s)] for s in S]
            got=0
            for options in it.product(*(list(it.combinations(c,2)) for c in cuts)):
                slots=[e for p in options for e in p]
                if len(set(slots))!=d:continue
                cols=[sum(((b>>e)&1)<<i for i,b in enumerate(basis)) for e in slots]
                literal=rank2(cols,d)==d
                G1=G.copy();G1.remove_edges_from(E[e] for e in slots)
                comps=list(nx.connected_components(G1));Mt=[sum((len(C&J)%2)<<i for i,C in enumerate(comps)) for J in O]
                criterion=rank2(Mt,len(comps))==len(comps)-1
                assert literal==criterion
                got^=int(literal);selections+=1
            assert got==want
            cases+=1;odd+=got
    print('PASS generalized cographic pair parity',cases,'odd',odd,'distinct selections',selections)


def switch_pairs(options,target,k):
    sigs=[a^b^c^d for a,b,c,d in options]
    assert rank2(sigs,k)==k and len(options)==k
    base=[];other=[];vectors=sigs[:]
    for i,op in enumerate(options):
        others=vectors[:i]+vectors[i+1:]
        choices=[(0,1),(2,3)]
        for a,b in choices:
            diff=op[a]^op[b]
            if rank2(others+[diff],k)==k:
                base.append(a);other.append(b);vectors[i]=diff;break
        else:raise AssertionError('basis exchange failed')
    for i,a in enumerate(base):target^=options[i][a]
    rows=[sum(((v>>j)&1)<<i for i,v in enumerate(vectors)) for j in range(k)]
    coeff=solve(rows,target,k);assert coeff is not None
    return [other[i] if coeff>>i&1 else base[i] for i in range(k)]


def switch_checks():
    rng=random.Random(851214);cases=0
    for k in range(1,17):
        for _ in range(40):
            sigs=[1<<i for i in range(k)]
            for _ in range(4*k):
                a,b=rng.randrange(k),rng.randrange(k)
                if a!=b:sigs[a]^=sigs[b]
            opts=[]
            for s in sigs:
                c,a,b=[rng.randrange(1<<k) for _ in range(3)]
                opts.append([c,c^a,c^b,c^a^b^s])
            t=rng.randrange(1<<k);z=switch_pairs(opts,t,k)
            v=0
            for i,j in enumerate(z):v^=opts[i][j]
            assert v==t;cases+=1
    print('PASS block basis exchange',cases)


def theta_family(k,flow=False):
    assert k%4==(1 if flow else 3)
    G=nx.Graph();v=0;A=5*k+1;B=5*k+2;pins=[];cycles=[];wcs=[]
    for i in range(k):
        u,w,a,b,c=range(5*i+1,5*i+6);pins.append(u);wcs.append((w,c))
        G.add_edges_from([(v,u),(v,a),(a,w),(v,b),(b,w),(u,w),(u,c),(c,w)])
        if not flow:G.add_edges_from([(u,A),(u,B)])
        cycles.append(([(v,u),(u,w),(w,a),(a,v)],[(u,w),(w,c),(c,u)]))
    if flow:
        G.add_edges_from((wcs[i][0],wcs[(i+j)%k][1]) for i in range(k) for j in [1,2])
    E=list(G.edges);ix={frozenset(e):i for i,e in enumerate(E)}
    H=nx.Graph();H.add_nodes_from(G);H.add_edges_from((u,w) for u,w in E if G.degree(u)%2==G.degree(w)%2)
    col=nx.bipartite.color(H);O=list(nx.connected_components(H))
    assert all(len(J)%2==0 for J in O) and sum(col.values())%2==0 and sum(d//2 for _,d in G.degree)%2==1
    assert set(H[v])==set(pins) and G.degree(v)==3*k and all(G.degree(u)==(3 if flow else 5) for u in pins)
    p={u:(col[u]+G.degree(u)//2+(u==v))%2 for u in G};assert sum(p.values())%2==0
    # spanning-tree parity completion
    T=nx.dfs_tree(G,v);order=list(nx.topological_sort(T));pending=p.copy();x=0
    for u in order[:0:-1]:
        w=next(T.predecessors(u))
        if pending[u]:x^=1<<ix[frozenset((u,w))];pending[w]^=1
    assert pending[v]==0
    def weights(x):
        red=dict.fromkeys(G,0)
        for i,(u,w) in enumerate(E):
            if x>>i&1:red[u]+=1;red[w]+=1
        return red,{u:(G.degree(u)+2*red[u])%8 for u in G}
    def pattern(x):
        r,w=weights(x)
        return sum((((w[v]>>2)^(w[u]>>2))&1)<<j for j,u in enumerate(pins))
    y0=pattern(x);opts=[];masks=[];used=0
    for i,(C,D) in enumerate(cycles):
        a=sum(1<<ix[frozenset(e)] for e in C);b=sum(1<<ix[frozenset(e)] for e in D)
        assert not used&(a|b);used|=a|b
        z=[0,a,b,a^b];masks.append(z);op=[pattern(x^t)^y0 for t in z]
        assert op[0]^op[1]^op[2]^op[3]==1<<i
        opts.append(op)
    choices=switch_pairs(opts,((1<<k)-1)^y0,k)
    for i,j in enumerate(choices):x^=masks[i][j]
    r,w=weights(x)
    assert all(r[u]%2==p[u] for u in G) and all(w[u]!=w[z] for u,z in E)
    # Frozen-center boundary obstruction and exact support-filtered Fourier failure.
    P={v}|set(pins);exterior=list(nx.connected_components(G.subgraph(set(G)-P)))
    mp={u:i for i,C in enumerate(exterior) for u in C}
    sigs=[]
    for u in pins:
        row=[mp[w] for w in G[u] if w!=v];assert len(row)==(2 if flow else 4)
        s=0
        for c in row:s^=1<<c
        sigs.append(s)
    if not flow:
        assert len(exterior)==k+2 and rank2(sigs,k+2)==1
    else:
        assert len(exterior)==1
        # All exterior edges have zero defect signature; quotient has one sink.
        sink=-1;source=-2;D=nx.DiGraph()
        for a,b in E:
            a=a if a in P else sink;b=b if b in P else sink
            if a==b:continue
            for u,z in [(a,b),(b,a)]:
                cap=D.get_edge_data(u,z,{}).get('capacity',0)
                D.add_edge(u,z,capacity=cap+1)
        for u in pins:D.add_edge(source,u,capacity=3)
        assert nx.maximum_flow_value(D,source,sink)==3*k
    for u,z in [pins[:2],pins[-2:]]:
        data,reason,R=averaged_data(G,{u,z},p,O)
        assert reason=='nonzero' and R==(4 if flow else 8) and calc(data)==Fraction(1,4 if flow else 16)
    return len(G),len(E),x.bit_count()


def family_checks():
    sizes=[3,7,11,15,23,31,63,127];data=[theta_family(k) for k in sizes]
    print('PASS literal theta family',list(zip(sizes,data)),'total edges',sum(x[1] for x in data))
    sizes=[5,9,13,25,61,125];data=[theta_family(k,True) for k in sizes]
    print('PASS common-sink flow family',list(zip(sizes,data)),'total edges',sum(x[1] for x in data))

if __name__=='__main__':random_quadratic_checks();graph_pair_checks();switch_checks();family_checks()
