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
    h=[H(s) for s in range(V+1)]
    connected=[s for s in range(1,V+1) if cy[s]==s and len(list(comps(s)))==1]
    circ=[s for s in connected if r[s]==s.bit_count()-1 and all(r[s^(1<<i)]==s.bit_count()-1 for i in bits(s))]
    num=mod=disconnected=triangle=projections=tri_cases=0
    for C in connected:
        assert r[C]+r[h[C]]==d
        for S in range(V+1):
            U=C|S; a=r[h[C]|h[S]]-r[h[S]]-r[U]+r[C]
            defect=d-r[U]-r[h[U]]
            assert 0<=a<=defect,(C,S,a,defect)
            if cy[U]==U and len(list(comps(U)))==1:
                assert a==0
                assert r[h[C]]+r[h[S]]==r[h[C]|h[S]]+r[h[U]]
                mod+=1
            if S in connected:
                assert r[h[C]|h[S]]==d-r[C]-r[S]+r[U]
                assert (r[U]==r[C]+r[S])==(r[h[C]|h[S]]==d)
                if C<S and r[U]==r[C]+r[S] and len(list(comps(U)))==1:
                    disconnected+=1
                    if C in circ and S in circ:
                        for u,v in G.edges():
                            X=(1<<u)|(1<<v)
                            if C&X!=X:continue
                            if not (S&nb[u]&nb[v]):continue
                            triangle+=1
            num+=1
    for u,v in G.edges():
        X=(1<<u)|(1<<v)
        candidates=[c for c in circ if c&X==X]
        if not candidates: continue
        for C in candidates:
            if C&nb[u]&nb[v]: continue
            L=h[C]; F=L|(C^X)
            classes=[]
            for t in bits(nb[u]&nb[v]):
                b=1<<t
                if any(c& (X|b)==X|b for c in circ): continue
                assert not C&b and not L&b
                assert r[F|b]==d and r[F]==d-1
                parts=[]
                sub=C^X
                k=sub
                while True:
                    P=k|(1<<u); Q=C^P
                    if r[L|P|b]==r[L|P] and r[L|Q|b]==r[L|Q]: parts.append(P)
                    if not k: break
                    k=(k-1)&sub
                assert len(parts)==1,(C,u,v,t,parts)
                for P,T in classes:
                    if P==parts[0]: assert r[L|T|b]==r[L]+1
                classes.append((parts[0],b)); projections+=1
            assert len({P for P,T in classes})<=2**(C.bit_count()-2)
        for A in connected:
            if A&X!=X or r[A]!=r[A^X]+1: continue
            for t in bits(A&nb[u]&nb[v]):
                b=1<<t
                if any(c& (X|b)==X|b and c&A==c for c in circ): continue
                assert any(c&A==c and q&A==q and not c&q and c&X==X and q&b and r[c|q]==r[c]+r[q] for c in circ for q in circ)
                tri_cases+=1
    return num,mod,disconnected,triangle,projections,tri_cases

if __name__=='__main__':
    count=0;z=[0]*6
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        a=check(G)
        if a is not None:
            count+=1;z=[x+y for x,y in zip(z,a)]
    print('positive atlas',count,'pairs, modular, rank-additive connected unions, independent circuit triangles, projected no-triple instances, independent-circuit triangle witnesses:',z)
    for g6 in [b'H`^PHyG',b'J@~OHz?Ge@?']:
        G=nx.from_graph6_bytes(g6); print(g6,check(G))
