#!/usr/bin/env python3
"""Exact independent distance-partition/port-CSP crosschecks.
Python 3, NetworkX and SymPy (spectral checks). The generic direct
port CSP and literal exact-cover solver are reused from the adjacent prior
checker, which is independent of the uniform-residue theorem.
"""
import collections
from fractions import Fraction
from functools import reduce
from itertools import combinations, product
from importlib.machinery import SourceFileLoader
from math import gcd,lcm
from pathlib import Path
import networkx as nx

old=SourceFileLoader('generic_port_solver',str(Path(__file__).with_name('check-two-residue-cubic-agent29.py'))).load_module()

def folded(d,c):
    L=2*d+1; g=gcd(L,c); M=L//g; h=M//2;t=c//g
    a=[(j*t)%M for j in range(h+1)]
    return g,h,t,a

def local_params(k,j,h,a):
    p=0 if j==0 else (1 if a[j]<=h else k-1)
    return p,k-p

def from_centers(G,C,d,c):
    """Independent BFS, returns the full signed state or None."""
    g,h,t,a=folded(d,c)
    ds=nx.multi_source_dijkstra_path_length(G,C)
    if max(ds.values())!=h:return None
    out=[]
    for v in G:
        j=ds[v];k=G.degree(v);p,b=local_params(k,j,h,a)
        down=[w for w in G[v] if ds[w]==j-1]
        other=[w for w in G[v] if ds[w]==min(j+1,h)]
        if len(down)!=p or len(other)!=b:return None
        if j==0:out.append((0,None))
        else:
            r=g*min(a[j],2*h+1-a[j])
            sel=down[0] if a[j]<=h else other[0]
            out.append((r,sel))
    return tuple(out)

def expected_states(G,d,c):
    if c==0:return {tuple((0,None) for _ in G)}
    # Exhaust all subsets, not only the predicted cardinality, on small graphs.
    v=list(G);out=set()
    for s in range(1,len(v)+1):
        for C in combinations(v,s):
            ans=from_centers(G,C,d,c)
            if ans is not None:out.add(ans)
    return out

def graph_signature(G):
    return tuple(sorted(tuple(sorted(e)) for e in G.edges()))

def qualifying(G):
    if not G or not nx.is_connected(G):return False
    deg=set(dict(G.degree()).values())
    if len(deg)==1 and min(deg)>=3:return True
    if min(deg)<2 or max(deg)<3 or not nx.is_bipartite(G):return False
    color=nx.bipartite.color(G)
    return all(len({G.degree(v) for v in G if color[v]==c})==1 for c in (0,1))

def testgraphs():
    gs=[G.copy() for G in nx.graph_atlas_g() if qualifying(G)]
    gs += [nx.cubical_graph(),nx.petersen_graph(),nx.circular_ladder_graph(6),
           nx.complete_bipartite_graph(3,5),nx.complete_bipartite_graph(4,4),
           nx.complete_bipartite_graph(2,6)]
    return list({graph_signature(G):G for G in gs}.values())

def code_size(G,d,c,state):
    L=2*d+1;length=L+c
    numerator=G.number_of_edges()*(length-L)+sum((G.degree(v)-2)*r for v,(r,_) in zip(G,state))
    assert numerator%L==0
    return len(G)+numerator//L

def literal_subdivision(G,d,c):
    H=nx.Graph();H.add_nodes_from(G);L=2*d+1
    for i,(u,v) in enumerate(G.edges()):
        nx.add_path(H,[u]+[('p',i,j) for j in range(1,L+c)]+[v])
    return H

def counts_primitive(q,links):
    adj=collections.defaultdict(list)
    for i,j,r,s in links:
        adj[i].append((j,Fraction(r,s)));adj[j].append((i,Fraction(s,r)))
    w={0:Fraction(1)};todo=[0]
    while todo:
        i=todo.pop()
        for j,r in adj[i]:
            if j in w:assert w[j]==w[i]*r
            else:w[j]=w[i]*r;todo.append(j)
    den=lcm(*(x.denominator for x in w.values()))
    out=[int(w[i]*den) for i in range(q)]
    z=reduce(gcd,out)
    return [x//z for x in out]

def merge_components(G):
    ncomp=nx.number_connected_components(G)
    while not nx.is_connected(G):
        C,D,*_=list(nx.connected_components(G));edge1=nx.find_cycle(G.subgraph(C))[0];u,v=edge1
        typ1=(u[0],v[0]);uv=next((x,y) if (x[0],y[0])==typ1 else (y,x) for x,y in G.subgraph(D).edges() if {x[0],y[0]}==set(typ1));x,y=uv
        G.remove_edge(u,v);G.remove_edge(x,y);G.add_edge(u,y);G.add_edge(x,v)
    return ncomp-1

def realization(deg,h,a,bi,force_two=False):
    """Independently construct primitive weights and minimal allowed scale."""
    q=len(deg)*(h+1) if bi else h+1
    def typ(side,j):return side*(h+1)+j
    def pb(side,j):return local_params(deg[side],j,h,a)
    links=[];loops=[]
    if bi:
        for side in range(2):
            for j in range(h):links.append((typ(side,j),typ(1-side,j+1),pb(side,j)[1],pb(1-side,j+1)[0]))
        links.append((typ(0,h),typ(1,h),pb(0,h)[1],pb(1,h)[1]))
    else:
        for j in range(h):links.append((j,j+1,pb(0,j)[1],pb(0,j+1)[0]))
        loops.append((h,pb(0,h)[1]))
    w=counts_primitive(q,links)
    m=1
    while not (all(m*w[i]>=s and m*w[j]>=r for i,j,r,s in links) and all(m*w[i]>r and m*w[i]*r%2==0 for i,r in loops)):
        m+=1
    n=m*sum(w)
    if n>1800:return None
    G=nx.Graph();G.add_nodes_from((i,x) for i in range(q) for x in range(m*w[i]))
    for i,j,r,s in links:
        assert w[i]*r==w[j]*s
        for x in range(m*w[i]*r):G.add_edge((i,x//r),(j,x%(m*w[j])))
    for i,r in loops:
        n_i=m*w[i]
        for x in range(n_i):
            for j in range(1,r//2+1):G.add_edge((i,x),(i,(x+j)%n_i))
            if r%2:G.add_edge((i,x),(i,(x+n_i//2)%n_i))
    if force_two:
        H=nx.relabel_nodes(G,lambda v:(v[0],v[1]+m*w[v[0]]))
        G=nx.compose(G,H);n*=2
    swaps=merge_components(G)
    C={v for v in G if v[0]%(h+1)==0}
    # t recovered from a[1]; d=h in this normalized realization.
    assert from_centers(G,C,h,a[1]) is not None
    assert all(G.degree(v)==deg[v[0]//(h+1)] for v in G)
    assert len(G)==n
    return n,swaps

def hamming_checks():
    counts=0
    for s,m in ((2,3),(2,7),(3,4),(5,6)):
        G=nx.Graph();G.add_nodes_from(product(range(s),repeat=m))
        # Avoid materializing the 5^6 graph unnecessarily; check all local syndromes directly for this case.
        cols=[(0,1)]+[(1,x) for x in range(s)] if m==s+1 else None
        if s==2:cols=[tuple((x>>j)&1 for j in range((m+1).bit_length()-1)) for x in range(1,m+1)]
        syn=lambda v:tuple(sum(x*y[j] for x,y in zip(v,cols))%s for j in range(len(cols[0])))
        for v in G:
            synd=syn(v);z=not any(synd);num=0
            for i in range(m):
                for t in range(1,s):
                    if all((a+t*b)%s==0 for a,b in zip(synd,cols[i])):num+=1
            assert num==int(not z)
        counts+=len(G)
    return counts

def spectral_check(G,d,c):
    import sympy as sp
    g,h,t,a=folded(d,c);vs=list(G);N=len(vs)
    degrees=set(dict(G.degree()).values());bi=len(degrees)>1
    if bi:
        col=nx.bipartite.color(G);deg=[next(G.degree(v) for v in G if col[v]==i) for i in (0,1)]
        q=2*(h+1);Q=sp.zeros(q)
        for side in range(2):
            for j in range(h+1):
                p,b=local_params(deg[side],j,h,a);i=side*(h+1)+j
                if p:Q[i,(1-side)*(h+1)+j-1]=p
                Q[i,(1-side)*(h+1)+min(j+1,h)]=b
    else:
        q=h+1;Q=sp.zeros(q);k=next(iter(degrees))
        for j in range(q):
            p,b=local_params(k,j,h,a)
            if p:Q[j,j-1]=p
            Q[j,min(j+1,h)]=b
    A=sp.Matrix([[int(G.has_edge(v,w)) for w in vs] for v in vs])
    F=sp.zeros(N)
    for coeff in Q.charpoly().all_coeffs():F=F*A+coeff*sp.eye(N)
    basis=F.nullspace();r=len(basis)
    if r>12:return None
    if not r:out=set()
    else:
        B=sp.Matrix.hstack(*basis);_,piv=B.T.rref();inv=B[list(piv),:].inv();R=B*inv
        out=set()
        for word in product((0,1),repeat=r):
            b=R*sp.Matrix(word)
            if not all(x in (0,1) for x in b) or not any(b):continue
            C={v for i,v in enumerate(vs) if b[i]}
            st=from_centers(G,C,d,c)
            if st is not None:out.add(st)
    nx.set_edge_attributes(G,c,'res')
    direct={tuple(s[v] for v in G) for s in old.states(G,d)}
    assert out==direct,(G,d,c,r,len(out),len(direct))
    return r,len(out)

def main():
    tests=literal=all_states=literal_states=0
    for G in testgraphs():
        cache={}
        for d in range(1,7):
            L=2*d+1
            for c in range(L):
                nx.set_edge_attributes(G,c,'res')
                direct={tuple(s[v] for v in G) for s in old.states(G,d)}
                if c==0:expected=expected_states(G,d,c)
                else:
                    g,h,t,a=folded(d,c);key=(h,t)
                    if key not in cache:cache[key]=expected_states(G,h,t)
                    expected={tuple((r*g,v) for r,v in st) for st in cache[key]}
                assert direct==expected,(len(G),d,c,len(direct),len(expected))
                all_states+=len(direct);tests+=1
                sizes={code_size(G,d,c,s) for s in direct}
                assert len(sizes)<=1
                if len(G)<=6 and d<=3:
                    actual=old.exact_covers(literal_subdivision(G,d,c),d)
                    assert actual==({next(iter(sizes)):len(direct)} if direct else {}),(G,d,c,actual,sizes)
                    literal+=1;literal_states+=sum(actual.values())
        print('checked graph',len(G),sorted(set(dict(G.degree()).values())),flush=True)
    print('PORT',tests,all_states,'LITERAL',literal,literal_states,flush=True)
    constructed=vertices=swaps=skipped=0
    for h in range(1,8):
        for t in range(1,2*h+1):
            if gcd(t,2*h+1)>1:continue
            _,_,_,a=folded(h,t)
            for deg,bi in [((k,),False) for k in range(3,7)]+[((k,l),True) for k in range(2,6) for l in range(k,6) if l>=3]:
                ans=realization(deg,h,a,bi)
                if ans is None:skipped+=1;continue
                constructed+=1;vertices+=ans[0];swaps+=ans[1]
    print('REALIZED',constructed,vertices,swaps,'skipped',skipped,flush=True)
    merge_tests=0;merge_swaps=0
    for h in range(1,4):
        for t in range(1,2*h+1):
            if gcd(t,2*h+1)>1:continue
            _,_,_,a=folded(h,t)
            for deg,bi in [((3,),False),((3,3),True),((2,3),True)]:
                ans=realization(deg,h,a,bi,True)
                if ans is not None:merge_tests+=1;merge_swaps+=ans[1]
    print('MERGED',merge_tests,merge_swaps,flush=True)
    stests=sstates=smax=0
    for G in testgraphs():
        if len(G)>8:continue
        for d in (1,2,3):
            for c in range(1,2*d+1):
                ans=spectral_check(G,d,c)
                if ans is not None:stests+=1;sstates+=ans[1];smax=max(smax,ans[0])
    print('SPECTRAL',stests,sstates,smax,flush=True)
    print('HAMMING',hamming_checks(),flush=True)
if __name__=='__main__':main()
