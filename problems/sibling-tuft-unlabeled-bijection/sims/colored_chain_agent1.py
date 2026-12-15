"""Color-wise sibling/monochromatic-tuft symmetry and twin conversion.
Each color has its own signed stack; the exact lift swaps arbitrary color subsets.
Graphs are vertex-colored by integer colors 0,...,k-1, all present or absent allowed.
No graph-isomorphism queries in construction (only in tests).
"""
from collections import Counter
from dataclasses import dataclass
from itertools import combinations, product
import random
import networkx as nx

@dataclass
class Patch:
    M: nx.Graph
    b: tuple
    S: tuple  # k tuples of nonzero patch vectors
    T: tuple

@dataclass
class Lift:
    a: tuple
    b: tuple
    P: Patch


def col(G,v): return G.nodes[v]['c']

def multiplicities(G,k):
    return tuple(sum(col(G,v)==i for v in G) for i in range(k))

def measure(G,k,twin=False):
    closed=Counter((col(G,v),frozenset([v,*G[v]])) for v in G)
    s=tuple(max((m-1 for (d,_),m in closed.items() if d==c),default=0) for c in range(k))
    if twin:
        opened=Counter((col(G,v),frozenset(G[v])) for v in G)
        t=tuple(max((m-1 for (d,_),m in opened.items() if d==c),default=0) for c in range(k))
    else:
        t=tuple(max((sum(G.degree(u)==1 and col(G,u)==c for u in G[v])
                    for v in G if col(G,v)==c),default=0) for c in range(k))
    return s,t


def quotient(G):
    groups={}
    for v in G: groups.setdefault((col(G,v),frozenset([v,*G[v]])),[]).append(v)
    cells=list(groups.values()); idx={v:i for i,C in enumerate(cells) for v in C}
    M=nx.Graph(); M.add_nodes_from((i,{'c':col(G,C[0])}) for i,C in enumerate(cells))
    M.add_edges_from((idx[v],idx[w]) for v,w in G.edges if idx[v]!=idx[w])
    return M,cells


def eligible(G,c,t):
    return {v for v in G if col(G,v)==c and sum(G.degree(u)==1 and col(G,u)==c for u in G[v])>=t+1}


def pack(G,marks,t):
    # marks[c] maps marked root -> batch index; all marked roots have color c.
    k=len(t);deleted=set()
    for c in range(k):
        assert set(marks[c])<=eligible(G,c,t[c])
        for v in marks[c]:
            deleted.update([u for u in G[v] if G.degree(u)==1 and col(G,u)==c][:t[c]+1])
    M,cells=quotient(G.subgraph(set(G)-deleted))
    bare=tuple(sum(v not in marks[col(G,v)] for v in C) for C in cells)
    T=tuple(tuple(tuple(sum(marks[c].get(v,-1)==j for v in C) for C in cells)
                  for j in range(max(marks[c].values(),default=-1)+1)) for c in range(k))
    return Patch(M,bare,((),)*k,T)


def new(G,c):
    v=len(G);G.add_node(v,c=c);return v


def unpack(P,t):
    assert not any(P.S)
    G=nx.Graph();k=len(t);marks=tuple({} for _ in range(k));roots=[]
    for i,b in enumerate(P.b):
        c=col(P.M,i);R=[new(G,c) for _ in range(b)]
        for j,row in enumerate(P.T[c]):
            for _ in range(row[i]):
                v=new(G,c);R.append(v);marks[c][v]=j
                for _ in range(t[c]+1):G.add_edge(v,new(G,c))
        assert R;G.add_edges_from(combinations(R,2));roots.append(R)
    for i,j in P.M.edges:G.add_edges_from((u,v) for u in roots[i] for v in roots[j])
    return G,marks


def replaced(x,i,v): return x[:i]+(v,)+x[i+1:]


def left(P,s,t):
    k=len(s)
    for c in range(k):
        d=s[c]+2;extra=tuple(b//d if col(P.M,i)==c else 0 for i,b in enumerate(P.b))
        if any(extra):
            return Patch(P.M,tuple(b-d*e for b,e in zip(P.b,extra)),replaced(P.S,c,P.S[c]+(extra,)),P.T)
        if P.S[c]:
            return Patch(P.M,tuple(b+d*e for b,e in zip(P.b,P.S[c][-1])),replaced(P.S,c,P.S[c][:-1]),P.T)
    G,marks=unpack(P,t)
    for c in range(k):
        E=eligible(G,c,t[c]);m=marks[c]
        if not E:assert not m;continue
        if set(m)==E:
            j=max(m.values());m={v:i for v,i in m.items() if i!=j}
        else:
            j=max(m.values(),default=-1)+1;m=dict(m);m.update((v,j) for v in E-set(m))
        return pack(G,replaced(marks,c,m),t)
    return None


def transpose(X,colors):
    a,b=X.a,X.b;P=X.P;k=len(a)
    return Lift(tuple(b[i] if i in colors else a[i] for i in range(k)),
                tuple(a[i] if i in colors else b[i] for i in range(k)),
                Patch(P.M,P.b,tuple(P.T[i] if i in colors else P.S[i] for i in range(k)),
                      tuple(P.S[i] if i in colors else P.T[i] for i in range(k))))


def swapped(s,t,colors):
    k=len(s);return (tuple(t[i] if i in colors else s[i] for i in range(k)),
                    tuple(s[i] if i in colors else t[i] for i in range(k)))


def sign(X,s,t):
    return (sum(x-y for x,y in zip(s,X.a))+sum(x-y for x,y in zip(t,X.b))+
            sum(map(len,X.P.S))+sum(map(len,X.P.T)))%2


def check(X,s,t,n):
    P=X.P;k=len(s);assert nx.is_connected(P.M) and not any(measure(P.M,k)[0])
    assert all(v>=0 for v in P.b)
    assert all(u-v in (0,1) and v>=0 for U,V in [(s,X.a),(t,X.b)] for u,v in zip(U,V))
    for c in range(k):
        for row in P.S[c]+P.T[c]:
            assert any(row) and len(row)==len(P.M) and min(row)>=0
            assert all(not x or col(P.M,i)==c for i,x in enumerate(row))
    assert all(P.b[i]+sum(row[i] for L in (P.S,P.T) for rows in L for row in rows)>0 for i in P.M)
    assert n==tuple(sum(b for i,b in enumerate(P.b) if col(P.M,i)==c)+
                    (X.a[c]+2)*sum(map(sum,P.S[c]))+(X.b[c]+2)*sum(map(sum,P.T[c])) for c in range(k))


def cap_toggle(X,G,s,t,twin=False):
    u,v=measure(G,len(s),twin)
    for i,(h,m) in enumerate(zip(s,u)):
        if m<h:return Lift(replaced(X.a,i,2*h-1-X.a[i]),X.b,X.P)
    for i,(h,m) in enumerate(zip(t,v)):
        if m<h:return Lift(X.a,replaced(X.b,i,2*h-1-X.b[i]),X.P)
    return None


def left_exact(X,s,t,twin=False):
    Y=twin_left(X.P,X.a,X.b) if twin else left(X.P,X.a,X.b)
    if Y is not None:return Lift(X.a,X.b,Y)
    if twin:
        G,S,T=twin_unpack(X.P,X.a,X.b);assert not any(S) and not any(T)
    else:
        G,marks=unpack(X.P,X.b);assert not any(marks)
    return cap_toggle(X,G,s,t,twin)

METRICS=Counter()


def exact_swap(G,k,colors,validate=False):
    s,t=measure(G,k);n=multiplicities(G,k)
    if len(G)<=2 or all(s[c]==t[c] for c in colors):return G.copy()
    ss,tt=swapped(s,t,colors);X=Lift(s,t,pack(G,tuple({} for _ in range(k)),t));steps=0
    while True:
        if validate:check(X,s,t,n)
        Y=left_exact(transpose(X,colors),ss,tt)
        if Y is None:
            Z=transpose(X,colors);H,m=unpack(Z.P,Z.b);assert not any(m) and measure(H,k)==(ss,tt)
            METRICS['swap_calls']+=1;METRICS['swap_steps']+=steps;METRICS['swap_max']=max(METRICS['swap_max'],steps)
            return H
        Y=transpose(Y,colors)
        if validate:assert sign(X,s,t)!=sign(Y,s,t)
        X=left_exact(Y,s,t);assert X is not None
        if validate:assert sign(X,s,t)!=sign(Y,s,t)
        steps+=2


def coherent_swap(G,k,colors,validate=False):
    # Anchor each orientation orbit to the cap pair with s_c<=t_c in every color.
    s,t=measure(G,k);A={c for c in range(k) if s[c]>t[c]};D={c for c in colors if s[c]!=t[c]}
    if not D:return G.copy()
    H=exact_swap(G,k,A,validate);return exact_swap(H,k,A^D,validate)


def twin_pack(G,S,T,k):
    groups={};membership={};blocks=[]
    for kind,marks in enumerate((S,T)):
        for c in range(k):
            for j,B in enumerate(marks[c]):
                for C in B:
                    i=len(blocks);blocks.append((c,kind,j,C))
                    for v in C:assert v not in membership;membership[v]=i
    for v in G:
        if v not in membership:
            membership[v]=len(blocks);blocks.append((col(G,v),2,-1,[v]))
    H=nx.Graph();H.add_nodes_from((i,{'c':c}) for i,(c,_,_,_) in enumerate(blocks))
    H.add_edges_from((membership[v],membership[w]) for v,w in G.edges if membership[v]!=membership[w])
    M,cells=quotient(H)
    bare=tuple(sum(blocks[i][1]==2 for i in C) for C in cells)
    def chain(kind,marks):
        return tuple(tuple(tuple(sum(blocks[i][:3]==(c,kind,j) for i in C) for C in cells)
                    for j in range(len(marks[c]))) for c in range(k))
    return Patch(M,bare,chain(0,S),chain(1,T))


def twin_unpack(P,s,t):
    k=len(s);G=nx.Graph();S=tuple([[] for _ in L] for L in P.S);T=tuple([[] for _ in L] for L in P.T);patches=[]
    for i,b in enumerate(P.b):
        c=col(P.M,i);blocks=[[new(G,c)] for _ in range(b)]
        for kind,cap,rows,marks in [(0,s,P.S,S),(1,t,P.T,T)]:
            for j,row in enumerate(rows[c]):
                for _ in range(row[i]):
                    B=[new(G,c) for _ in range(cap[c]+2)];blocks.append(B);marks[c][j].append(B)
                    if kind==0:G.add_edges_from(combinations(B,2))
        assert blocks
        for A,B in combinations(blocks,2):G.add_edges_from((v,w) for v in A for w in B)
        patches.append([v for B in blocks for v in B])
    for i,j in P.M.edges:G.add_edges_from((v,w) for v in patches[i] for w in patches[j])
    return G,S,T


def twin_left(P,s,t):
    G,S,T=twin_unpack(P,s,t);k=len(s);assert nx.is_connected(G), 'multicolor domain excludes exceptional singleton'
    for kind,caps,marks in [(0,s,S),(1,t,T)]:
        for c in range(k):
            d=caps[c]+2;groups={}
            for v in G:
                if col(G,v)==c:
                    key=frozenset([v,*G[v]]) if kind==0 else frozenset(G[v]);groups.setdefault(key,[]).append(v)
            if not any(len(C)>=d for C in groups.values()):assert not marks[c];continue
            occupied={v for B in marks[c] for C in B for v in C};batch=[]
            for C in groups.values():
                C=[v for v in C if v not in occupied]
                batch.extend(C[i:i+d] for i in range(0,len(C)-d+1,d))
            if batch:L=marks[c]+[batch]
            else:assert marks[c];L=marks[c][:-1]
            if kind==0:return twin_pack(G,replaced(S,c,L),T,k)
            return twin_pack(G,S,replaced(T,c,L),k)
    return None


def exact_twin(G,k,reverse=False,validate=False):
    assert len(set(col(G,v) for v in G))>=2 and len(G)>=3
    s,t=measure(G,k,reverse);n=multiplicities(G,k);empty=tuple([] for _ in range(k))
    X=Lift(s,t,twin_pack(G,empty,empty,k) if reverse else pack(G,tuple({} for _ in range(k)),t));steps=0
    while True:
        if validate:check(X,s,t,n)
        Y=left_exact(X,s,t,not reverse)
        if Y is None:
            if reverse:H,m=unpack(X.P,X.b);assert not any(m)
            else:H,S,T=twin_unpack(X.P,X.a,X.b);assert not any(S) and not any(T)
            assert measure(H,k,not reverse)==(s,t)
            METRICS['twin_calls']+=1;METRICS['twin_steps']+=steps;METRICS['twin_max']=max(METRICS['twin_max'],steps)
            return H
        if validate:assert sign(X,s,t)!=sign(Y,s,t)
        X=left_exact(Y,s,t,reverse);assert X is not None
        if validate:assert sign(X,s,t)!=sign(Y,s,t)
        steps+=2


def reduction(G):
    G=G.copy()
    while True:
        old=len(G)
        if old<=1:return G
        leaves=[v for v in G if G.degree(v)==1 and col(G,v)==col(G,next(iter(G[v])))]
        if len(leaves)==old:return G.subgraph([next(iter(G))]).copy()
        G.remove_nodes_from(leaves);G,_=quotient(G)
        if len(G)==old:return G


def iso(G,H):return nx.is_isomorphic(G,H,node_match=lambda x,y:x['c']==y['c'])


def verify(G,k,rng,all_subsets=False):
    n=multiplicities(G,k);s,t=measure(G,k)
    colors=[set(i for i in range(k) if bits>>i&1) for bits in range(1,1<<k)] if all_subsets else [{i for i in range(k) if rng.random()<.5}]
    for C in colors:
        H=exact_swap(G,k,C,True);assert measure(H,k)==swapped(s,t,C) and multiplicities(H,k)==n and nx.is_connected(H)
        assert iso(G,exact_swap(H,k,C,True)) and iso(reduction(G),reduction(H))
        p=list(G);rng.shuffle(p);assert iso(H,exact_swap(nx.relabel_nodes(G,dict(zip(G,p))),k,C,True))
    if len(G)>=3 and sum(x>0 for x in n)>=2:
        H=exact_twin(G,k,False,True);assert measure(H,k,True)==(s,t) and multiplicities(H,k)==n
        assert iso(G,exact_twin(H,k,True,True))
        H=exact_twin(G,k,True,True);assert measure(H,k)==measure(G,k,True) and multiplicities(H,k)==n
        assert iso(G,exact_twin(H,k,False,True))
    A={i for i in range(k) if rng.random()<.5};B={i for i in range(k) if rng.random()<.5}
    assert iso(coherent_swap(coherent_swap(G,k,A,True),k,B,True),coherent_swap(G,k,A^B,True))


def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--exhaustive-order',type=int,default=5);p.add_argument('--random',type=int,default=200);p.add_argument('--max-order',type=int,default=25)
    args=p.parse_args();rng=random.Random(32358);count=0
    for G in nx.graph_atlas_g():
        if G and len(G)<=args.exhaustive_order and nx.is_connected(G):
            for colors in product(range(2),repeat=len(G)):
                nx.set_node_attributes(G,dict(zip(G,colors)),'c');verify(G,2,rng,True);count+=1
    for _ in range(args.random):
        n=rng.randrange(3,args.max_order+1);k=rng.randrange(2,5);G=nx.random_labeled_tree(n,seed=rng.randrange(2**32)); density=rng.choice([.0,.03,.1,.25,.5,.9])
        for u,v in combinations(G,2):
            if rng.random()<density:G.add_edge(u,v)
        nx.set_node_attributes(G,{v:rng.randrange(k) for v in G},'c');verify(G,k,rng)
    print('two-color assignments on connected atlas representatives',count,'random connected candidates',args.random,'max order',args.max_order)
    print('metrics',dict(METRICS));print('PASS: independent exact swaps, coherent action, color multiplicities, reduction, and two-direction twin conversion')

if __name__=='__main__':main()
