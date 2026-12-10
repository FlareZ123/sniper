"""Exact rational checks for NBRW vertex Kemeny gap (A72).
Requires NetworkX and SymPy. Literal arc transitions; no reduced-network
identities assumed in construction of hitting times or first-return ports.
"""
import networkx as nx
from sympy import Rational as Q, eye, zeros, ones


def inverse(M):
    return M.inv(method='DM')


def psd(M):
    # Exact symmetric elimination; a zero diagonal in a PSD matrix forces
    # its whole row to be zero. No floating eigenvalue thresholds.
    if M != M.T:
        return False
    M = M.copy()
    while M.rows:
        a = M[0,0]
        v = M[1:,0]
        if a < 0 or (a == 0 and any(v)):
            return False
        M = M[1:,1:] if a == 0 else M[1:,1:] - v*v.T/a
    return True


def audit(g):
    arcs = [(x,y) for u,v in g.edges for x,y in [(u,v),(v,u)]]
    q = len(arcs); n=len(g)
    ind = {e:i for i,e in enumerate(arcs)}
    P=zeros(q)
    for i,(u,v) in enumerate(arcs):
        for w in g[v]:
            if w!=u:
                P[i,ind[v,w]]=Q(1,g.degree(v)-1)
    J=ones(q,q)/q
    Z=inverse(eye(q)-P+J)
    gap=0; gap_trace=0; hit=0; lower=0; upper=0
    for v in g:
        A=[i for i,(x,y) in enumerate(arcs) if x==v]
        B=[i for i,(x,y) in enumerate(arcs) if x!=v]
        d=len(A); unit=ones(d,1); D=(ones(d)-eye(d))/(d-1)
        N=inverse(eye(len(B))-P.extract(B,B))
        h=N*ones(len(B),1)
        r=unit+P.extract(A,B)*h
        assert sum(r)==q
        H=sum(h)/q
        G=Z.extract(A,A)
        assert G.T*unit==D*G*unit
        delta=r-Q(q,d)*unit
        local=Q(d,q)*(H+1)-sum(G)/d
        energy=Q(d,q*q*(d-1))*(delta.T*G*delta)[0]
        assert local==energy
        # First return to outgoing target arcs, with the next departure included.
        E=P.extract(A,A)+P.extract(A,B)*N*P.extract(B,A)
        U=E*inverse(D) # remove the final target scatter
        assert U==U.T and U*unit==unit and all(x>=0 for x in U)
        C=(d-1)*eye(d)+U
        assert local==Q(d,q*q)*(delta.T*inverse(C)*delta)[0]
        # Identify precisely the ports whose degree-two paths go to a branch.
        branch=[]
        for j,i in enumerate(A):
            x,y=arcs[i]
            while y!=v and g.degree(y)==2:
                x,y=y,next(w for w in g[y] if w!=x)
            if y!=v: branch.append(j)
        Ubr=U.extract(branch,branch)
        assert psd(Ubr+eye(len(branch))/2)
        variance=sum(x*x for x in delta)
        assert local>=Q(1,q*q)*variance # spectral lower bound, even d=2
        assert 0<=local<=1-Q(1,d)
        assert (local==0)==(variance==0)
        gap+=local; hit+=Q(d,q)*H; gap_trace+=sum(G)/d
        lower+=variance/(q*q); upper+=1-Q(1,d)
    assert gap==hit-(gap_trace-1)
    assert lower<=gap<=upper<n
    # Graph-only uniform-return criterion.  Adjacent degree-two vertices
    # obstruct uniformity; otherwise test weighted tree edge probabilities.
    if any(g.degree(u)==g.degree(v)==2 for u,v in g.edges):
        assert gap>0
    else:
        L=zeros(n)
        for u,v in g.edges:
            R=1-Q(1,g.degree(u))-Q(1,g.degree(v))
            c=1/R
            L[u,u]+=c; L[v,v]+=c; L[u,v]-=c; L[v,u]-=c
        Lplus=inverse(L+ones(n)/n)-ones(n)/n
        criterion=all((Lplus[u,u]+Lplus[v,v]-2*Lplus[u,v]) /
                      (1-Q(1,g.degree(u))-Q(1,g.degree(v))) ==
                      Q(1,g.degree(u))+Q(1,g.degree(v))-Q(2,q)
                      for u,v in g.edges)
        assert criterion==(gap==0)
    return gap


def barbell(L):
    # Two triangles, joined at distinguished vertices by a path of L edges.
    g=nx.Graph([(0,1),(1,2),(2,0),(L+2,L+3),(L+3,L+4),(L+4,L+2)])
    path=[0]+list(range(3,L+2))+[L+2]
    g.add_edges_from(zip(path,path[1:]))
    assert len(g)==L+5 and g.number_of_edges()==L+6
    return g


def main():
    # Every connected unlabeled min-degree-two noncycle graph through six vertices.
    graphs=[g for g in nx.graph_atlas_g() if 3<=len(g)<=6 and nx.is_connected(g)
            and min(dict(g.degree()).values())>=2 and max(dict(g.degree()).values())>2]
    strict=0; vertices=0
    for g in graphs:
        strict+=int(bool(audit(g)>0)); vertices+=len(g)
    print('PASS atlas:',len(graphs),'graphs,',vertices,'targets,',strict,'strict gaps',flush=True)
    for L in range(1,13):
        gap=audit(barbell(L))
        bound=Q(L*(L-1)*(L-2),6*(L+6)**2)
        assert gap>=bound
        print('barbell',L,'gap',gap,'path lower bound',bound,flush=True)

if __name__=='__main__':
    main()
