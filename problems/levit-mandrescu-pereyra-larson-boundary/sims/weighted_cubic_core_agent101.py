"""Weighted balanced-chain construction, tested by explicit optimum witnesses.
The base score is cardinality, and the only deficits occur at the two q vertices
of each group. Requires cubic_core_agent101.py and NetworkX.
"""
import itertools
from random import Random
import networkx as nx
from cubic_core_agent101 import PRIM,CAP,LOCAL,CAPS,twins,independent,representatives


def weighted_optsets(G,w):
    n=len(G);best=-1;ans=[]
    for mask in range(1<<n):
        S={i for i in range(n) if mask>>i&1}
        val=sum(w[i] for i in S)
        if val<best or not independent(G,S):continue
        if val>best:best=val;ans=[]
        ans.append(S)
    return best,ans


def balanced_graph(H,w):
    K=nx.Graph();ports={};chains={};cap_for={};qpair={};deficit={};baseline=0
    def cap(z):
        c=[('cap',z,i) for i in range(5)]
        K.add_edges_from((c[a],c[b]) for a,b in CAP)
        K.add_edge(z,c[4]);cap_for[z]=c
    for u in H:
        nbr_groups={}
        for v in sorted(H[u]):nbr_groups.setdefault(v[0],[]).append(v)
        order=[None]+[x[0] for x in nbr_groups.values()]+[x[1] for x in nbr_groups.values() if len(x)==2]+[None]
        k=len(order)-2;assert k>=1
        free=[]
        for i in range(k):
            K.add_edges_from(((u,'p',i,a),(u,'p',i,b)) for a,b in PRIM)
            free.extend((u,'p',i,j) for j in range(3) if not(j==0 and i>0) and not(j==2 and i<k-1))
        assert len(free)==len(order)
        for i in range(k-1):
            z=(u,'z',i,0)
            K.add_edge((u,'p',i,2),z);K.add_edge(z,(u,'p',i+1,0));cap(z)
        qa,qb=(u,'q',0,0),(u,'q',1,0)
        K.add_edge(qa,qb);K.add_edge(qa,free[0]);K.add_edge(qb,free[-1]);cap(qa);cap(qb)
        qpair[u]=(qa,qb);deficit[qa]=deficit[qb]=w[u[0]]
        ports[u]=dict(zip(order[1:-1],free[1:-1]));chains[u]=(k,order,free)
        baseline+=3*k+(k-1)+1+2*(k+1)
    for u,v in H.edges:K.add_edge(ports[u][v],ports[v][u])
    assert nx.is_connected(K) and not nx.is_bipartite(K) and all(d==3 for _,d in K.degree)
    D=sum(deficit.values());M=100*D+1
    return K,chains,cap_for,qpair,baseline,deficit,M


def make_witness(K,chains,cap_for,qpair,X,exception=None,omit=None):
    S=set()
    for u,(k,order,free) in chains.items():
        active=set(range(k)) if u in X else set()
        if exception and exception[0]==u:active=set(exception[1])
        for i in range(k):
            opts=LOCAL[7 if i in active else 0]
            local=next(a for a in opts if omit not in {(u,'p',i,j) for j in a})
            S.update((u,'p',i,j) for j in local)
        for i in range(k-1):
            z=(u,'z',i,0)
            if i not in active and i+1 not in active:S.add(z)
        if u not in X:
            qa,qb=qpair[u]
            q=next(q for q,p in [(qa,free[0]),(qb,free[-1])] if p not in S and q!=omit)
            S.add(q)
    for z,cap in cap_for.items():
        loc=next(a for a in CAPS if (z not in S or 4 not in a) and omit not in {cap[j] for j in a})
        S.update(cap[j] for j in loc)
    assert independent(K,S)
    if omit is not None:assert omit not in S
    return S


def check(G,w,anchor):
    alpha,GM=weighted_optsets(G,w)
    forced=all(anchor in A for A in GM)
    H,groups=twins(G,anchor)
    K,chains,cap_for,qpair,base,deficit,M=balanced_graph(H,w)
    target=M*base-sum(w[u[0]] for u in H)+alpha
    def verify(S):
        assert len(S)==base and sum(M-deficit.get(v,0) for v in S)==target
    X=representatives(GM[0],groups,set())
    verify(make_witness(K,chains,cap_for,qpair,X))
    if forced:return len(K),True,1
    count=1
    for omit in K:
        z=omit[1] if omit[0]=='cap' else omit
        u,kind,i,j=z
        if kind in ['p','q']:
            X=next(X for A in GM if (X:=representatives(A,groups,{u})) is not None)
            # For a q cap, force the other q selected so the cap root is free.
            qomit=z if kind=='q' else omit
            S=make_witness(K,chains,cap_for,qpair,X,omit=qomit)
            if omit[0]=='cap':
                c=cap_for[z];S.difference_update(c)
                loc=next(a for a in CAPS if omit not in {c[j] for j in a})
                S.update(c[j] for j in loc)
        else:
            if any(u[0] in A for A in GM):
                A=next(A for A in GM if u[0] in A)
                X=representatives(A,groups,set())
                if u not in X:X.remove(next(v for v in X if v[0]==u[0]));X.add(u)
                S=make_witness(K,chains,cap_for,qpair,X,omit=omit)
            else:
                k,order,free=chains[u];sides=[set(range(i+1)),set(range(i+1,k))]
                opts=[]
                for side in sides:
                    avoid={v for v,p in zip(order,free) if v is not None and p[2] in side}
                    if len({v[0] for v in avoid})==len(avoid):opts.append((side,avoid))
                assert opts
                side,avoid=opts[0]
                A=next(A for A in GM if anchor not in A)
                X=representatives(A,groups,avoid)
                assert X is not None and u not in X
                S=make_witness(K,chains,cap_for,qpair,X,(u,side),omit)
        assert independent(K,S) and omit not in S
        verify(S);count+=1
    return len(K),False,count


def main():
    rng=Random(1701);graphs=[]
    for n in range(3,8):
        for _ in range(4):
            G=nx.gnp_random_graph(n,.5,seed=rng.randrange(1<<30))
            if not nx.is_connected(G):continue
            graphs.append((G,[rng.randrange(1,30) for v in range(n)]))
    # explicit ties and a vertex absent from every optimum
    graphs.extend([(nx.path_graph(3),[1,2,1]),(nx.path_graph(4),[1,1,1,1]),(nx.complete_graph(3),[2,2,1])])
    yes=no=vertices=witnesses=0
    for G,w in graphs:
        _,GM=weighted_optsets(G,w);core=set.intersection(*GM);corona=set.union(*GM)
        for kind in [core,corona-core,set(G)-corona]:
            if kind:
                nv,forced,nw=check(G,w,min(kind));vertices+=nv;witnesses+=nw
                yes+=forced;no+=not forced
    print(f'PASS {yes} forced-anchor and {no} empty-core weighted instances; {vertices} transformed cubic vertices; {witnesses} explicit weighted optimum witnesses; seed=1701')

if __name__=='__main__':main()
