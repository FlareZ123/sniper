#!/usr/bin/env python3
"""Exact rational diagnostics for the sharp bridgeless deficit theorem.
Run from sims/ alongside nbbridgeless_check4.py. Only stdlib is required.
Optional --atlas adds connected bridgeless noncycles through 7 vertices (networkx).
"""
from fractions import Fraction as Q
from itertools import combinations
from random import Random
import sys
from nbbridgeless_check4 import flow, graph


def forest_components(n, edges, ids):
    p=list(range(n))
    def root(x):
        while p[x]!=x: x=p[x]
        return x
    for i in ids:
        a,b=map(root,edges[i])
        if a==b:return None
        p[a]=b
    return tuple(root(v) for v in range(n))


def forest_weight(ids, res):
    out=Q(1)
    for i in ids:out/=res[i]
    return out


def check_forest(n,edges,res):
    Z=Q(0); two=[]
    for ids in combinations(range(len(edges)),n-1):
        p=forest_components(n,edges,ids)
        if p is not None:
            assert len(set(p))==1; Z+=forest_weight(ids,res)
    for ids in combinations(range(len(edges)),n-2):
        p=forest_components(n,edges,ids)
        if p is not None:
            assert len(set(p))==2;two.append((p,forest_weight(ids,res)/Z))
    resistance=[[Q(0)]*n for _ in range(n)]
    for u,v in combinations(range(n),2):
        d=[Q(0)]*n;d[u]=1;d[v]=-1
        R,_,_=flow(n,edges,res,d)
        assert R==sum(w for p,w in two if p[u]!=p[v])
        resistance[u][v]=resistance[v][u]=R
    rng=Random(n+len(edges))
    for _ in range(10):
        d=[rng.randrange(-3,4) for _ in range(n-1)];d+=[-sum(d)]
        E,_,_=flow(n,edges,res,d)
        for root in range(n):
            cuts=[(w,sum(d[v] for v in range(n) if p[v]!=p[root])) for p,w in two]
            assert E==sum(w*k*k for w,k in cuts)
            moment=sum(d[v]*resistance[root][v] for v in range(n))
            assert moment==sum(w*k for w,k in cuts)
            assert E>=moment
    print(f'PASS two-forest identity: n={n}, m={len(edges)}, two-forests={len(two)}')


def kernel(n,edges):
    adj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        adj[u].append((v,i));adj[v].append((u,i))
    branch=[v for v in range(n) if len(adj[v])>=3]
    assert branch and min(map(len,adj))>=2
    idx={v:i for i,v in enumerate(branch)}
    seen=set();paths=[];ke=[];kr=[];mu=[Q(len(adj[v]),2*len(edges)) for v in branch]
    rho=[Q(1,2)-Q(1,len(a)) for a in adj]
    for u in branch:
        for v,i in adj[u]:
            if i in seen:continue
            path=[u,v];ids=[i];seen.add(i)
            while path[-1] not in idx:
                x=path[-1];prev=path[-2]
                y,j=next((y,j) for y,j in adj[x] if y!=prev)
                assert j not in seen;seen.add(j);path.append(y);ids.append(j)
            v=path[-1];a,b=idx[u],idx[v]
            ell=len(path)-2; w=Q(ell,len(edges)); R=rho[u]+rho[v]
            if a==b:
                mu[a]+=w; k=None; p=None
            else:
                p=rho[v]/R;mu[a]+=p*w;mu[b]+=(1-p)*w
                k=len(ke);ke.append((a,b));kr.append(R)
            paths.append((path,ids,k,p,R))
    assert len(seen)==len(edges) and sum(mu)==1
    return branch,ke,kr,mu,paths,rho


def check_kernel(n,edges,verbose=False):
    branch,ke,kr,mu,paths,rho=kernel(n,edges)
    m=len(edges);b=len(branch)
    km=[]
    for x in range(b):
        d=mu.copy();d[x]-=1
        _,c,_=flow(b,ke,kr,d);km.append(c)
    deg=[0]*n
    for u,v in edges:deg[u]+=1;deg[v]+=1
    pi=[Q(d,2*m) for d in deg];res=[rho[u]+rho[v] for u,v in edges]
    lows=[];count=0
    for path,ids,k,p,R in paths:
        ell=len(path)-2
        if not ell:continue
        w=Q(ell,m)
        if k is None:
            rv=R
        else:
            u,v=ke[k];kap=km[v][k];rev=-km[u][k]
            assert min(kap,rev)>=0 and kap+rev<=1
            q=1-kap-rev
            d=[Q(0)]*b;d[u]=1;d[v]=-1
            alt,_,_=flow(b,ke[:k]+ke[k+1:],kr[:k]+kr[k+1:],d)
            rv=R+alt;assert q==R/rv
        loss=[]
        for j in range(1,ell+1):
            v=path[j];a=path[j-1];c=path[j+1]
            d=pi.copy();d[v]-=1
            E,I,_=flow(n,edges,res,d)
            i1,i2=ids[j-1:j+1]
            alpha=I[i1] if edges[i1]==(a,v) else -I[i1]
            beta=I[i2] if edges[i2]==(c,v) else -I[i2]
            assert min(alpha,beta)>=0 and alpha+beta==1-Q(1,m)
            if k is not None:
                assert alpha==kap+p*(q-w)+Q(j-1,m)
                assert beta==rev+(1-p)*(q-w)+Q(ell-j,m)
            d2=[Q(0)]*n;d2[a]=1;d2[c]=-1
            alt,_,_=flow(n,edges,res,d2,omit=v)
            assert rv==res[i1]+res[i2]+alt
            E2,_,_=flow(n,edges,[r+(Q(1,2) if v in e else 0) for r,e in zip(res,edges)],d)
            gamma=2*(E2-E)-(1-pi[v])**2/2
            assert gamma==(alpha-beta)**2*rv/(2*(1+rv))
            f=Q(1,2)-gamma
            assert f>=Q(1,2*m)+min(alpha,beta)
            loss.append(f);count+=1
        av=sum(loss)/ell
        assert av>=w/4
        if av<Q(1,12):
            assert k is not None
            assert max(kap,rev)>=1-6*av
            lows.append((av,k))
    for eps in [Q(1,24),Q(1,16),Q(1,13)]:
        h=sum(av<=eps for av,_ in lows)
        assert h<=216*eps*b
    if verbose:print(f'PASS kernel/port identities: n={n}, m={m}, b={b}, degree-two targets={count}')
    return count


def check_cycle(n,res,mu):
    edges=[(v,(v+1)%n) for v in range(n)]
    # n=2 denotes two individually labeled parallel edges, oppositely oriented.
    directed=[]
    for v in range(n):
        d=mu.copy();d[v]-=1
        _,I,_=flow(n,edges,res,d)
        directed.append(I)
    alpha=[directed[(i+1)%n][i] for i in range(n)]
    rev=[-directed[i][i] for i in range(n)]
    Wc=sum(res);rng=Random(n)
    for _ in range(15):
        S=[i for i in range(n) if rng.randrange(2)]
        d=[0]*n
        for i in S:d[(i+1)%n]+=1;d[i]-=1
        W=sum(res[i] for i in S);E,_,_=flow(n,edges,res,d)
        moment=sum(res[i]*(alpha[i]-rev[i]) for i in S)
        assert W*W<=Wc*(W-E)
        assert W-E<=W-moment
    for delta in [Q(1,30),Q(1,12),Q(1,5),Q(1,3),Q(49,100)]:
        W=sum(res[i] for i in range(n) if max(alpha[i],rev[i])>=1-delta)
        assert W<=4*delta*Wc
    print(f'PASS cycle packing: n={n}, resistance sum={Wc}')


if __name__=='__main__':
    check_forest(2,[(0,1),(0,1)],[Q(1,3),Q(1)])
    check_forest(3,[(0,1),(1,2),(2,0),(0,1)],[Q(1,3),Q(2,3),Q(1),Q(1,2)])
    check_forest(5,list(combinations(range(5),2)),[Q(1+i%3,3) for i in range(10)])
    for n in [2,3,7,17,31]:
        for mu in [[Q(1)]+[Q(0)]*(n-1),[Q(1,n)]*n]:
            check_cycle(n,[Q(1+i%3,3) for i in range(n)],mu)
    total=0
    # Figure-eight loop kernel, theta parallel kernel, and private ears.
    total+=check_kernel(5,[(0,1),(1,2),(2,0),(0,3),(3,4),(4,0)],True)
    total+=check_kernel(4,[(0,1),(0,2),(2,1),(0,3),(3,1)],True)
    for args in [(3,1,1,[1]),(3,1,2,[4]),(4,2,1,[3,5]),(5,2,2,[2,6]),(6,3,2,[1,3,5])]:
        n,e,_,_=graph(*args);total+=check_kernel(n,e,True)
    if '--atlas' in sys.argv:
        import networkx as nx
        graphs=0;targets=0
        for G in nx.graph_atlas_g():
            if len(G)<3 or not nx.is_connected(G) or min(dict(G.degree()).values())<2 or all(d==2 for _,d in G.degree()) or list(nx.bridges(G)):continue
            G=nx.convert_node_labels_to_integers(G)
            targets+=check_kernel(len(G),list(G.edges()));graphs+=1
        print(f'PASS optional atlas: graphs={graphs}, degree-two targets={targets}')
    print(f'PASS explicit kernel examples: degree-two targets={total}')
