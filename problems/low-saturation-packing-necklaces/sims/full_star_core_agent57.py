#!/usr/bin/env python3
"""Constructive diagnostic for the full star-normal-form (1,2^4) theorem.
Requires Python 3.10+ and NetworkX. Mathematical proof does not depend on sampling.
Core C: disjoint cycles, paths of order >=2, and isolated 3-star centers.
Q: low-midpoint star forest, with singleton private-leaf slots.
"""
from collections import Counter
from itertools import product, permutations
import random
import networkx as nx

P={1,2,3,4}; R={1,2,3}


def ordered_components(C):
    out=[]
    for comp in nx.connected_components(C):
        G=C.subgraph(comp)
        n=len(comp)
        if n==1:out.append(('hub',list(comp)));continue
        ends=[v for v in G if G.degree(v)==1]
        v=min(ends or comp);a=[v];prev=None
        while True:
            cand=[w for w in G[a[-1]] if w!=prev and w not in a]
            if not cand:break
            prev=a[-1];a.append(min(cand))
        assert len(a)==n
        out.append(('path' if ends else 'cycle',a))
    return out


def split_runs(a,S,cyclic):
    """Positive runs, retaining original order, including endpoint runs."""
    if cyclic and any(v in S for v in a):
        k=next(i for i,v in enumerate(a) if v in S)
        a=a[k:]+a[:k]
    result=[];cur=[]
    for v in a:
        if v in S:
            if cur:result.append(cur);cur=[]
        else:cur.append(v)
    if cur:result.append(cur)
    return result


def pair_tasks(a):
    # a has length r>=4; pairs of 1-based positions a,a+1 spaced by 3,
    # with first start 2 or 3 and last start r-3 or r-2.
    r=len(a);assert r>=4
    for i in (2,3):
        for j in (r-3,r-2):
            if j>=i and (j-i)%3==0:
                return [a[t-1:t+1] for t in range(i,j+1,3)]
    raise AssertionError(('pair tasks',r))


def maximal_add(S,vertices,C,eligible=lambda v:True):
    for v in vertices:
        if v not in S and not any(w in S for w in C[v]) and eligible(v):S.add(v)


def color_three(K):
    # Exact DSATUR diagnostic; the existence proof uses Brooks's theorem.
    result={}
    for cc in nx.connected_components(K):
        G=K.subgraph(cc)
        greedy=nx.coloring.greedy_color(G,strategy='saturation_largest_first')
        if max(greedy.values(),default=0)<=2:
            result.update({v:c+1 for v,c in greedy.items()});continue
        col={}
        def visit():
            if len(col)==len(G):return True
            u=max((v for v in G if v not in col),key=lambda v:(len({col[w] for w in G[v] if w in col}),G.degree(v)))
            forbid={col[w] for w in G[u] if w in col}
            for c in sorted(R-forbid):
                col[u]=c
                if visit():return True
                del col[u]
            return False
        assert visit(),('3color',list(G.edges))
        result.update(col)
    return result


def path_word(L,a,b):
    assert L>=2 and a in R and b in R
    if L==2:assert a!=b;return [a,b]
    if L==3:assert a!=b;return [a,min(R-{a,b}),b]
    if L==4:
        x,y=sorted(P-{a,b})[:2]
        return [a,x,y,b]
    k=(L-5)//3;r=L-3*k
    templates={5:([1,2,4,3,1],[1,2,3,1,2]),6:([1,2,3,4,2,1],[1,2,3,4,1,2]),7:([1,2,3,1,2,3,1],[1,2,3,1,4,3,2])}
    if a==b:m={1:a,**dict(zip((2,3),sorted(R-{a}))),4:4}
    else:m={1:a,2:b,3:min(R-{a,b}),4:4}
    w=[m[i] for i in templates[r][a!=b]]
    for _ in range(k):
        x,y=w[:2];z=min(R-{x,y});w=[x,y,z]+w
    assert len(w)==L and w[0]==a and w[-1]==b
    assert all(w[i]!=w[j] for i in range(L) for j in range(i+1,min(L,i+3)))
    return w


def color_normal(C,Q,stats=None):
    stats=stats if stats is not None else Counter()
    V=set(C);assert set(Q)==V
    H2={v for v in C if C.degree(v)==1};H3={v for v in C if C.degree(v)==0}
    assert all(C.degree(v)==2 or Q.degree(v)==3-C.degree(v) for v in C)
    M={v for v in C if Q.degree(v)==1 and Q.degree(next(iter(Q[v])))==1}
    owner={v:next(iter(Q[v])) for v in C if Q.degree(v)==1 and Q.degree(next(iter(Q[v])))>=2}
    for v in V:
        assert Q.degree(v)<=3 and (C.degree(v)==2 if Q.degree(v)<=1 else C.degree(v)==3-Q.degree(v))
    for h in H2|H3:assert all(Q.degree(v)==1 and C.degree(v)==2 for v in Q[h])
    comps=ordered_components(C);S=set();tasks=[]
    for kind,a in comps:
        if kind!='cycle':continue
        ms=set(a)&M
        if ms:
            s=set();maximal_add(s,[v for v in a if v in ms],C)
            b={w for v in s for w in C[v]}
            J=nx.Graph();J.add_nodes_from(b)
            for v in b:
                for w in nx.single_source_shortest_path_length(C,v,cutoff=2):
                    if w in b and v!=w:J.add_edge(v,w)
                if v in M:
                    w=next(iter(Q[v]))
                    if w in b:J.add_edge(v,w)
            k4=[set(K) for K in nx.connected_components(J) if len(K)==4 and all(J.degree(v)==3 for v in K)]
            if k4:
                assert len(k4)==1 and k4[0]==b and b<=M
                t=min(s);u,v=tuple(C[t]);new={u,v}
                if len(s)==4:
                    partners={next(iter(Q[u])),next(iter(Q[v]))}
                    new.add(next(w for w in s if set(C[w])==partners))
                assert all(not(set(C[v])&new) for v in new)
                maximal_add(new,[v for v in a if v in ms],C);s=new;stats['K4 repairs']+=1
            S|=s
            for run in split_runs(a,S,True):
                if len(run)>=4:
                    ts=pair_tasks(run);assert all(v not in M for t in ts for v in t);tasks+=ts
        elif len(a)==5:tasks.append(a)
    for kind,a in comps:
        if kind=='path' and len(a)>=4:tasks+=pair_tasks(a)
    assert len(set(v for t in tasks for v in t))==sum(map(len,tasks))
    # Capacitated Hall matching. Each task is matched to a group copy.
    Bp=nx.Graph();left=[('task',i) for i in range(len(tasks))];Bp.add_nodes_from(left)
    for i,task in enumerate(tasks):
        for v in task:
            key=owner.get(v,v);cap=2 if key in H3 else 1
            for j in range(cap):Bp.add_edge(('task',i),('group',key,j))
    matching=nx.algorithms.bipartite.maximum_matching(Bp,top_nodes=left) if left else {}
    for i,task in enumerate(tasks):
        key=matching['task',i][1]
        S.add(next(v for v in task if owner.get(v,v)==key))
    assert not any(set(C[v])&S for v in S)
    count=Counter(owner[v] for v in S if v in owner)
    for v in sorted(V-H2-H3):
        if v in S or set(C[v])&S:continue
        h=owner.get(v)
        if h is None or count[h]<(2 if h in H3 else 1):
            S.add(v)
            if h is not None:count[h]+=1
    assert all(count[h]<=1 for h in H2) and all(count[h]<=2 for h in H3)
    B={w for v in S for w in C[v]};Kverts=B|H2
    assert not S&Kverts and M<=S|B
    flex={h for h in H2 if any(v not in S|B for v in Q[h])}
    zero={};leaf={}
    for h in flex:
        zs=set(Q[h])&S;ps=set(Q[h])-(S|B)
        assert len(zs)==len(ps)==1;zero[h]=next(iter(zs));leaf[h]=next(iter(ps))
    K=nx.Graph();K.add_nodes_from(Kverts)
    for v in Kverts:
        for w in nx.single_source_shortest_path_length(C,v,cutoff=2):
            if w!=v and w in Kverts:K.add_edge(v,w)
        for w in Q[v]:
            if w in Kverts:K.add_edge(v,w)
    assert max(dict(K.degree()).values(),default=0)<=3
    assert not any(len(cc)==4 and all(K.degree(v)==3 for v in cc) for cc in nx.connected_components(K))
    color={v:0 for v in S};color.update(color_three(K.subgraph(Kverts-flex)))
    # Classify flexible centers; all ordinary nonfixed core vertices colored first.
    gadgets={};special=set()
    for kind,a in comps:
        if kind=='hub':continue
        if kind=='cycle':
            if not set(a)&S:
                n=len(a);assert n!=5 and not set(a)&M
                z=next((k for k in range(n//4+1) if (n-4*k)%3==0),None);assert z is not None
                w=[1,2,3]*((n-4*z)//3)+[1,2,3,4]*z
                color.update(zip(a,w));continue
            for run in split_runs(a,S,True):
                assert len(run)<=3 or not set(a)&M
                if len(run)>=2:color.update(zip(run,path_word(len(run),color[run[0]],color[run[-1]])))
                else:assert run[0] in color
            continue
        for run in split_runs(a,S,False):
            assert len(run)<=3
            if len(run)<3:continue
            h,x,j=run
            fs=[v for v in (h,j) if v in flex]
            if not fs:
                assert h in color and j in color and color[h]!=color[j]
                color[x]=min(R-{color[h],color[j]})
            elif len(fs)==1:
                b=j if h in flex else h;h=fs[0]
                assert b in color and x not in color and x not in Kverts
                gadgets[x]=('pair',(h,),color[b]);special.add(h)
            else:
                assert len(a)==3 and not set(a)&S
                gadgets[x]=('triple',(h,j),None);special.update((h,j))
    safe=flex-special
    assert set(color)|safe|special|set(gadgets)|H3==V
    assert not set(color)&(safe|special|set(gadgets)|H3)
    # Gadget dependencies, with directed edges from each flexible center to its positive leaf's gadget.
    D=nx.DiGraph();D.add_nodes_from(gadgets)
    edge_owner={}
    for x,(_,hs,_) in gadgets.items():
        for h in hs:
            y=leaf[h]
            if y in gadgets:
                assert (x,y) not in edge_owner
                D.add_edge(x,y);edge_owner[x,y]=h
    assert max(dict(D.in_degree()).values(),default=0)<=1
    cycles=list(nx.simple_cycles(D));cycle_nodes=set(v for cy in cycles for v in cy)
    stats['pair gadgets']+=sum(k=='pair' for k,_,_ in gadgets.values())
    stats['triple gadgets']+=sum(k=='triple' for k,_,_ in gadgets.values())
    stats['gadget cycles']+=len(cycles);stats['max gadget cycle']=max(stats['max gadget cycle'],max(map(len,cycles),default=0))
    stats['safe centers']+=len(safe)
    targets={}
    def message(x):
        assert x not in cycle_nodes
        if x not in targets:
            kind,hs,b=gadgets[x]
            targets[x]=None if kind=='triple' else target(hs[0])
        return targets[x]
    def target(h):
        y=leaf[h]
        return message(y) if y in gadgets else color[y]
    # Safe sources: conservative targets independent of zero palettes.
    safe_lists={}
    for h in safe:
        # No safe center can have more than one positive core vertex at distance <=2.
        nbr=[v for v in nx.single_source_shortest_path_length(C,h,cutoff=2) if v!=h and v not in S]
        assert len(nbr)<=1 and all(v in color or v in safe for v in nbr)
        forbid={color[v] for v in nbr if v in color};t=target(h)
        safe_lists[h]=R-forbid-({t} if t is not None else set());assert safe_lists[h]
    for h in sorted(safe):
        if h in color:continue
        v=next((v for v in nx.single_source_shortest_path_length(C,h,cutoff=2) if v!=h and v in safe),None)
        if v is None:color[h]=min(safe_lists[h])
        else:
            assert v not in color
            color[h],color[v]=next((a,b) for a,b in product(safe_lists[h],safe_lists[v]) if a!=b)
    Zpalette={z:{color[w] for w in C[z]} for z in S}
    assert all(len(s)==2 and s<=R for s in Zpalette.values())
    def options(h,x,t):
        A=Zpalette[zero[h]]
        return (P-{x,t}) if x in A else A-{t}
    visited=set()
    def extend(x,incoming=None):
        assert x not in visited and x not in cycle_nodes
        k,hs,b=gadgets[x];ys=[target(h) for h in hs]
        vals=None
        if k=='pair':
            h=hs[0];A=Zpalette[zero[h]];t=ys[0]
            vals=next(((c,a) for c in sorted(R-{b,incoming}) for a in sorted(P-{b,c,t}) if {a,c}&A),None)
        else:
            h,j=hs
            vals=next(((c,a,b) for c in sorted(R-{incoming}) for a in sorted(options(h,c,ys[0])) for b in sorted(options(j,c,ys[1])) if a!=b),None)
        assert vals is not None,('extension',k,x,incoming,ys,[Zpalette[zero[h]] for h in hs])
        color[x]=vals[0];color.update(zip(hs,vals[1:]));visited.add(x)
        for h in hs:
            y=leaf[h]
            if y in gadgets:extend(y,color[h])
            else:assert color[h]!=color[y]
    for cy in cycles:
        for i,x in enumerate(cy):
            k,hs,b=gadgets[x];y=cy[(i+1)%len(cy)];h=edge_owner[x,y]
            A=Zpalette[zero[h]];color[x]=min(A-{b})
        for i,x in enumerate(cy):
            k,hs,b=gadgets[x];y=cy[(i+1)%len(cy)];h=edge_owner[x,y];c=color[x]
            if k=='pair':color[h]=min(P-{b,c,color[y]})
            else:
                j=next(j for j in hs if j!=h);color[j]=min(options(j,c,target(j)))
                color[h]=min(P-{c,color[j],color[y]})
            visited.add(x)
        for i,x in enumerate(cy):
            y=cy[(i+1)%len(cy)];h=edge_owner[x,y]
            for j in gadgets[x][1]:
                if j==h:continue
                z=leaf[j]
                if z in gadgets:extend(z,color[j])
                else:assert color[z]!=color[j]
    for h in safe:
        y=leaf[h]
        if y in gadgets:extend(y,color[h])
        else:assert color[y]!=color[h]
    for x in gadgets:
        if x not in visited and D.in_degree(x)==0:extend(x)
    assert visited==set(gadgets)
    # Final low-neighbor extensions. Color all degree-three vertices except isolated H3 first.
    for h in H2:
        assert color[h]>0
        for v in Q[h]:
            if color[v]:assert color[h]!=color[v]
    for m in M:
        assert {color[v] for v in [m,*C[m]]}-{0}<=R
    # Build full graph and color low vertices (including H3-star centers).
    G=C.copy();mid={}
    for u,v in Q.edges:
        x=('mid',min(u,v),max(u,v));G.add_edges_from([(u,x),(x,v)]);mid[frozenset((u,v))]=x
    for h in H3:
        zs=[v for v in Q[h] if not color[v]];ps=[v for v in Q[h] if color[v]]
        ans=None
        for a in sorted(P-{color[v] for v in ps}):
            lists=[sorted(P-Zpalette[z]-{a}) for z in zs]
            for w in product(*lists):
                if len(set(w))==len(w):ans=(a,w);break
            if ans:break
        assert ans is not None
        color[h]=ans[0]
        for z,t in zip(zs,ans[1]):color[mid[frozenset((h,z))]]=t
        for v in ps:color[mid[frozenset((h,v))]]=0
    F={v:{color[w] for w in [v,*C[v]]}-{0} for v in C}
    for u,v in Q.edges:
        x=mid[frozenset((u,v))]
        if x in color:continue
        if color[u] and color[v]:assert color[u]!=color[v];color[x]=0
        else:
            avail=P-F[u]-F[v];assert avail,('midpoint',u,v,F[u],F[v])
            color[x]=4 if 4 in avail else min(avail)
    for v in C:
        if Q.degree(v)==0 and v not in H3:
            x=('leaf',v);G.add_edge(v,x);color[x]=0 if color[v] else min(P-F[v])
    assert set(color)==set(G)
    assert all(G.degree(v)==3 for v in C)
    assert all(color[u]!=color[v] for u,v in G.edges)
    for v in G:
        if color[v]:assert all(v==w or color[v]!=color[w] for w in nx.single_source_shortest_path_length(G,v,cutoff=2)),('distance2',v,color[v])
    stats['graphs']+=1;stats['vertices']+=len(G)
    return G,color


def make_normal(rng,short=False):
    C=nx.Graph();Q=nx.Graph();internal=[];h2=[];h3=[]
    def add(kind,n):
        a=list(range(len(C),len(C)+n));C.add_nodes_from(a)
        if kind=='cycle':C.add_edges_from(zip(a,a[1:]+a[:1]));internal.extend(a)
        elif kind=='path':C.add_edges_from(zip(a,a[1:]));h2.extend((a[0],a[-1]));internal.extend(a[1:-1])
        else:h3.append(a[0])
    np=rng.randrange(0,20 if short else 10)
    for _ in range(np):add('path',rng.choice([2,3,3,3,4,5,6]) if short else rng.randrange(2,31))
    for _ in range(rng.randrange(0,10)):add('cycle',rng.choice([3,4,5,5,6,7,8,9,10]) if short else rng.randrange(3,31))
    for _ in range(rng.randrange(0,10)):add('hub',1)
    need=2*len(h2)+3*len(h3)
    while len(internal)<max(need,3):add('cycle',rng.randrange(3,11))
    Q.add_nodes_from(C);rng.shuffle(internal)
    for h in h2:
        for _ in range(2):Q.add_edge(h,internal.pop())
    for h in h3:
        for _ in range(3):Q.add_edge(h,internal.pop())
    while len(internal)>=2 and rng.random()<0.95:Q.add_edge(internal.pop(),internal.pop())
    return C,Q


def local_lemmas():
    from itertools import combinations
    A=[set(x) for x in combinations(R,2)];cnt=0
    for b,a,t,d in product(R,A,P|{None},P|{None}):
        if t is not None and d==t:continue
        assert any({x,h}&a for x in R-{b,d} for h in P-{b,x,t});cnt+=1
    for a,b,t,u,d in product(A,A,P|{None},P|{None},P|{None}):
        assert any(h!=j and {h,x}&a and {j,x}&b for x in R-{d} for h in P-{x,t} for j in P-{x,u});cnt+=1
    # Cycle gadgets: selected input x is in the cycle-output palette.
    for a,b,x,nxt,t in product(A,A,R,R,P|{None}):
        if x not in a:continue
        assert any(h!=j and {j,x}&b for j in P-{x,t} for h in P-{x,nxt});cnt+=1
    for L in range(2,501):
        for a,b in product(R,repeat=2):
            if L<=3 and a==b:continue
            path_word(L,a,b);cnt+=1
    for L in range(4,501):
        tasks=pair_tasks(list(range(1,L+1)))
        assert tasks[0][0] in (2,3) and tasks[-1][-1] in (L-2,L-1)
        assert all(t[0]+1==t[1] for t in tasks)
        assert all(u[0]-t[0]==3 for t,u in zip(tasks,tasks[1:]));cnt+=1
    return cnt


def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--trials',type=int,default=2000);p.add_argument('--seed',type=int,default=5711);args=p.parse_args()
    print('local lemma checks',local_lemmas(),'PASS',flush=True)
    rng=random.Random(args.seed);stats=Counter()
    for i in range(args.trials):
        C,Q=make_normal(rng,short=i%2==0)
        try:color_normal(C,Q,stats)
        except Exception:
            print('FAIL trial',i,'C',list(C.edges),'Q',list(Q.edges),'nodes',list(C));raise
        if (i+1)%500==0:print('interim',i+1,dict(stats),flush=True)
    print('PASS',dict(stats),'seed',args.seed)
if __name__=='__main__':main()
