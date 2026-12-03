"""Twin gated trees: exact construction, schedules and PSD nullity checks."""
from itertools import combinations
import networkx as nx
from psd_hybrid_fixed_excess_agent10 import F, pivots, process, check_entries


def family(a,b,h,e,t):
    assert min(a,b,h)>=1 and e>=0 and t>=2
    k=a+b+h+6+e
    s,w,w2,g1,g2,g3=range(6)
    A=list(range(6,6+a)); B=list(range(6+a,6+a+b))
    H=list(range(6+a+b,6+a+b+h)); P=list(range(k-e,k))
    G=nx.Graph(); G.add_nodes_from(range(k)); G.add_edges_from((s,z) for z in [w,w2]+H)
    def path(attachments):
        Q=list(range(len(G),len(G)+len(attachments)))
        G.add_nodes_from(Q); G.add_edges_from(zip(Q,Q[1:]))
        G.add_edges_from((z,y) for z,Y in zip(Q,attachments) for y in Y)
        return Q
    def pv(H,r): return [[z] for z in pivots(H,r)]
    for i,p in enumerate(P):
        starter=H[0] if i==0 else P[i-1]
        Q=path([[starter]]+pv([z for z in A+B+H if z!=starter],t)+[[p,s],[w,s]])
        if i==0: x=Q[0]
    vA,zA,vB=range(len(G),len(G)+3)
    G.add_edges_from([(vA,s),(vA,w),(vA,zA),(zA,s),(zA,w2),(vB,s),(vB,w),(vA,g3)])
    G.add_edges_from((zA,y) for y in H)
    first=[H[0]]+P[-1:]
    L=path([first]+pv(A+H[1:],t-1)+[z for p in B for z in [[p]]+pv(A+H,t-1)]+[[g1,s]])
    G.add_edges_from([(L[-1],vA),(L[-1],zA)])
    if not e: x=L[0]
    L=path([[g1]]+pv(B+H,t-1)+[z for p in A for z in [[p]]+pv(B+H,t-1)]+[[g2,s]])
    G.add_edge(L[-1],vB)
    for U,gate,v,delayed in [(A,g2,vA,zA),(B,g3,vB,None)]:
        for i,p in enumerate(U):
            Q=path([[gate if i==0 else U[i-1]]]+pv(U[i+1:]+H,t-1)+[[p,s]])
            G.add_edge(Q[-1],v)
            if delayed is not None: G.add_edge(Q[-1],delayed)
        Q=path([[U[-1]]]+pv(H,t-1)); G.add_edge(Q[-1],v)
    S=set(range(k)); T=S-{s}|{x}
    r=t-1; m=a+b+h
    n=k+3+F(a+h-1,r)+b*F(a+h,r)+1+(a+1)*F(b+h,r)+1
    n+=sum(F(h+j,r)+1 for j in range(a))+sum(F(h+j,r)+1 for j in range(b))+2*F(h,r)
    if e: n+=F(m-1,t)+2+(e-1)*(F(m,t)+2)
    assert n==len(G) and nx.is_connected(G)
    return G,S,T


def gram_complete(G,S,T):
    from sympy import Matrix, zeros, eye
    W=sorted(set(G)-S); roots=sorted(S); pos={z:i for i,z in enumerate(W)}
    lam=1+max(dict(G.subgraph(W).degree()).values())
    M=lam*eye(len(W))
    for x,y in G.subgraph(W).edges(): M[pos[x],pos[y]]=M[pos[y],pos[x]]=-1
    Y=M.inv(method='DM'); B=zeros(len(W),len(S))
    for z in set(G[0])-S: B[pos[z],0]=1
    u=Y*B[:,0]; assert all(z>0 for z in u)
    for j in roots[1:]:
        N=sorted(set(G[j])-S); assert N
        for z in N: B[pos[z],j]=1
        if not G.has_edge(0,j):
            assert len(N)>=2
            B[pos[N[-1]],j]=-sum(u[pos[z]] for z in N[:-1])/u[pos[N[-1]]]
    C=B.T*Y*B; J=G.copy()
    for i,j in combinations(roots,2):
        if i==0: assert bool(C[i,j])==G.has_edge(i,j)
        if C[i,j]: J.add_edge(i,j)
        elif J.has_edge(i,j): J.remove_edge(i,j)
    for Q in (S,T): assert [set(r) for r in process(G,Q)]==[set(r) for r in process(J,Q)]
    return J


def main():
    cases=grams=entries=0
    for a in range(1,5):
        for b in range(1,5):
            for h in range(1,4):
                for e in range(3):
                    for t in (2,3,4):
                        G,S,T=family(a,b,h,e,t); fast,slow=process(G,S),process(G,T)
                        assert fast and slow and len(fast)<=t,(a,b,h,e,t)
                        assert len(S&T)==len(S)-1
                        assert [len(r) for r in slow]==[1]*(len(G)-len(S)-e-1)+[e+1],(a,b,h,e,t,[len(r) for r in slow])
                        entries+=check_entries(G,S,T,fast,slow); cases+=1
                        if a+b+h<=4 and e<=1 and t==2:
                            gram_complete(G,S,T); grams+=1
    print(f'PASS {cases} twin-gate schedules, {entries} first-entry checks, {grams} rational Gram completions')

if __name__=='__main__': main()
