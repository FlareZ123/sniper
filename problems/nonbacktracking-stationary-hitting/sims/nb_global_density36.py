"""Exact supplementary diagnostics for the global high-D component-dual theorem.
This tests the weighted forest identity, artificial-stub leverage bound,
cut/chain budget inequalities, and dense-component estimates. The manuscript
proves the infinite ranges; this is not an exhaustive graph search.
Dependencies: networkx, Python standard library. Seed fixed.
"""
from fractions import Fraction as Q
from itertools import combinations
import random
import networkx as nx


def det(A):
    n=len(A); a=[list(map(Q,row)) for row in A]; d=Q(1)
    for i in range(n):
        j=next((j for j in range(i,n) if a[j][i]),None)
        if j is None:return Q(0)
        if i!=j:a[i],a[j]=a[j],a[i];d=-d
        v=a[i][i];d*=v
        for j in range(i+1,n):
            if a[j][i]:
                f=a[j][i]/v
                for k in range(i+1,n):a[j][k]-=f*a[i][k]
    return d


def inv(A):
    n=len(A);a=[list(map(Q,row))+[Q(i==j) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        j=next(j for j in range(i,n) if a[j][i]);a[i],a[j]=a[j],a[i]
        v=a[i][i];a[i]=[x/v for x in a[i]]
        for j in range(n):
            if j!=i and a[j][i]:
                f=a[j][i];a[j]=[x-f*y for x,y in zip(a[j],a[i])]
    return [r[n:] for r in a]


def weighted(H,b):
    q=len(H);d=[H.degree(i)+b[i] for i in range(q)];D=min(d)
    assert D>=3 and nx.is_connected(H) and not list(nx.bridges(H))
    E=list(H.edges());c={(i,j):1/(1-Q(1,d[i])-Q(1,d[j])) for i,j in E}
    for i,j in E:c[j,i]=c[i,j]
    C=[sum(c[i,j] for j in H[i]) for i in range(q)]
    S=[C[i]+b[i] for i in range(q)];A=sum(1/x for x in S)
    B=sum(c[i,j]/(S[i]*S[j]) for i,j in E);m0=sum(Q(b[i])/S[i] for i in range(q))
    W=q+sum(b);sigma=Q(1,D-2);cm=Q(D,D-2)
    assert 2*B<=A<=Q(q,D) and m0<=Q(sum(b),D)
    L=[[C[i] if i==j else -c.get((i,j),0) for j in range(q)] for i in range(q)]
    G=inv([row[1:] for row in L[1:]])
    G=[[Q(0)]*q]+[[Q(0)]+row for row in G]
    R=[[G[i][i]+G[j][j]-2*G[i][j] for j in range(q)] for i in range(q)]
    X=Q(0);extra=Q(0);loss=Q(0);sumw=Q(0)
    for i,j in E:
        s,t=c[i,j]/S[i],c[i,j]/S[j];ell=(s+t-2*s*t)/(1-s*t)
        w=c[i,j]*R[i][j]
        assert 0<=ell<=w<=1
        X+=w*w/c[i,j];extra+=w-ell;loss+=s+t-ell;sumw+=w
    assert sumw==q-1 and extra==m0-1+loss
    assert X<=cm*(A+2*B)+(1+2*sigma)*(m0-1+2*cm*B)
    if D>=4:assert X<=A+4*B+m0-1+Q(20*W,D*D)
    for i,j in combinations(range(q),2):
        assert R[i][j]>=(1-sigma)*(1/S[i]+1/S[j])
    def tree(V):
        V=tuple(V)
        if len(V)==1:return Q(1)
        J=V[1:]
        return det([[sum(c.get((i,h),0) for h in V) if i==j else -c.get((i,j),0) for j in J] for i in J])
    Z=tree(range(q));assert Z>0
    F=Q(0);counts=[[Q(0)]*q for _ in range(q)]
    # Each two-forest represented by its side not containing root 0.
    for mask in range(1,1<<(q-1)):
        U=[i for i in range(1,q) if mask>>(i-1)&1];V=[i for i in range(q) if i not in U]
        w=tree(U)*tree(V)/Z;F+=w
        for i in U:
            for j in U:counts[i][j]+=w
    assert counts==G
    for a in range(q):
        Y=sum(c[i,j]*(R[a][i]-R[a][j])**2 for i,j in E)
        J=sum(c[i,j]*((R[i][j]+R[a][i]-R[a][j])**2+(R[i][j]+R[a][j]-R[a][i])**2)/4 for i,j in E)
        assert 4*F==X+3*Y and 3*J==X+2*F
    assert F<=Q(q-1,2)
    return q,D,W,X,F,c,L,G,R


def cuts(H,T,b,D):
    q=len(H);W=q+sum(b);data=[]
    T=T.copy()
    for i,j in list(T.edges()):
        T.remove_edge(i,j);U=nx.node_connected_component(T,i);T.add_edge(i,j)
        k=nx.cut_size(H,U);t=min(len(U),q-len(U));assert k>=2
        data.append((k,t))
    for x in {k for k,t in data if 3*k<=D}|{Q(D,3)}:
        N=sum(k<=x for k,t in data)
        assert (D+1-2*x)*N<=W-D-1
    count=0
    for M in (1,2,4,8):
        for L0 in (1,2,4):
            if D<32*L0:continue
            N=sum(k<=L0*D and t>M for k,t in data)
            assert N<=(1+4*L0)*(Q(2*q,M+1)+Q(4*q,D))+Q(4*sum(b),D)
            count+=1
    return count


def dense(H,b,D):
    q=len(H);k=sum(b);m=q-D-1+k;d=[H.degree(i)+b[i] for i in range(q)]
    assert q>=D+1 and q+k<Q(5*D,4) and min(d)>=D
    c={(i,j):1/(1-Q(1,d[i])-Q(1,d[j])) for i,j in H.edges()}
    for i,j in list(c):c[j,i]=c[i,j]
    E=Q(1)-sum(Q(1,x) for x in d)
    a=0
    for v in range(q):
        if v==a:continue
        J=[i for i in range(q) if i!=v]
        def ports(mod):
            w=lambda i,j: (1/(1/c[i,j]+mod*Q(1,d[v])) if v in (i,j) else c[i,j])
            A=[[sum(w(i,h) for h in H[i]) if i==j else -w(i,j) if H.has_edge(i,j) else Q(0) for j in J] for i in J]
            f=inv(A);col=J.index(a);p=[w(i,v)*f[J.index(i)][col] for i in H[v]]
            assert min(p)>=0 and sum(p)==1
            return p
        p,pp=ports(0),ports(1);h=H.degree(v)
        assert sum((u-Q(1,h))**2 for u in p)<=(Q(1,q)+Q(20*(m+1),D*D))**2
        E+=sum(u*w for u,w in zip(p,pp))
    assert E<=1+Q(167*(m+1),D*D)
    return E


def main():
    rng=random.Random(364444);N=roots=trees=packing=0
    for H in nx.graph_atlas_g():
        if len(H)<3 or not nx.is_connected(H) or list(nx.bridges(H)):continue
        D=rng.choice((3,4,6,12,32,64,100));b=[max(0,D-H.degree(i))+rng.randrange(3) for i in H]
        q,D,W,*_=weighted(H,b);N+=1;roots+=q
        for a in sorted(set((0,q//2,q-1))):
            T=nx.bfs_tree(H,a).to_undirected();packing+=cuts(H,T,b,D);trees+=1
    # Nontrivial large-side chain with boundary stubs, plus dense near-minimal blocks.
    H=nx.cycle_graph(120);D=64;b=[D-2]*len(H)
    for a in (0,30,60):packing+=cuts(H,nx.bfs_tree(H,a).to_undirected(),b,D);trees+=1
    H=nx.disjoint_union_all([nx.complete_graph(17) for _ in range(8)])
    for i in range(8):H.add_edge(17*i,17*((i+1)%8));H.add_edge(17*i+1,17*((i+1)%8)+1)
    D=64;b=[max(0,D-H.degree(i)) for i in H]
    for a in (0,17,51):packing+=cuts(H,nx.bfs_tree(H,a).to_undirected(),b,D);trees+=1
    denseN=0
    for D in (10,12,16,20,24):
        for s in (0,1,2):
            q=D+1+s;H=nx.complete_graph(q);b=[0]*q
            if s: H.remove_edge(0,1)
            elif q+2<Q(5*D,4):H.remove_edge(0,1);b[0]=b[1]=1
            else:b[0]=1
            if q+sum(b)<Q(5*D,4):dense(H,b,D);denseN+=1
    print('PASS',N,'weighted bridgeless graphs,',roots,'rooted forest identities,',trees,'tree cut budgets,',packing,'packing bounds,',denseN,'dense cases')

if __name__=='__main__':main()
