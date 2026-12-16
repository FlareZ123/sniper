#!/usr/bin/env python3
"""Independent exact diagnostic for WOWII 361/376 and sharp diameter envelope.
Run: python verify.py [maximum atlas-tree order (default 15)].
Proofs do not depend on these finite tests. NetworkX 3.x.
"""
import itertools
import sys
import networkx as nx

INF = 10**9


def gamma_t(T):
    # DP(v, selected(v), selected(parent)), every vertex needs a selected neighbor.
    root = next(iter(T))
    def visit(v, p):
        children = [visit(w, v) for w in T[v] if w != p]
        ans = {}
        for a,b in itertools.product(range(2), repeat=2):
            # state: did any child get selected?
            no, yes = a, INF
            for child in children:
                x,y = child[0,a],child[1,a]
                no,yes = no+x,min(yes+min(x,y),no+y)
            ans[a,b] = min(no,yes) if b else yes
        return ans
    dp = visit(root,None)
    return min(dp[0,0], dp[1,0])


def params(T):
    deg = dict(T.degree())
    S = {v for v in T if any(deg[w] == 1 for w in T[v])}
    I = {v for v in S if not any(w in S for w in T[v])}
    Delta = max(deg.values())
    M = {v for v in T if deg[v] == Delta}
    Q = {v for v in M if not any(w in M for w in T[v])}
    return deg,S,I,Delta,Q


def envelope(q,k):
    if (q,k)==(1,1): return 2
    if k<1 or (q,k) in [(0,1),(1,2)]: return None
    if q>=2*k: return 5*k-1
    if q>=k: return q+3*k-1
    return q+k+2*((q+k)//2)-1


def make_extremizer(q,k):
    if (q,k)==(1,1): return nx.star_graph(2)
    if envelope(q,k) is None: raise ValueError((q,k))
    extra=0
    if q>=k:
        m=min(q,2*k)
        blocks=['IWI']*(m-k)+['IW']*(2*k-m)
        extra=q-m
    else:
        p=k-q
        if p%2==0:
            blocks=['IW']*q+['WW']*(p//2)
        elif p>=3:
            blocks=['IW']*q+['WWW']+['WW']*((p-3)//2)
        else:
            assert p==1 and q>=2
            blocks=['IWI','WW']+['IW']*(q-2)
    if blocks[-1]=='IW': blocks[-1]='WI'
    assert len(blocks)>1 or blocks[0]!='WI'
    T=nx.Graph(); D=set(); I=set(); firsthub=None; last=None
    def new():
        v=len(T); T.add_node(v); return v
    for block in blocks:
        ids=[new() for _ in block]; D.update(ids)
        for u,v in zip(ids,ids[1:]): T.add_edge(u,v)
        if last is not None:
            x,y=new(),new(); T.add_edges_from([(last,x),(x,y),(y,ids[0])])
        for a,v in zip(block,ids):
            if a=='I': I.add(v)
            if a=='W' and firsthub is None: firsthub=v
            if a=='I' or 'I' not in block:
                T.add_edge(v,new())
        last=ids[-1]
    for _ in range(extra):
        v=new(); D.add(v); I.add(v); T.add_edges_from([(firsthub,v),(v,new())])
    assert len(D)==q+k and len(I)==q
    assert all(any(v in D for v in T[u]) for u in T)
    assert params(T)[2]==I
    return T


def two_hub_core(T,A,allowed_hub_leaves):
    """Existence of one of the explicit leaf-free marked two-hub cores.
    This checker recognizes the structural description from the original tree,
    never uses gamma_t, and uses no search beyond the at-most-two connectors.
    """
    core={v for v in T if T.degree(v)>=2}
    if not A <= core: return False
    for a,b in itertools.combinations(core-A,2):
        W={a,b}; D=A|W; R=core-D
        if len(R)>2: continue
        if any(T.degree(v)!=2 for v in R): continue
        if not allowed_hub_leaves and any(any(T.degree(w)==1 for w in T[v]) for v in W): continue
        if not all(any(w in D for w in T[v]) for v in D): continue
        if not all(any(w in D for w in T[v]) for v in R): continue
        if not all(any(w in D for w in T[v]) for v in T if v not in core): continue
        comps=list(nx.connected_components(T.subgraph(D)))
        if len(comps)==1 and not R: return True
        if len(comps)!=2 or len(R) not in [1,2]: continue
        if not all(len(C&W)==1 and len(C&A)>=1 for C in comps): continue
        # Connected acyclic core; connector internal vertices of degree 2.
        if len(R)==1 or T.subgraph(R).number_of_edges()==1: return True
    return False


def one_hub_361(T,I):
    if len(I)==1 and max(dict(T.degree()).values())==len(T)-1: return True
    if len(I)<2: return False
    C={v for v in T if T.degree(v)>1}
    if len(C-I)!=1: return False
    w=next(iter(C-I))
    return all(v in T[w] for v in I) and all(T.degree(v)>1 for v in I) and all(T.degree(v)>1 for v in T[w])


def one_hub_376(T,Q,Delta):
    if not Q: return False
    if Delta==2: return len(T)==3
    # Hub may be a leaf when T is an ordinary star.
    for w in set(T)-Q:
        if not T.degree(w)<Delta or not all(v in T[w] for v in Q): continue
        if all(T.degree(v)==1 for v in set(T)-Q-{w}): return True
    return False


def check(maxn):
    cases=eq361=eq376=0
    for n in range(3,maxn+1):
        for T in nx.nonisomorphic_trees(n):
            deg,S,I,Delta,Q=params(T); g=gamma_t(T); q=len(I); k=g-q
            dia=nx.diameter(T); cent=1+(dia%2)
            distances=[sum(d.values()) for _,d in nx.all_pairs_shortest_path_length(T)]; med=distances.count(min(distances))
            assert envelope(q,k) is not None and dia<=envelope(q,k),(n,q,k,dia)
            assert g>=q+cent and g>=len(Q)+med
            if q==0:
                # Double star with both sides nonempty, incl P4.
                expected361=cent==2 and len(S)==2 and len([v for v in T if deg[v]>1])==2
            else:
                expected361=(cent==1 and one_hub_361(T,I)) or (cent==2 and two_hub_core(T,I,False))
            if not Q:
                expected376=med==2 and len([v for v in T if deg[v]>1])==2
            else:
                expected376=(med==1 and one_hub_376(T,Q,Delta)) or (med==2 and Delta>=3 and two_hub_core(T,Q,True))
            assert expected361==(g==q+cent),(n,q,k,cent,expected361,list(T.edges()))
            assert expected376==(g==len(Q)+med),(n,len(Q),g,med,expected376,list(T.edges()))
            cases+=1; eq361+=expected361; eq376+=expected376
    print(f'{cases} nonisomorphic trees through order {maxn}: envelope and both complete equality criteria PASS; equality counts {eq361}, {eq376}')
    ct=0
    for q in range(26):
        for k in range(1,26):
            h=envelope(q,k)
            if h is None: continue
            T=make_extremizer(q,k)
            assert len(params(T)[2])==q and gamma_t(T)==q+k and nx.diameter(T)==h,(q,k)
            ct+=1
    print(f'{ct} constructed (q,k) extremizers through q,k<=25: exact domination DP, marks and diameter PASS')

if __name__=='__main__': check(int(sys.argv[1]) if len(sys.argv)>1 else 15)
