"""Exact rational cochain construction and modular rank checks for block graphs."""
from fractions import Fraction as Q
import networkx as nx
import itertools as it
import random

P=1000003
def rankmod(A):
    A=[list(map(lambda x:x%P,row)) for row in A]
    if not A:return 0
    m,n=len(A),len(A[0]);r=0
    for j in range(n):
        k=next((k for k in range(r,m) if A[k][j]),None)
        if k is None:continue
        A[r],A[k]=A[k],A[r]
        a=pow(A[r][j],-1,P)
        A[r]=[(x*a)%P for x in A[r]]
        for k in range(r+1,m):
            a=A[k][j]
            if a:A[k]=[(x-a*y)%P for x,y in zip(A[k],A[r])]
        r+=1
        if r==m:break
    return r

def verify_circuit(F,w,v):
    n=len(F);edges=sorted(tuple(sorted(e)) for e in F.edges())
    assert set(v)==set(edges) and all(v.values())
    def edgeval(i,j):
        return v.get((i,j),0) if i<j else -v.get((j,i),0)
    A=[]
    for i in range(n):
        if sum(w[j]*edgeval(i,j) for j in F[i])==1:
            A.append([(w[b] if i==a else -w[a] if i==b else 0)
                      for a,b in edges])
    for i,j,k in it.combinations(range(n),3):
        if edgeval(i,j)+edgeval(j,k)+edgeval(k,i)==0:
            A.append([(1 if e in ((i,j),(j,k)) else -1 if e==(i,k) else 0)
                      for e in edges])
    assert rankmod(A)==len(edges)

def half_aux(groups,src_order,snk_order,w,allv):
    y={};p=len(src_order);assert p==len(snk_order)
    for ii,g in enumerate(src_order):
        for jj,h in enumerate(snk_order):
            if ii+jj>=p-1:
                for a,b in it.product(groups[g],groups[h]):
                    y[a,b]=1;y[b,a]=-1
    D={i:sum(w[j]*y.get((i,j),0) for j in allv) for i in allv}
    W=sum(w[i] for i in allv)
    c={(i,j):Q(y.get((i,j),0))-Q(D[i]-D[j],W) for i,j in it.permutations(allv,2)}
    return D,c

def base_h(B,q,w):
    W=sum(w[i] for i in B)
    return {(i,j):(q[i]-q[j])/W for i,j in it.permutations(B,2)}

def port_block(B,r,q,w,alpha):
    assert q[r]<0 and all(q[i]>0 for i in B if i!=r) and alpha>0
    h=base_h(B,q,w)
    if len(B)==2:return h
    W=sum(w[i] for i in B)
    L=sorted((i for i in B if i!=r),key=lambda i:(-q[i],i))
    p=len(L)//2
    groups=[[i] for i in L]
    src=list(range(p));snk=list(reversed(range(p,2*p)))
    D,c=half_aux(groups,src,snk,w,B)
    a=max((i for i in L if D[i]>0),key=lambda i:(q[i]-q[r])/D[i])
    t=(W*alpha+q[a]-q[r])/D[a]
    v={e:h[e]+t*c[e] for e in h}
    assert v[r,a]==alpha and all(v.values())
    assert all(sum(w[j]*v[i,j] for j in B if j!=i)==q[i] for i in B)
    return v

def block_circuit(F,w):
    blocks=[set(B) for B in nx.biconnected_components(F) if len(B)>=2]
    assert len(blocks)>=2
    arts=set(nx.articulation_points(F))
    B0=next(B for B in blocks if len(B&arts)==1)
    r=next(iter(B0&arts));b=min(B0-{r})
    Qs={};roots={}
    for B in blocks:
        K=F.copy();K.remove_edges_from(it.combinations(B,2))
        d={i:set(nx.node_connected_component(K,i)) for i in B}
        assert sum(len(v) for v in d.values())==len(F)
        u=next(i for i in B if b in d[i])
        roots[frozenset(B)]=u
        q={i:Q(sum(w[j] for j in d[i]),w[i]) for i in B if i!=u}
        q[u]=-sum(w[i]*q[i] for i in q)/w[u]
        Qs[frozenset(B)]=q
    q0=Qs[frozenset(B0)];h0=base_h(B0,q0,w);done={}
    if len(B0)<=3:
        assert all(h0.values());done[frozenset(B0)]=h0
    else:
        j=min(B0-{b,r})
        groups=[[r,j]]+[[i] for i in sorted(B0-{b,r,j})]
        k=len(groups);p=k//2
        D,c=half_aux(groups,list(range(p)),list(range(p,2*p)),w,B0)
        W=sum(w[i] for i in B0)
        alpha=h0[r,j]
        assert alpha>0 and c[r,j]==0 and D[r]>0
        B1=next(B for B in blocks if B!=B0 and r in B)
        q1=Qs[frozenset(B1)]
        assert roots[frozenset(B1)]==r
        v1=port_block(B1,r,q1,w,alpha)
        neg=min(v1[r,k] for k in B1 if k!=r)
        assert neg<0
        t=(q0[r]-q0[b]-W*neg)/D[r]
        v0={e:h0[e]+t*c[e] for e in h0}
        assert v0[r,b]==neg and all(v0.values())
        done[frozenset(B0)]=v0;done[frozenset(B1)]=v1
    while len(done)<len(blocks):
        progressed=False
        for B in blocks:
            key=frozenset(B)
            if key in done:continue
            u=roots[key]
            parents=[(C,v) for C,v in done.items() if u in C and roots[C]!=u]
            if not parents:continue
            C,v=parents[0]
            pos=max(v[u,k] for k in C if k!=u)
            assert pos>0
            done[key]=port_block(B,u,Qs[key],w,pos);progressed=True
        assert progressed
    v={e:x for B,V in done.items() for e,x in V.items() if e[0]<e[1]}
    assert all(sum(w[j]*(v[i,j] if i<j else -v[j,i]) for j in F[i])==1 for i in F if i!=b)
    verify_circuit(F,w,v)
    return b,v

def main():
    rng=random.Random(3012)
    at=0
    for F in nx.graph_atlas_g():
        if len(F)<3 or not nx.is_connected(F) or F.number_of_edges()==len(F)*(len(F)-1)//2:continue
        if not all(F.subgraph(B).number_of_edges()==len(B)*(len(B)-1)//2 for B in nx.biconnected_components(F)):continue
        for w in ([1]*len(F),[i+1 for i in range(len(F))],[rng.randint(1,100) for _ in F]):
            block_circuit(F,w);at+=1
    rng=random.Random(3012)
    num=0
    for _ in range(100):
        G=nx.complete_graph(rng.randint(2,7))
        for k in range(rng.randint(1,5)):
            r=rng.randrange(len(G));L=[r]+list(range(len(G),len(G)+rng.randint(1,5)))
            G.add_edges_from(it.combinations(L,2))
        w=[rng.randint(1,1000) for _ in G]
        block_circuit(G,w);num+=1
    print("atlas cases:",at,"random clique trees:",num)

if __name__=="__main__":main()
