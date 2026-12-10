"""Independent exact rational audit of Q3 and closed block-family formulas.
Requires Python 3, networkx, sympy. No random seed or floating comparisons.
"""
from itertools import combinations
import networkx as nx
import sympy as sp
Q = sp.Rational


def ring(d,k):
    g=nx.Graph()
    for j in range(k):
        g.add_edges_from(((j,u),(j,v)) for u,v in combinations(range(d+1),2) if (u,v)!=(0,1))
        g.add_edge((j,1),((j+1)%k,0))
    return g


def chain(d,k):
    assert d%2==1
    g=nx.Graph()
    for j in range(k):
        g.add_edges_from(((j,u),(j,v)) for u,v in combinations(range(d+1),2) if (u,v)!=(0,1))
        if j: g.add_edge((j-1,1),(j,0))
    for cap,end in [('L',(0,0)),('R',(k-1,1))]:
        deleted={(0,1),(0,2)} | {(u,u+1) for u in range(3,d+2,2)}
        g.add_edges_from(((cap,u),(cap,v)) for u,v in combinations(range(d+2),2) if (u,v) not in deleted)
        g.add_edge((cap,0),end)
    return g


def arc_gap(g):
    # Head-target first hit, independently solve killed arc systems.
    a=[(u,v) for u in g for v in g[u]]; N=len(a); ix={x:i for i,x in enumerate(a)}
    P=sp.zeros(N)
    for i,(u,v) in enumerate(a):
        for w in g[v]:
            if w!=u:P[i,ix[v,w]]=Q(1,g.degree(v)-1)
    Z=(sp.eye(N)-P+sp.ones(N)/N).inv(method='DM')
    hit=Q(0); trace=Q(0)
    for v in g:
        outgoing=[ix[v,u] for u in g[v]]
        incoming={ix[u,v] for u in g[v]}
        live=[i for i in range(N) if i not in incoming]
        h=(sp.eye(len(live))-P.extract(live,live)).inv(method='DM')*sp.ones(len(live),1)
        hmap=dict(zip(live,h))
        # From initial vertex x != v, make one uniform step then count h.
        Hv=sum(Q(g.degree(x),N)*(1+sum(hmap.get(ix[x,u],0) for u in g[x])/g.degree(x)) for x in g if x!=v)
        hit+=Q(g.degree(v),N)*Hv
        trace+=sum(Z.extract(outgoing,outgoing))/g.degree(v)
    return hit-trace+1


def network(g):
    nodes=list(g); n=len(nodes); pos={v:i for i,v in enumerate(nodes)}
    deg=[g.degree(v) for v in nodes]; N=sum(deg); pi=sp.Matrix([Q(d,N) for d in deg])
    edges=[(pos[u],pos[v]) for u,v in g.edges()]
    R=[1-Q(1,deg[u])-Q(1,deg[v]) for u,v in edges]
    assert min(R)>0
    def inv(res):
        L=sp.zeros(n)
        for (u,v),r in zip(edges,res):
            c=1/r; L[u,u]+=c; L[v,v]+=c; L[u,v]-=c; L[v,u]-=c
        A=sp.zeros(n); A[:n-1,:n-1]=L[:n-1,:n-1].inv(method='DM')
        return A
    A0=inv(R); F=A0*pi
    shares=[0]*n
    for (u,v),r in zip(edges,R): shares[u]+=1/r;shares[v]+=1/r
    a=Q(1,min(deg)-1) if min(deg)!=max(deg) else Q(1,deg[0])
    ws=[]; sq=0
    for (u,v),r in zip(edges,R):
        w=(A0[u,u]+A0[v,v]-2*A0[u,v])/r
        p=(F[u]-F[v]-A0[u,v]+A0[v,v])/r
        q=(F[v]-F[u]-A0[v,u]+A0[u,u])/r
        s=1/(r*shares[u]); t=1/(r*shares[v]); ws.append(w)
        assert 0<=p and 0<=q and p+q==w<=1 and 0<s<=a and 0<t<=a
        assert w*(1-s*t)>=s+t-2*s*t
        assert (1+a)*w*w<=(1+3*a)*w-s-t
        sq+=p*p+q*q
    assert sum(ws)==n-1
    bound=(3*a*n-1-3*a)/(1+a)
    assert sq<=sum(w*w for w in ws)<=bound
    vals={}; corr=0
    for i,v in enumerate(nodes):
        b=pi.copy(); b[i]-=1
        Rs=[r+(Q(1,deg[i]) if i in e else 0) for e,r in zip(edges,R)]
        Ap=inv(Rs); f0=A0*b; fp=Ap*b
        E0=(b.T*f0)[0]; Ep=(b.T*fp)[0]
        g0=deg[i]*(Ep-E0)-(1-pi[i])**2/deg[i]
        p=[]; q=[]
        for (x,y),r,rp in zip(edges,R,Rs):
            if i==x or i==y:
                z=y if i==x else x
                p.append((f0[z]-f0[i])/r);q.append((fp[z]-fp[i])/rp)
        mu=(1-pi[i])/deg[i]
        assert len(p)==len(q)==deg[i] and min(p)>=0 and min(q)>=0
        assert sum(p)==sum(q)==1-pi[i]
        assert sum((x-mu)*(y-mu) for x,y in zip(p,q))==g0
        assert 0<=sum((x-mu)**2 for x in q)<=g0<=sum((x-mu)**2 for x in p)
        vals[v]=g0;corr+=deg[i]*mu**2
    gap=sum(vals.values())
    assert 0<=gap<=sq-corr<=bound-corr
    return gap,vals


def ring_formula(d,k):
    n=k*(d+1); R=Q(d-2,d); mu=Q(n-1,d*n)
    p0=Q(1,2)-Q(d-1,2*n)
    T=Q(d,d-1)*(p0-mu)**2*n*R/(n*R+1)
    B=Q((d-2)**2,2*d*(d+1)*(d*d-2))*Q(k-1,k)**2
    assert T==Q((d-2)**2,4*d*(d-1))*Q(k-1,k)**2*n*R/(n*R+1)
    return T,B,k*(2*T+(d-1)*B)


def chain_formula(d,k):
    b=d+1; c=d+2; n=k*b+2*c; mu=Q(n-1,d*n); l=Q(d-1,d-2)
    M=Q(n-c,n); S=M+Q(1,n)
    capT=Q(d,d-1)*(M-mu)**2
    capA=S*S/(d*(d-1)*(d+1)*(1+d*l))
    capC=Q(2,3)*M*M/((d-1)*d)+Q(d-3,3*d)*M*M/((d+2)*(1+(d+1)*l))
    ans={}
    for cap in ('L','R'):
        for u in range(c):ans[cap,u]=capT if u==0 else capA if u<3 else capC
    sym=Q((d-2)**2,2*d*(d+1)*(d*d-2))*Q(n-b,n)**2
    for j in range(k):
        s=c+j*b;t=c+(k-1-j)*b
        ans[j,0]=Q(d,d-1)*(Q(s,n)-mu)**2
        ans[j,1]=Q(d,d-1)*(Q(t,n)-mu)**2
        for u in range(2,b):ans[j,u]=Q((s-t)**2,2*n*n*d*(d-1))+sym
    terminal=2*Q(d,d-1)*k*((Q(n-b,2*n)-mu)**2+Q(b*b*(k*k-1),12*n*n))
    bulk=Q(k*b*b*(k*k-1),6*d*n*n)+k*(d-1)*sym
    caps=2*(capT+2*capA+(d-1)*capC)
    assert sum(ans.values())==terminal+bulk+caps
    return ans


def main():
    atlas=[g for g in nx.graph_atlas_g() if len(g)>=4 and nx.is_connected(g) and min(dict(g.degree()).values())>=3]
    for g in atlas:
        gap,vals=network(g)
        assert gap==arc_gap(g)
    print('atlas',len(atlas),'direct arc gap, energy, cross product and leverage PASS',flush=True)
    for d,k in [(3,2),(3,3),(3,10),(4,2),(4,5),(5,3),(6,3),(7,2),(8,2)]:
        g=ring(d,k); assert all(x==d for _,x in g.degree()) and nx.is_connected(g)
        gap,vals=network(g);T,B,D=ring_formula(d,k)
        assert all(vals[j,u]==(T if u<2 else B) for j in range(k) for u in range(d+1))
        assert gap==D
        if d<=4 and k<=3:assert arc_gap(g)==gap
        print('ring',d,k,'exact full gap',gap,'PASS',flush=True)
    for d,k in [(3,1),(3,2),(3,3),(3,5),(5,1),(5,3),(7,1),(7,3)]:
        g=chain(d,k);assert all(x==d for _,x in g.degree()) and nx.is_connected(g)
        gap,vals=network(g);pred=chain_formula(d,k)
        assert vals==pred and gap==sum(pred.values())
        if d==3 and k<=2:assert arc_gap(g)==gap
        print('chain',d,k,'exact full gap',gap,'PASS',flush=True)

if __name__=='__main__':main()
