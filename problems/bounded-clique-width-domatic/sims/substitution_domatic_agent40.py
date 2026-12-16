#!/usr/bin/env python3
"""Diagnostics for restricted palette diversity and recursive substitutions.
Requires NetworkX and the companion dh_domatic_agent40.py / linear_domatic_agent40.py.
"""
import collections, random, math
import networkx as nx
try:
    from dh_domatic_agent40 import cotree, laminar, is_dh, random_dh
    from linear_domatic_agent40 import intervals, split, balanced
except ImportError:
    from dh_domatic import cotree, laminar, is_dh, random_dh
    from linear_domatic import intervals, split, balanced


def weighted_cotree(t,k,allowed,U,out):
    def w(a):return len(a[0]&U)
    def order(a):
        if not a[2]:yield from a[0]&U
        else:
            for b in a[2]:yield from order(b)
    if w(t)<k:
        out.update(zip(order(t),allowed));return
    def fill(a,start):
        for j,v in enumerate(order(a)):out[v]=(start+j)%k
    def visit(a,seen):
        if not a[2]:
            assert k==1;fill(a,0);return
        x,y=a[2];bigx,bigy=w(x)>=k,w(y)>=k;join=a[1]
        if not(bigx or bigy):fill(a,0)
        elif bigx and bigy:
            visit(x,k if join else seen);visit(y,k if join else seen)
        else:
            big,small=(x,y) if bigx else (y,x)
            fill(small,seen if join else 0)
            visit(big,min(k,seen+w(small)) if join else seen)
    visit(t,0)


def dh_diversity(g,U,k,root=None):
    if k==1:return {u:0 for u in U}
    out={}
    for C in nx.connected_components(g):
        h=g.subgraph(C);r=root if root in C else min(C)
        levels=nx.single_source_shortest_path_length(h,r)
        groups=collections.defaultdict(dict)
        pred={v:frozenset(w for w in h[v] if levels[w]==levels[v]-1) for v in h}
        for v,i in levels.items():groups[i].setdefault(pred[v],set()).add(v)
        for i in sorted(groups):
            family=list(groups[i]);assert laminar(family)
            for s,V in groups[i].items():
                offset=sum(len(groups[i][a]&U) for a in family if s<a)
                palette=[(offset+j)%k for j in range(min(k,len(V&U)))]
                mods=[a for a in groups.get(i+1,{}) if a<=V]
                t=cotree(h,V,mods);weighted_cotree(t,k,palette,U,out)
                stack=[t]
                while stack:
                    z=stack.pop();assert len({out[v] for v in z[0]&U})==min(k,len(z[0]&U));stack.extend(z[2])
    assert set(out)==set(U)
    for v in g:
        d=len(set(g[v])&U);r=len({out[u] for u in g[v] if u in U})
        assert r==k or d<=5*r
    return out


def linear_diversity(fs,ls,As,tree,U,t,k):
    H,L,I=intervals(fs,ls,As,tree,U,t)
    if k==1:return {u:0 for u in U},1
    s=(k-1).bit_length();q=1<<s;h=H*s
    blocks=[];sizes={}
    for j in range(1,s+1):
        B=(2*h+1)*(1<<j)-2*h;sizes[j]=B
        blocks.extend(l[i:i+B] for l in L for i in range(0,len(l)-B+1,B))
    parts=[set(U)]
    for j in range(1,s+1):
        parts=[b for a in parts for b in split(a,blocks,h)]
        for B in blocks:
            if len(B)>=sizes[j]:assert all(set(B)&p for p in parts)
    # Collapse only sibling pairs, preserving distinct depth-(s-1) prefixes.
    leaf_colors=[];c=0
    for i in range(q//2):
        leaf_colors.append(c);c+=1
        if i<k-q//2:leaf_colors.append(c);c+=1
        else:leaf_colors.append(c-1)
    assert c==k
    out={u:leaf_colors[i] for i,p in enumerate(parts) for u in p}
    D=16*(t*2**t)*H*(2*h+1)
    for ints in I:
        N={u for l,a,b in ints for u in L[l][a:b]};r=len({out[u] for u in N})
        assert r==k or len(N)<=D*r
        for j,B in sizes.items():
            if any(b-a>=2*B-1 for _,a,b in ints):assert r>=min(k,1<<j)
    return out,D


# Substitution tree: leaf is integer, internal=(quotient, children, 'dh'|'small').
def leaves(node):
    if isinstance(node,int):return {node}
    return set().union(*(leaves(x) for x in node[1]))


def blowup(node):
    Q,C,_=node;bags=[leaves(x) for x in C];g=nx.Graph();g.add_nodes_from(set().union(*bags))
    for i,j in Q.edges:g.add_edges_from((u,v) for u in bags[i] for v in bags[j])
    return g,bags


def expand(node):
    if isinstance(node,int):
        g=nx.Graph();g.add_node(node);return g
    g,_=blowup(node)
    for ch in node[1]:g.add_edges_from(expand(ch).edges)
    return g


def subcolor(node,U,k):
    out={};full=set(range(k));rootset=leaves(node)
    def diversity(g,bags,U,P,mode):
        pal=sorted(P);q=len(pal);assert q
        if mode=='dh':c=dh_diversity(g,U,q)
        else:
            c={u:j%q for B in bags for j,u in enumerate(sorted(B&U))}
        out.update({u:pal[x] for u,x in c.items()})
    def visit(X,P):
        W=leaves(X)&U;assert len(W)>=k
        if not P:
            out.update({u:j%k for j,u in enumerate(sorted(W))});return
        if isinstance(X,int):raise AssertionError('large leaf')
        g,bags=blowup(X);Q,C,mode=X;big=[i for i,B in enumerate(bags) if len(B&U)>=k]
        if not big:
            R=set(sorted(W)[:k]);out.update(zip(sorted(R),range(k)))
            diversity(g,bags,W-R,P,mode);return
        small=set().union(*(bags[i]&U for i in range(len(bags)) if i not in big))
        diversity(g,bags,small,P,mode)
        for i in big:
            if any(j in big for j in Q[i]):new=set()
            else:new=P-{out[u] for j in Q[i] for u in bags[j]&U}
            visit(C[i],new)
        assert {out[u] for u in W}==full
    if len(U)<k:out.update(zip(sorted(U),range(k)))
    else:visit(node,full)
    assert set(out)==U
    return out


def random_tree(rng,depth,nextid,force=False):
    if depth==0 or (not force and rng.random()<.30):
        v=nextid[0];nextid[0]+=1;return v
    m=rng.randrange(2,7);mode='dh' if rng.random()<.7 else 'small'
    Q=random_dh(m,rng) if mode=='dh' else nx.gnp_random_graph(m,rng.random(),seed=rng.randrange(2**32))
    return Q,[random_tree(rng,depth-1,nextid) for _ in range(m)],mode


def main():
    rng=random.Random(403815);dhcases=0;subcases=0;good=0;multiscale=0
    for g in nx.graph_atlas_g():
        if not len(g) or not nx.is_connected(g) or not is_dh(g):continue
        for root in g:
            U={u for u in g if rng.randrange(3)}
            for k in (2,3,5):dh_diversity(g,U,k,root);dhcases+=1
    for _ in range(200):
        g=random_dh(rng.randrange(8,90),rng);U={u for u in g if rng.randrange(3)}
        dh_diversity(g,U,rng.randrange(2,9));dhcases+=1
    for case in range(100):
        t=rng.randrange(1,4);n=rng.randrange(12,120);e=tuple([rng.randrange(t)]*t)
        if case%2:fs=[e]*n;tree=tuple(range(n))
        else:fs=[tuple(rng.randrange(t) for _ in range(t)) for _ in range(n)];tree=balanced(0,n)
        ls=[rng.randrange(t) for _ in fs];As=[rng.randrange(1<<t) for _ in fs];U={i for i in range(n) if rng.randrange(4)}
        linear_diversity(fs,ls,As,tree,U,t,rng.randrange(2,9));multiscale+=1
    # Nonvacuous multiscale instance with all dyadic block sizes.
    n=600;linear_diversity([(0,)]*n,[0]*n,[1]*n,tuple(range(n)),set(range(n)),1,7);multiscale+=1
    for case in range(250):
        tree=random_tree(rng,rng.randrange(2,5),[0],True);g=expand(tree)
        k=rng.randrange(2,8);U=set(g) if case%2 else {u for u in g if rng.randrange(4)}
        out=subcolor(tree,U,k);D=6
        for v in g:
            d=len(set(g[v])&U)
            if d>(D+2)*(k-1)+1:
                assert {out[u] for u in g[v] if u in U}==set(range(k));good+=1
        subcases+=1
    print(f'PASS weighted DH={dhcases}, multiscale={multiscale}, substitutions={subcases}, nonvacuous high-degree vertices={good}, seed=403815')

if __name__=='__main__':main()
