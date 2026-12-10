"""Independent exact Schur-response and entrance-budget check."""
import networkx as nx
import sympy as sp
Q=sp.Rational

def check(G):
    G=nx.convert_node_labels_to_integers(G); n=len(G)
    d=[G.degree(v) for v in G]; D=min(d); N=sum(d)
    c=sp.zeros(n)
    for u,v in G.edges():c[u,v]=c[v,u]=1/(1-Q(1,d[u])-Q(1,d[v]))
    L=sp.diag(*[sum(c[v,:]) for v in G])-c
    J=sp.ones(n)/n; F=(L+J).inv(method='DM')-J
    pi=sp.Matrix([Q(x,N) for x in d]); I=sp.eye(n)
    lev={tuple(sorted((u,v))):c[u,v]*(F[u,u]+F[v,v]-2*F[u,v]) for u,v in G.edges()}
    share={(u,v):c[u,v]/sum(c[u,:]) for u in G for v in G[u]}
    eta={}; loss=Q(0); mismatch=Q(0); higher=Q(0)
    for (u,v),w in lev.items():
        s,t=share[u,v],share[v,u]; ell=(s+t-2*s*t)/(1-s*t)
        eta[u,v]=w-ell; assert eta[u,v]>=0
        loss+=s+t-ell; mismatch+=(s-t)**2; higher+=s*t*ell
    Hdeg=sum(Q(1,x) for x in d); sumshare=sum(x*x for x in share.values())
    budget=sum(eta.values()); assert budget==loss-1
    assert budget+1+mismatch+higher==sumshare<=Q(D,D-1)*Hdeg
    q={}; Vtot=Q(0); Gap=Q(0); cuts=0; strict=0; cols=0; jensenloss=Q(0)
    for v in G:
        A=list(G[v]); k=d[v]; B=1-pi[v]; U=[u for u in G if u!=v and u not in A]
        cv=sp.Matrix([c[u,v] for u in A]); C=sp.diag(*cv); R=C.inv(); O=sp.ones(k,1)
        S=L.extract(A,A)-C; b=pi.extract(A,[0])
        if U:
            W=L.extract(U,U).inv(method='DM'); Z=L.extract(A,U)
            S-=Z*W*Z.T; b-=Z*W*pi.extract(U,[0])
        assert S==S.T and S*O==sp.zeros(k,1) and sum(b)==B and min(b)>=0
        assert all(S[i,j]<=0 for i in range(k) for j in range(k) if i!=j)
        T=C*(S+C).inv(method='DM'); H=C-T*C
        assert T*cv==cv and O.T*T==O.T and min(T)>=0
        assert H==H.T and H*O==sp.zeros(k,1) and all(H[i,j]<=0 for i in range(k) for j in range(k) if i!=j)
        assert (I[:k,:k]+S*R)*H==S
        for i,u in enumerate(A):
            q[v,u]=b[i]; cols+=1; e=tuple(sorted((u,v)))
            assert T[i,i]==lev[e] and H[i,i]==c[u,v]*(1-lev[e])
            # Independently reconstruct two-star projected energy using voltage vector.
            s,t=share[v,u],share[u,v]; spike=t*(1-s)/(1-s*t)
            sv=cv/sum(cv); ei=sp.eye(k)[:,i]; res=T[:,i]-((1-spike)*sv+spike*ei)
            assert sum(res)==0 and res[i]==eta[e]
            norm=c[u,v]*(res.T*R*res)[0]
            centered=T[:,i]-sv
            assert norm<=eta[e]
            assert c[u,v]*(centered.T*R*centered)[0]==norm+2*spike*eta[e]+spike**2*(1-s)
        p=T*b; x=p-B*O/k
        fp=F*(pi-I[:,v]); assert p==sp.Matrix([c[u,v]*(fp[u]-fp[v]) for u in A])
        variance=x.dot(x); Vtot+=variance
        components=list(nx.connected_components(G.subgraph([u for u in G if u!=v])))
        cut=Q(0); pc=sp.zeros(k,1)
        for comp in components:
            ids=[i for i,u in enumerate(A) if u in comp]; mass=sum(pi[u] for u in comp)
            assert ids and sum(p[i] for i in ids)==mass
            for i in ids:pc[i]=mass/len(ids)
            cut+=mass**2/len(ids)
        cut-=B**2/k; assert cut>=0 and H*pc==sp.zeros(k,1) and H.rank()==k-len(components)
        cuts+=int(bool(cut>0)); Hx=H*x; moment=x.dot(Hx); assert moment>=0
        last=variance
        for t in (Q(1,2*k),Q(1,k),Q(1),Q(3)):
            Cp=(R+t*sp.eye(k)).inv(); pp=Cp*(S+Cp).inv(method='DM')*b
            assert (sp.eye(k)+t*H)*pp==p
            g=x.dot(pp-B*O/k)
            assert cut<=g<=last and (1+t*max(cv))*(g-cut)>=variance-cut
            assert t*moment >= variance-g >= t*moment/(1+t*max(cv))
            assert (g==variance)==(Hx==sp.zeros(k,1))
            last=g
            if t==Q(1,k):
                Gap+=g; strict+=int(bool(g<variance))
                # Independent full network inverse for actual modified energy.
                Lp=L.copy()
                for i,u in enumerate(A):
                    z=Cp[i,i]-c[u,v]; Lp[u,u]+=z; Lp[v,v]+=z; Lp[u,v]-=z; Lp[v,u]-=z
                fplus=(Lp+J).inv(method='DM')*(pi-I[:,v]); assert pp==sp.Matrix([Cp[i,i]*(fplus[u]-fplus[v]) for i,u in enumerate(A)])
                source=pi-I[:,v]
                assert k*source.dot(fplus-fp)-B**2/k==g
        # Jensen slack with exact pairwise transfer-column distances.
        z=p-B*cv/sum(cv); jsl=B*sum(b[i]*(T[:,i]-cv/sum(cv)).dot(T[:,i]-cv/sum(cv)) for i in range(k))-z.dot(z)
        assert jsl==sum(b[i]*b[j]*(T[:,i]-T[:,j]).dot(T[:,i]-T[:,j]) for i in range(k) for j in range(i+1,k))>=0
        jensenloss+=jsl
    slack=sum((1-q[u,v]-q[v,u])*eta[u,v] for u,v in lev)
    assert all(q[u,v]+q[v,u]<=1 for u,v in lev) and slack>=0
    assert Q(D-2,D-1)*Vtot<=Gap<=Vtot
    return cols,cuts,strict

def main():
    totals=[0,0,0]; count=0
    for G in nx.graph_atlas_g():
        if len(G)<4 or not nx.is_connected(G) or min(dict(G.degree()).values())<3:continue
        totals=[x+y for x,y in zip(totals,check(G))];count+=1
    print('atlas',count,'columns,cut-positive targets,strict attenuation',totals,'PASS',flush=True)
    cases=[nx.complete_graph(9),nx.complete_bipartite_graph(4,7),nx.petersen_graph(),nx.cubical_graph(),nx.circular_ladder_graph(6),nx.random_regular_graph(4,12,seed=36)]
    G=nx.disjoint_union(nx.complete_graph(7),nx.complete_graph(7));G.add_edge(0,7);cases.append(G)
    G=nx.disjoint_union(nx.complete_graph(5),nx.complete_graph(8));G.add_edges_from([(0,5),(1,6)]);cases.append(G)
    G=nx.complete_bipartite_graph(3,10);G.add_edges_from([(3,4),(5,6),(7,8)]);cases.append(G)
    for G in cases:print('extra',len(G),G.number_of_edges(),check(G),'PASS',flush=True)
    print('networkx',nx.__version__,'sympy',sp.__version__,flush=True)
if __name__=='__main__':main()
