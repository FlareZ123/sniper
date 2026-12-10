"""Exact rational checks for the Critic's degree-sensitive Q3 bound.
Run: python nb_leverage_critic.py (requires networkx, sympy).
"""
import networkx as nx
import sympy as sp
from itertools import combinations
Q = sp.Rational


def regular_chain(d, k):
    assert d >= 3 and d % 2 == 1 and k >= 1
    G = nx.Graph()
    caps = []
    for tag in ('L', 'R'):
        C = [(tag, i) for i in range(d + 2)]
        G.add_edges_from(combinations(C, 2))
        G.remove_edge(C[0], C[1]); G.remove_edge(C[0], C[2])
        for i in range(3, d + 2, 2):
            G.remove_edge(C[i], C[i + 1])
        caps.append(C[0])
    ends = []
    for j in range(k):
        B = [(j, i) for i in range(d + 1)]
        G.add_edges_from(combinations(B, 2)); G.remove_edge(B[0], B[1])
        ends.append((B[0], B[1]))
    G.add_edge(caps[0], ends[0][0]); G.add_edge(ends[-1][1], caps[1])
    for j in range(k - 1): G.add_edge(ends[j][1], ends[j + 1][0])
    assert nx.is_connected(G) and all(t == d for _, t in G.degree())
    return G, ends



def regular_ring(d,k):
    G=nx.Graph()
    for j in range(k):
        B=[(j,i) for i in range(d+1)]
        G.add_edges_from(combinations(B,2));G.remove_edge(B[0],B[1])
    for j in range(k):G.add_edge((j,1),((j+1)%k,0))
    assert nx.is_connected(G) and all(t==d for _,t in G.degree())
    return G

def electrical(G):
    vs = list(G); n = len(vs); ds = dict(G.degree()); N = sum(ds.values())
    pi = sp.Matrix([Q(ds[v], N) for v in vs]); idx = {v: i for i,v in enumerate(vs)}
    edges = [(idx[u], idx[v]) for u,v in G.edges()]; d = [ds[v] for v in vs]
    R = [1-Q(1,d[u])-Q(1,d[v]) for u,v in edges]
    assert min(R)>0
    def inverse(res):
        L = sp.zeros(n)
        for (u,v), r in zip(edges, res):
            c=1/r; L[u,u]+=c; L[v,v]+=c; L[u,v]-=c; L[v,u]-=c
        A = sp.zeros(n); A[:n-1,:n-1]=L[:n-1,:n-1].inv(method='DM')
        return A
    A=inverse(R); F=A*pi
    W=[]; shares=[0]*n
    for (u,v), r in zip(edges,R): shares[u]+=1/r; shares[v]+=1/r
    a=Q(1,d[0]) if len(set(d))==1 else Q(1,min(d)-1)
    sq=0
    for (u,v),r in zip(edges,R):
        w=(A[u,u]+A[v,v]-2*A[u,v])/r; W.append(w)
        p=(F[u]-F[v]-A[u,v]+A[v,v])/r
        q=(F[v]-F[u]-A[v,u]+A[u,u])/r
        s=1/(r*shares[u]); t=1/(r*shares[v])
        assert 0<=p and 0<=q and p+q==w and 0<=w<=1
        assert s<=a and t<=a and w*(1-s*t)>=s+t-2*s*t
        assert (1+a)*w*w <= (1+3*a)*w-s-t
        sq+=p*p+q*q
    assert sum(W)==n-1
    Kbound=3*a*n/(1+a)-(1+3*a)/(1+a)
    assert sq<=sum(w*w for w in W)<=Kbound
    corr=sum((1-pi[v])**2/d[v] for v in range(n))
    gamma=[]
    for v in range(n):
        b=pi.copy();b[v]-=1
        plus=inverse([r+(Q(1,d[v]) if v in e else 0) for e,r in zip(edges,R)])
        gamma.append(d[v]*(b.T*(plus-A)*b)[0]-(1-pi[v])**2/d[v])
    Delta=sum(gamma)
    assert all(x>=0 for x in gamma) and Delta<=sq-corr<=Kbound-corr
    return Delta, Kbound-corr, dict(zip(vs,gamma))


def arc_gap(G):
    arcs=[e for u,v in G.edges() for e in ((u,v),(v,u))]; N=len(arcs)
    ix={e:i for i,e in enumerate(arcs)}; P=sp.zeros(N)
    for i,(u,v) in enumerate(arcs):
        for w in G[v]:
            if w!=u:P[i,ix[v,w]]=Q(1,G.degree(v)-1)
    Z=(sp.eye(N)-P+sp.ones(N)/N).inv(method='DM'); hit=0; trace=0
    for v in G:
        A=[ix[v,w] for w in G[v]]; d=len(A)
        # Direct killed-chain first hit, zero on target arcs.
        B=[i for i in range(N) if i not in A]
        h=(sp.eye(len(B))-P.extract(B,B)).inv(method='DM')*sp.ones(len(B),1)
        hit+=Q(d,N)*sum(h)/N
        trace+=sum(Z.extract(A,A))/d
    return hit-trace+1


def main():
    count=0
    for G in nx.graph_atlas_g():
        if len(G)<4 or not nx.is_connected(G) or min(dict(G.degree()).values())<3:continue
        delta,bound,_=electrical(G)
        assert arc_gap(G)==delta
        count+=1
    print('Exact graph-atlas graphs (order <= 7, min degree >= 3):',count,'PASS')
    for d,k in [(3,3),(3,5),(5,3),(7,3)]:
        G,ends=regular_chain(d,k); n=len(G)
        delta,bound,gamma=electrical(G)
        b=d+1; c=d+2
        lower=0
        for j,(u,v) in enumerate(ends):
            for x,s in [(u,c+j*b),(v,c+(k-1-j)*b)]:
                p=(Q(s)+Q(1,d))/n
                expected=Q(d,d-1)*(p-Q(1,d))**2
                assert gamma[x]==expected
                lower+=expected
        assert Q(n,72*d)<=lower<=delta<=bound
        if d==3 and k==3:assert arc_gap(G)==delta
        print(f'd={d}, k={k}, n={n}: exact boundary contributions and global bounds PASS; gap={float(delta):.6g}')

    for d,k in [(3,10),(4,10),(6,10)]:
        G=regular_ring(d,k); n=len(G)
        delta,bound,gamma=electrical(G)
        assert all(gamma[j,i]>=Q(1,144) for j in range(k) for i in (0,1))
        assert Q(n,96*d)<=delta<=bound
        print(f'ring d={d}, k={k}, n={n}: exact terminal/global lower bounds PASS; gap={float(delta):.6g}')

if __name__=='__main__':main()
