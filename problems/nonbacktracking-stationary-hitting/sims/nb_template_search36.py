"""Floating-point search for violations of the hub-cap entrance dual.
This is a discovery diagnostic, not a certificate of any infinite range.
Exact confirm of any promising violating template is a separate step.
"""
from itertools import combinations_with_replacement
import random
import numpy as np
import networkx as nx


def coeff(D):
    z=1/D;s=1-2*z;r=1-z-1/(D+1);t=D*r+s
    A=D/(D+1)+(D-1)*s*s/(t*(t+1))
    rho=((1-z)+(D-2)*A)/(D*D-D-1);lam=(D+1)*rho-A
    return rho,lam


def values(H,b):
    q=len(H);M=nx.to_numpy_array(H,nodelist=list(range(q)));d=M.sum(axis=1)+np.array(b)
    R=1-1/d[:,None]-1/d[None,:];C=M/R
    L=np.diag(C.sum(axis=1))-C
    # Pseudoinverse by shifting the zero mode. Compute all base port roots.
    G=np.linalg.inv(L+np.ones((q,q))/q)
    J=np.zeros(q)
    for v in range(q):
        I=np.flatnonzero(M[v]);c=C[v,I];p=c[:,None]*(G[I,:]-G[v,:]-(G[I,v]-G[v,v])[:,None])
        # For edge flow inward at v the sign above is positive.
        B=np.eye(q)[I]-np.eye(q)[v];K=np.diag(c)-(c[:,None]*(B@G@B.T))*c[None,:]
        pp=np.linalg.solve(np.eye(len(I))+K/d[v],p)
        J+=np.sum(p*pp,axis=0)
    return 1+J-np.sum(1/d)


def search():
    best={D:(-1e9,None) for D in (3,4,5,6,8,10)};count={D:0 for D in best}
    rng=random.Random(36404)
    def evaluate(H,D,b):
        k=sum(b);q=len(H)
        if k<1:return
        E=values(H,b);rho,lam=coeff(D);U=rho*q+lam*(k-2)
        a=max((i for i in range(q) if b[i]),key=lambda i:E[i]);v=E[a]-U
        count[D]+=1
        # Ignore the already known tight cap to detect genuinely new types.
        if k==1 and q==D+1 and nx.is_isomorphic(H,nx.complete_graph(q)):return
        if v>best[D][0]:
            best[D]=(v,(q,k,b,a,nx.to_graph6_bytes(H,header=False).decode().strip(),E[a],U))
        if v>1e-8:
            print('VIOLATION',D,v,best[D][1],flush=True)
    for H in nx.graph_atlas_g():
        q=len(H)
        if q<3 or not nx.is_connected(H) or list(nx.bridges(H)):continue
        for D in best:
            base=[max(0,D-H.degree(i)) for i in range(q)]
            if sum(base)>2*q+3:
                evaluate(H,D,base);continue
            evaluate(H,D,base)
            # Include every extra stub up to 2 on q<=6, one on larger graphs;
            # more profiles are sampled separately.
            for k in range(1,3 if q<=6 else 2):
                for loc in combinations_with_replacement(range(q),k):
                    b=base.copy()
                    for i in loc:b[i]+=1
                    evaluate(H,D,b)
            for _ in range(2):
                b=[x+rng.randrange(3) for x in base];evaluate(H,D,b)
    print('ATLAS',count,best,flush=True)
    for i in range(1800):
        D=rng.choice(list(best));q=rng.randrange(max(8,D+1),32);p=rng.uniform(0.06,0.9)
        H=nx.gnp_random_graph(q,p,seed=rng.randrange(2**32))
        H.add_edges_from((v,(v+1)%q) for v in range(q))
        if i%3==0:
            # Clique/necklace bottlenecks with variable bead size.
            H=nx.disjoint_union_all([nx.complete_graph(D+1) for _ in range(rng.randrange(2,7))]);q=len(H);s=D+1;m=q//s
            for j in range(m):H.add_edge(j*s,((j+1)%m)*s);H.add_edge(j*s+1,((j+1)%m)*s+1)
        b=[max(0,D-H.degree(v)) for v in H]
        for _ in range(rng.randrange(1,5)):b[rng.randrange(q)]+=1
        evaluate(H,D,b)
    print('FINAL',count,best,flush=True)

if __name__=='__main__':search()
