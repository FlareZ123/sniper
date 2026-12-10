"""Exact diagnostics for the source-stub transfer lemma and template dual.
This is not a finite certificate for the infinite family of templates.
"""
from fractions import Fraction as Q
import random
import networkx as nx
from nb_global_density36 import inv
from nb_threshold_log36 import all_ports


def cycle_response(H,d):
    n=len(H);edges=list(H.edges());c=[1/(1-Q(1,d[u])-Q(1,d[v])) for u,v in edges]
    L=[[Q(0) for _ in range(n)] for _ in range(n)]
    for (u,v),w in zip(edges,c):
        L[u][u]+=w;L[v][v]+=w;L[u][v]-=w;L[v][u]-=w
    g=inv([r[1:] for r in L[1:]])
    G=[[Q(0)]*n]+[[Q(0)]+r for r in g]
    K=[[Q(i==j)*c[i]-c[i]*c[j]*(G[u][x]-G[u][y]-G[v][x]+G[v][y]) for j,(x,y) in enumerate(edges)] for i,(u,v) in enumerate(edges)]
    return edges,c,K


def check(H,b,D,a):
    n=len(H);d={v:H.degree(v)+b[v] for v in H};assert min(d.values())>=D>=3
    da=d[a];delta=Q(1,da*(da+1));cm=Q(D,D-2)
    dp=dict(d);dp[a]+=1;alpha={v:Q(v==a) for v in H}
    P=all_ports(H,alpha,d);Pp=all_ports(H,alpha,dp)
    e,c,K=cycle_response(H,d);ep,cp,Kp=cycle_response(H,dp);assert e==ep
    I=[i for i,(u,v) in enumerate(e) if a in (u,v)]
    star_sq=Q(0)
    for i in range(len(e)):
        for j in range(len(e)):
            assert Kp[i][j]-K[i][j]==-delta*sum(K[i][h]*Kp[h][j] for h in I)
    assert sum((Kp[i][j]-K[i][j])**2 for i in range(len(e)) for j in range(len(e)))<=delta**2*cm**4*da
    for v in H:
        I_v=[i for i,(x,y) in enumerate(e) if v in (x,y)]
        star_sq+=sum((Kp[i][j]-K[i][j])**2 for i in I_v for j in I_v)
        for i in I_v:
            x,y=e[i];u=x if y==v else y;sgn=1 if y==v else -1
            for X,KK,dd in ((P,K,d),(Pp,Kp,dp)):
                term=Q(0)
                for j in I_v:
                    r,t=e[j];w=r if t==v else t;sj=1 if t==v else -1
                    term+=sgn*sj*KK[i][j]*X[v,w,1]
                assert X[v,u,0]==X[v,u,1]+term/dd[v]
    assert star_sq<=2*delta**2*cm**4*da
    dif=[sum((Pp[v,u,mod]-P[v,u,mod])**2 for v in H for u in H[v]) for mod in (0,1)]
    assert dif[0]<=8*delta**2*cm**2*da
    assert dif[1]<=2*delta**2*da*(2*cm+cm**2/D)**2
    E=1+sum(P[v,u,0]*P[v,u,1] for v in H for u in H[v])-sum(Q(1,d[v]) for v in H)
    Ep=1+sum(Pp[v,u,0]*Pp[v,u,1] for v in H for u in H[v])-sum(Q(1,dp[v]) for v in H)
    assert (Ep-E)**2<=16*n
    return len(e)**2,2*sum(H.degree(v)**2 for v in H)


def main():
    rng=random.Random(364445);cases=0;entry=0;response=0
    for H in nx.graph_atlas_g():
        if len(H)<3 or not nx.is_connected(H) or list(nx.bridges(H)):continue
        if rng.randrange(5):continue
        for D in (3,6):
            b=[max(0,D-H.degree(v))+rng.randrange(4) for v in H]
            for a in sorted(set((0,len(H)//2,len(H)-1))):
                x,y=check(H,b,D,a);entry+=x;response+=y;cases+=1
    print('PASS',cases,'exact root/stub cases;',entry,'cycle resolvent entries;',response,'star response entries (including sums)')

if __name__=='__main__':main()
