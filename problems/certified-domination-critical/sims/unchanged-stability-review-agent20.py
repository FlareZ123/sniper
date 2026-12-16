#!/usr/bin/env python3
"""Independent exact labelled-graph audit of Agent10 A/B and leaf formulas.
Optional --gadgets uses SciPy MILP for the new connected hardness construction.
"""
from itertools import combinations
from functools import lru_cache
import argparse


def bitset(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length()-1
        mask ^= b


@lru_cache(None)
def pairs(n):
    return tuple(combinations(range(n), 2))


def adj(n, edge_mask):
    a = [0]*n
    for i in bitset(edge_mask):
        u,v = pairs(n)[i]
        a[u] |= 1<<v
        a[v] |= 1<<u
    return tuple(a)


@lru_cache(None)
def certs(n, edge_mask):
    a = adj(n, edge_mask)
    allbits = (1<<n)-1
    fam = [[] for _ in range(n+1)]
    for d in range(1<<n):
        outside = allbits^d
        if all(a[v]&d for v in bitset(outside)) and all((a[v]&outside).bit_count()!=1 for v in bitset(d)):
            fam[d.bit_count()].append(d)
    k = next(i for i,f in enumerate(fam) if f)
    return k, tuple(fam[k]), tuple(fam[k+1]) if k<n else ()


def connected(a):
    seen=1
    frontier=1
    while frontier:
        new=0
        for v in bitset(frontier): new|=a[v]
        frontier=new&~seen
        seen|=frontier
    return seen==(1<<len(a))-1


def remove_vertex(n, mask, v):
    old={(u,w) for i,(u,w) in enumerate(pairs(n)) if mask>>i&1}
    rem=[u for u in range(n) if u!=v]
    return sum(1<<i for i,(u,w) in enumerate(pairs(n-1)) if (rem[u],rem[w]) in old)


def residual(a):
    n=len(a); allbits=(1<<n)-1
    l=sum(1<<v for v in range(n) if a[v].bit_count()==1)
    s=sum(1<<v for v in range(n) if a[v]&l)
    w=sum(1<<v for v in bitset(s) if (a[v]&l).bit_count()==1)
    r=allbits&~(l|s)
    u=sum(1<<v for v in bitset(r) if not a[v]&s)
    def p(v,x): return int(bool(w>>v&1) and not (a[v]&r&~x))
    T={x:x.bit_count()+sum(p(v,x) for v in bitset(w)) for x in range(1<<n) if not x&~r and all((a[v]|1<<v)&x for v in bitset(u))}
    m=min(T.values())
    return l,s,w,r,u,p,T,m


def check_labelled(maxn):
    stats={key:0 for key in ('graphs','edges','nonpendant','bridges','leaf','weak','strong','residual','normalised')}
    for n in range(3,maxn+1):
        for mask in range(1<<len(pairs(n))):
            a=adj(n,mask)
            if not connected(a):continue
            stats['graphs']+=1
            k,M,N=certs(n,mask)
            l,s,w,r,u,p,T,m=residual(a)
            assert k==s.bit_count()+m
            for d in M:
                x=d&r
                assert x in T and T[x]==m
                assert d&s==s
                for v in bitset(s):
                    assert (d&a[v]&l).bit_count()==p(v,x)
                for v in bitset(d&r): assert (a[v]&~d).bit_count()>=2
                stats['normalised']+=1
            drops=[]
            for v in range(n):
                k0=certs(n-1,remove_vertex(n,mask,v))[0]
                drops.append(k-k0)
                if l>>v&1:
                    stats['leaf']+=1
                    t=next(bitset(a[v])); count=(a[t]&l).bit_count()
                    if count>=3: pred=0
                    elif count==2:
                        pred=-1 if n==3 else m-min(f+int(not a[t]&r&~x) for x,f in T.items())
                    elif a[t].bit_count()>=3:
                        s0=s&~(1<<t)
                        u0=[z for z in bitset(r) if not a[z]&s0]
                        aa=max(m-f+p(t,x) for x,f in T.items())
                        bb=max((1+m-f+p(t,x)+sum(p(z,x) for z in bitset(w&a[t])) for x,f in T.items() if all((a[z]|1<<z)&x for z in u0) and a[t]&(s0|x)),default=-10**9)
                        pred=max(aa,bb)
                    else:
                        z=next(bitset(a[t]&~(1<<v)))
                        if s>>z&1:pred=2+max(m-f+p(z,x) for x,f in T.items())
                        else:pred=max(2+m-f-int(not a[z]&r&~x) for x,f in T.items() if x>>z&1)
                    assert pred==k-k0,(n,mask,v,pred,k-k0)
                elif s>>v&1:
                    leaves=a[v]&l
                    if leaves.bit_count()>=2:
                        stats['strong']+=1
                        assert k0>=k+leaves.bit_count()-1
                    else:
                        stats['weak']+=1
                        drop=any(d&leaves for d in M)
                        stable=not drop and (any(not d&leaves and all(a[z]&d&~(1<<v) for z in bitset(a[v]&~d&~l)) for d in M) or any(not a[v]&~d for d in N))
                        assert drop==(k0<k) and stable==(k0==k) and (not drop or k0==k-1)
                else:
                    stats['residual']+=1
                    def P(d):return d>>v&1 and not a[v]&d and all(a[z]&d&~(1<<v) for z in bitset(a[v]))
                    def A(d):return not d>>v&1 and all((a[z]&~d).bit_count()>=3 for z in bitset(a[v]&d))
                    drop=any(map(P,M)); stable=not drop and (any(map(A,M)) or any(map(P,N)))
                    assert drop==(k0<k) and stable==(k0==k) and (not drop or k0==k-1)
            for i in bitset(mask):
                u,v=pairs(n)[i]; h=mask^(1<<i); kh=certs(n,h)[0]
                stats['edges']+=1
                if l>>u&1 or l>>v&1:
                    leaf=u if l>>u&1 else v
                    assert kh==1+k-drops[leaf]
                    continue
                stats['nonpendant']+=1
                if not connected(adj(n,h)):stats['bridges']+=1
                def survives(d):
                    if ((d>>u)^(d>>v))&1==0:return True
                    t,z=(u,v) if d>>u&1 else (v,u)
                    return (a[t]&~d).bit_count()>=3 and (a[z]&d).bit_count()>=2
                assert kh>=k and (kh==k)==any(map(survives,M))
                if kh==k:assert set(certs(n,h)[1])<=set(M)
    print('labelled audit PASS',stats)


def gadget(A,B,t):
    import networkx as nx
    A=nx.convert_node_labels_to_integers(A); B=nx.convert_node_labels_to_integers(B,first_label=len(A)+1)
    p=len(A);q=len(A)+len(B)+1
    J=nx.compose(A,B);J.add_nodes_from([p,q]);J.add_edges_from((u,v) for u in range(p+1) for v in range(p+1,q+1))
    r=len(J); G=nx.Graph(); H=[('h',i) for i in range(t)]
    P=[('z',i) for i in range(max(t,r+3))]
    C={u:[('c',u,i) for i in range(1 if u==p else 2)] for u in J}
    U=P+[x for cc in C.values() for x in cc]; copies={}
    for u,v in J.edges():
        e=tuple(sorted((u,v)));copies[e]=[]
        for j in range(3):
            x=('x',*e,j); copies[e].append(x)
            F=[('f',*e,j,i) for i in range(max(0,t-len(C[u])-len(C[v])))]; U+=F
            G.add_edges_from((x,z) for z in C[u]+C[v]+F)
    G.add_edges_from((h,z) for h in H for z in U)
    return J,G,C,copies,p,q


def optimum(G,certified):
    import numpy as np
    from scipy.optimize import milp,Bounds,LinearConstraint
    from scipy.sparse import lil_matrix
    V=list(G); idx={v:i for i,v in enumerate(V)};n=len(V); rows=3*n if certified else n; cols=2*n if certified else n
    M=lil_matrix((rows,cols));lb=np.full(rows,-np.inf);ub=np.full(rows,np.inf)
    for i,v in enumerate(V):
        I=[idx[w] for w in G[v]];d=len(I)
        M[i,i]=1;M[i,I]=1;lb[i]=1
        if certified:
            # outside count >= 2*y; outside count <= degree*(1-x+y).
            M[n+i,I]=1;M[n+i,n+i]=2;ub[n+i]=d
            M[2*n+i,I]=-1;M[2*n+i,i]=d;M[2*n+i,n+i]=-d;ub[2*n+i]=0
    cost=np.r_[np.ones(n),np.zeros(n)] if certified else np.ones(n)
    # y<=x is unnecessary: for x=0, y=0 always works; y=1 can only tighten the first inequality.
    R=milp(cost,integrality=np.ones(cols),bounds=Bounds(np.zeros(cols),np.ones(cols)),constraints=LinearConstraint(M.tocsr(),lb,ub),options={'mip_rel_gap':0.0})
    assert R.success,R.message
    S={v for i,v in enumerate(V) if R.x[i]>.5}
    assert all(v in S or any(w in S for w in G[v]) for v in G)
    if certified:assert all(sum(w not in S for w in G[v])!=1 for v in S)
    assert abs(R.fun-len(S))<1e-6
    return len(S)


def check_gadgets():
    import networkx as nx
    def alpha(G): return max(len(S) for S in nx.find_cliques(nx.complement(G)))
    tests=0; graphs=0
    for A,B in [(nx.empty_graph(1),nx.empty_graph(1)),(nx.empty_graph(1),nx.empty_graph(2)),(nx.empty_graph(2),nx.empty_graph(1)),(nx.path_graph(3),nx.complete_graph(3))]:
        a,b=alpha(A),alpha(B)
        for t in (2,4,5):
            J,G,C,X,p,q=gadget(A,B,t);k=1+len(J)-alpha(J)
            assert nx.node_connectivity(G)==t and min(dict(G.degree()).values())==t and nx.is_bipartite(G)
            graphs+=1
            checks=[(G,k)]
            # All deletions on the smallest instances; representative deletions otherwise.
            vertices=list(G) if len(J)==4 and t==2 else [C[p][0],C[q][0],('h',0),('z',0),X[(p,q)][0]]+([next(v for v in G if v[0]=='f')] if any(v[0]=='f' for v in G) else [])
            for v in vertices:
                H=G.copy();H.remove_node(v);checks.append((H,k+max(0,b-a) if v==C[p][0] else k))
            edges=list(G.edges()) if len(J)==4 and t==2 else [(C[p][0],X[(p,q)][0]),(C[q][0],X[(p,q)][0]),(('h',0),C[p][0]),(('h',0),('z',0))]
            for u,v in edges:
                if v==C[p][0]:u,v=v,u
                inc=0
                if u==C[p][0] and v[0]=='x':
                    other=v[2] if v[1]==p else v[1]
                    # No minimum cover omits p and none contains other exactly when
                    # all maximum independent sets omit p and include other.
                    mis=[set(S) for S in nx.find_cliques(nx.complement(J)) if len(S)==alpha(J)]
                    inc=int(all(p not in S and other in S for S in mis))
                H=G.copy();H.remove_edge(u,v);checks.append((H,k+inc))
            for H,val in checks:
                assert optimum(H,False)==val and optimum(H,True)==val,(a,b,t,val)
                tests+=2
    print('gadget audit PASS',graphs,'graphs',tests,'ordinary/certified optima')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--maxn',type=int,default=6);ap.add_argument('--gadgets',action='store_true');args=ap.parse_args()
    check_labelled(args.maxn)
    if args.gadgets:check_gadgets()
