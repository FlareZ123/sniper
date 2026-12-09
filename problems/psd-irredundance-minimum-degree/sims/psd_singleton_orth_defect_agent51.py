import networkx as nx

def bits(s):
    while s:
        b=s&-s; yield b.bit_length()-1; s^=b

def data(G):
    n=len(G); V=(1<<n)-1
    nb=[sum(1<<j for j in G[i]) for i in range(n)]
    def H(S):
        x=V^S
        for i in bits(S): x &= ~nb[i]
        return x
    def comps(S):
        while S:
            C=S&-S; Q=C
            while Q:
                i=Q&-Q; Q^=i; j=i.bit_length()-1
                t=nb[j]&S&~C; C|=t; Q|=t
            S^=C; yield C
    def core(S):
        while True:
            force=0
            for C in comps(S):
                for i in bits(V^S):
                    T=nb[i]&C
                    if T and T&(T-1)==0: force|=T
            if not force: return S
            S ^= force
    cy=[core(s) for s in range(V+1)]
    # Direct PSD closure exchange; use white-set convention.
    for S in range(V+1):
        for i in bits(cy[S]):
            T=cy[S^(1<<i)]
            for j in bits(cy[S]&~T):
                if cy[S^(1<<j)]&(1<<i): return None
    rk=[0]*(V+1)
    for S in range(1,V+1):
        rk[S]=S.bit_count() if cy[S]==0 else max(rk[S^(1<<i)] for i in bits(S))
    return V,nb,H,comps,cy,rk

def check(G):
    z=data(G)
    if z is None: return None
    V,nb,H,comps,cy,r=z; d=r[V]
    D=sum(1<<i for i in G if r[H(1<<i)]<d-1)
    assert r[D]==D.bit_count() and D.bit_count()<=d-1
    counts=[1,0,0,0,0,0,0,0]
    for B in range(1,V+1):
        if r[B]==B.bit_count():
            assert max(r[H(1<<i)] for i in bits(B))>=r[H(B)]+r[B]-1
            counts[1]+=1
    for u,v in G.edges():
        X=(1<<u)|(1<<v)
        def witness(A):
            W=A&~X
            return A&X==X and cy[A]==A and r[A]==r[W]+1 and any(C&nb[u] and C&nb[v] for C in comps(W))
        zeros=ones=0
        for A in range(V+1):
            if not witness(A) or len(list(comps(A)))!=1: continue
            W=A^X; delta=d-r[W]-r[H(W)]
            assert delta in (0,1)
            if delta==0:
                zeros+=1; counts[2]+=1
                assert H(W)&nb[u]&nb[v]
            else:
                ones+=1; counts[3]+=1
                assert H(W)==H(A)
                HH=H(H(W))
                assert r[HH]==r[A] and r[HH|A]==r[A]
                if cy[W]==W:
                    counts[4]+=1
                    C=list(comps(W))
                    assert any(c&nb[u] and not c&nb[v] for c in C)
                    assert any(c&nb[v] and not c&nb[u] for c in C)
                    assert any(c&nb[u] and c&nb[v] for c in C)
        got=False
        for y in bits(nb[u]&nb[v]):
            A=cy[H(1<<y)|X]
            if witness(A):
                A=next(C for C in comps(A) if C&X)
                assert witness(A) and d-r[A^X]-r[H(A^X)]==0
                got=True
        assert got==bool(zeros)
        counts[5]+=bool(zeros); counts[6]+=bool(ones and not zeros);counts[7]+=1
    return counts

if __name__=='__main__':
    total=[0]*8
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G): continue
        c=check(G)
        if c: total=[a+b for a,b in zip(total,c)]
    print('positive bases, independent sets, zero-defect connected witnesses, one-defect connected witnesses, cyclic-W one-defect witnesses, zero-defect edges, one-defect-only edges, edges:',total)
    for d in range(1,11):
        G=nx.path_graph(d+1); V,nb,H,comps,cy,r=data(G)
        assert sum(r[H(1<<i)]<d-1 for i in G)==d-1
    print('PASS; sharp paths P_2 through P_11')
