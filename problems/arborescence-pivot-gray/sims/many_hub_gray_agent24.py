#!/usr/bin/env python3
"""General hub-layer lifting and cycle stitching. Hubs are -1,...,-k;
EXIT=-k-1, nonnegative labels are targets in flexible successor forests.
Only standard library and the earlier functional-hub construction are used.
"""
from itertools import product
from random import Random
from functional_scc_gray_agent24 import (
    cube_path, cube_adjacent_path, punctured_path, grid_cycle, cut_cycle)


def mask(S):
    return sum(1 << i for i in S)


def splice(C,D,a,b,u,v):
    return cut_cycle(C,a,b)+cut_cycle(D,v,u)


def snake_paths(paths):
    p=[0]
    for q in paths:
        p=[x|y for j,y in enumerate(q) for x in (p if j%2==0 else p[::-1])]
    return p


def punctured_with_edge(S,x,y):
    c=(x^y).bit_length()-1
    p=cube_path(sorted(S),x,c)
    j=p.index(0)
    return p[j+1:]+p[:j]


def puncture_product(blocks):
    return snake_paths([punctured_path(sorted(S),min(S)) for S in blocks])


def fibre_cycles(path,C,splices):
    """Product of a path on disjoint bit support and a cycle C.
    Use two distinct edges of C in alternation, preserving all other edges.
    """
    out=[path[0]|z for z in C]
    for j in range(1,len(path)):
        a,b=splices[(j-1)%2]
        u,v=path[j-1],path[j]
        out=splice(out,[v|z for z in C],u|a,u|b,v|a,v|b)
    return out


def cycle_edges(C):
    return list(zip(C,C[1:]+C[:1]))


def allowed_edge(n,blocks,x,y):
    c=(x^y).bit_length()-1
    if x^y!=1<<c:return False
    if any(not (x&mask(S)) or not (y&mask(S)) for S in blocks):return False
    used=set().union(*blocks)
    f=n-len(used)
    if f<1:return False
    nonsingle=[S for S in blocks if len(S)>1]
    return not (f==1 and c not in used and len(nonsingle)==1 and
                len(nonsingle[0])==2 and (x&mask(nonsingle[0])).bit_count()==2)


# Hamilton cycles of P3 x P3 x K2 through a rung at a corner, side, centre.
# Triples (i,j,b) are encoded 100*i+10*j+b.
BASE_PRISM={
    (0,0): [0,1,101,100,200,201,211,210,220,221,121,21,20,120,110,111,11,10],
    (0,1): [10,11,21,20,120,121,221,220,210,211,201,200,100,0,1,101,111,110],
    (1,1): [110,111,121,21,20,120,220,221,211,210,200,201,101,100,0,1,11,10]
}


def prism_two_p3(S,T,c,x):
    p=punctured_path(sorted(S),min(S));q=punctured_path(sorted(T),min(T))
    i=p.index(x&mask(S));j=q.index(x&mask(T))
    # Reflect and swap axes to reduce the requested rung to its orbit representative.
    if i==2:p=p[::-1];i=0
    if j==2:q=q[::-1];j=0
    if i>j:p,q=q,p;i,j=j,i
    return [p[z//100]|q[z//10%10]|((z%10)<<c) for z in BASE_PRISM[i,j]]


def even_edge_path(n,blocks,x,y):
    """Exact adjacent-endpoint construction for every even puncture-product layer.
    Raises on the unique exceptional kind (P3 ladder middle rung, up to fixed bits).
    """
    blocks=[set(S) for S in blocks]
    assert allowed_edge(n,blocks,x,y)
    c=(x^y).bit_length()-1
    used=set().union(*blocks); free=sorted(set(range(n))-used)
    if not any(len(S)>1 for S in blocks):
        fixed=mask(used)
        return [fixed|z for z in cube_adjacent_path(free,x&~fixed,y&~fixed)]
    # Internal edge: spanning path through that edge in its punctured factor;
    # make that factor fastest, so it occurs at every other constrained assignment.
    if c in used:
        pp=[]
        for S in blocks:
            if c in S:pp.insert(0,punctured_with_edge(S,x&mask(S),y&mask(S)))
            else:pp.append(punctured_path(sorted(S),min(S)))
        P=snake_paths(pp);Q=cube_path(free,x&~mask(used))
        C=[P[i]|Q[j] for i,j in grid_cycle(len(P),len(Q))]
        return cut_cycle(C,x,y)
    # Free edge with two or more free bits: preserve it in every constrained row.
    if len(free)>=2:
        Q=cube_path(free,x&~mask(used),c)
        C=fibre_cycles(puncture_product(blocks),Q,[(Q[1],Q[2]),(Q[2],Q[3])])
        return cut_cycle(C,x,y)
    # One free bit: split a block with >=3 bits on a bit set in x.
    big=next((S for S in blocks if len(S)>=3),None)
    if big is not None:
        j=next(i for i in big if x>>i&1);bit=1<<j
        other=[S for S in blocks if S is not big]
        R=sorted(big-{j});Q=cube_path([c]+R)
        # All c-rungs in the full half; splice along non-c edges.
        sp=[e for e in cycle_edges(Q) if e[0]^e[1]!=1<<c][:2]
        full=[bit|z for z in fibre_cycles(puncture_product(other),Q,sp)]
        P=puncture_product(other+[set(R)])
        low=[P[i]|(b<<c) for i,b in grid_cycle(len(P),2)]
        z=next(z for z in (P[0],P[-1]) if z!=(x&~(1<<c))^bit)
        C=splice(full,low,bit|z,bit|z|(1<<c),z,z|(1<<c))
        return cut_cycle(C,x,y)
    # All blocks size 1 or 2. Two P3 factors already suffice for all rungs.
    pairs=[S for S in blocks if len(S)==2]
    if len(pairs)>=2:
        S,T=pairs[:2];Q=prism_two_p3(S,T,c,x)
        local=(x&mask(S|T))|(x&(1<<c));target=frozenset((local,local^(1<<c)))
        sp=[e for e in cycle_edges(Q) if frozenset(e)!=target][:2]
        C=fibre_cycles(puncture_product([U for U in blocks if U is not S and U is not T]),Q,sp)
        return cut_cycle(C,x,y)
    assert len(pairs)==1
    # P3 ladder: requested rung is at an end, not the middle.
    P=puncture_product(blocks)
    C=[P[i]|(b<<c) for i,b in grid_cycle(len(P),2)]
    return cut_cycle(C,x,y)


def forest_info(parent,k):
    dest=[];paths=[]
    for i in range(len(parent)):
        S=set()
        while i>=0:
            assert i not in S
            S.add(i);i=parent[i]
        assert -k<=i<0
        dest.append(i);paths.append(S)
    return dest,paths


def constraints(info,labels):
    k=len(labels);exit=-k-1;dest,paths=info
    arrows={};route={}
    for i,l in enumerate(labels,1):
        h=-i
        arrows[h]=dest[l] if l>=0 else l
        route[h]=paths[l] if l>=0 else set()
    done=set();blocks=[]
    for h in arrows:
        path=[];position={}
        while h!=exit and h not in done and h not in position:
            position[h]=len(path);path.append(h);h=arrows[h]
        if h in position:
            S=set().union(*(route[g] for g in path[position[h]:]))
            if not S:return None
            blocks.append(S)
        done.update(path)
    assert sum(map(len,blocks))==len(set().union(*blocks))
    return blocks


def literal_valid(parent,labels,x):
    k=len(labels);exit=-k-1
    for v in range(-k,len(parent)):
        seen=set()
        while v!=exit:
            if v in seen:return False
            seen.add(v)
            if v<0:v=labels[-v-1]
            else:v=exit if (x>>v)&1 else parent[v]
    return True


def all_layers(parent,labelsets):
    info=forest_info(parent,len(labelsets));L={}
    for a in product(*labelsets):
        B=constraints(info,a)
        if B is not None:L[a]=B
    return L


def common_good_toggles(n,B,C,t):
    return [i for i in range(n) if allowed_edge(n,B,t,t^(1<<i)) and allowed_edge(n,C,t,t^(1<<i))]


def lift_even(parent,L,order):
    """Lift an ordered kernel path if one alternating class of joins is good.
    All nonstar even-layer instances have every join good. In star instances
    only the explicitly characterized pairs of size-two layers can fail.
    """
    n=len(parent);t=mask(i for i,p in enumerate(parent) if p<0)
    assert set(order)==set(L) and len(order)==len(L)
    good=[common_good_toggles(n,L[a],L[b],t) for a,b in zip(order,order[1:])]
    parity=next((p for p in (0,1) if all(good[i] for i in range(p,len(good),2))),None)
    assert parity is not None
    joins=[t^(1<<g[0]) if i%2==parity else t for i,g in enumerate(good)]
    out=[]
    for i,a in enumerate(order):
        B=L[a]
        left=joins[i-1] if i else None;right=joins[i] if i<len(joins) else None
        if left is None and right is None:left=t
        if left is None:left=t if right!=t else t^(1<<next(c for c in range(n) if allowed_edge(n,B,t,t^(1<<c))))
        if right is None:right=t if left!=t else t^(1<<next(c for c in range(n) if allowed_edge(n,B,t,t^(1<<c))))
        out.extend((a,x) for x in even_edge_path(n,B,left,right))
    return out


def dfs_tree(L,labelsets):
    """True DFS tree in the kernel Hamming graph, with <= k children/vertex."""
    if not L:return [],{}
    root=next(iter(L));T={root:[]};order=[root]
    def neigh(a):
        for j,S in enumerate(labelsets):
            for b in S:
                z=a[:j]+(b,)+a[j+1:]
                if b!=a[j] and z in L:yield z
    stack=[(root,iter(neigh(root)))]
    while stack:
        a,N=stack[-1]
        b=next(N,None)
        if b is None:stack.pop();continue
        if b in T:continue
        T[a].append(b);T[b]=[];order.append(b)
        stack.append((b,iter(neigh(b))))
    assert len(order)==len(L) and max(map(len,T.values()))<=len(labelsets)
    return order,T


def marked_cube_cycle(F,t,requests):
    """Each request (p,q) specifies edge t^p -- t^p^q on free bits.
    All p distinct, no q is a marker, and a spare free bit r is not any p or q.
    """
    P={p for p,q in requests};Q={q for p,q in requests}
    assert len(P)==len(requests) and not P&Q and P|Q<=F
    t&=mask(F)
    if not P:return cube_path(sorted(F),t)
    R=F-P;r=min(R-Q);s=min(R-{r})
    p0=t&mask(P);q0=t&mask(R);d=1<<r;e=1<<s
    mark_path=cube_path(sorted(P),p0)
    required={p0^(1<<p):q for p,q in requests}
    splices=[(q0,q0^d),(q0^e,q0^e^d)]
    def fibre(a):
        if a in required:
            q=required[a];order=[r,q]+sorted(R-{r,q});start=q0^d
        else:order=[r]+sorted(R-{r});start=q0
        return [a|z for z in cube_path(order,start)]
    C=fibre(mark_path[0])
    for j in range(1,len(mark_path)):
        u,v=mark_path[j-1],mark_path[j];a,b=splices[(j-1)%2]
        C=splice(C,fibre(v),u|a,u|b,v|a,v|b)
    return C


def protected_layer_cycle(n,blocks,t,requests):
    U=set().union(*blocks);F=set(range(n))-U
    C=marked_cube_cycle(F,t,requests)
    t0=t&mask(F)
    protected={frozenset((t0^(1<<p),t0^(1<<p)^(1<<q))) for p,q in requests}
    sp=[e for e in cycle_edges(C) if frozenset(e) not in protected][:2]
    assert len(sp)==2
    return fibre_cycles(puncture_product(blocks),C,sp)


def stitch_cycles(parent,labelsets,reservoir=None):
    """Hamilton cycle without any Hamilton-path assumption on the kernel.
    If reservoir is supplied it is a leaf set in one flexible forest,
    with size >= maximum DFS-tree degree+5. Otherwise use free-overlap bound.
    """
    n=len(parent);t=mask(i for i,p in enumerate(parent) if p<0)
    L=all_layers(parent,labelsets);order,T=dfs_tree(L,labelsets)
    if not order:return []
    F={a:set(range(n))-set().union(*B) for a,B in L.items()}
    d=max(len(T[a])+(i>0) for i,a in enumerate(order))
    req={a:[] for a in order};edge={}
    if reservoir is not None:
        assert len(reservoir)>=d+5
        M=set(sorted(reservoir)[:d+2]);Q=set(sorted(reservoir)[d+2:d+5])
        assert all(len(set(reservoir)-F[a])<=1 for a in order)
    else:
        assert all(len(F[a])>=max(2,2*d+1) for a in order)
        assert all(len(F[a]&F[b])>=2*d for a in order for b in T[a])
    for a in order:
        for b in T[a]:
            I=F[a]&F[b]
            if reservoir is not None:
                p=min((I&M)-{p for p,q in req[a]});q=min(I&Q)
            else:
                p,q=sorted(I-{z for e in req[a] for z in e})[:2]
            req[a].append((p,q));req[b].append((p,q));edge[a,b]=(t^(1<<p),t^(1<<p)^(1<<q))
    done={}
    for a in reversed(order):
        C=[(a,x) for x in protected_layer_cycle(n,L[a],t,req[a])]
        for b in T[a]:
            x,y=edge[a,b]
            C=splice(C,done.pop(b),(a,x),(a,y),(b,x),(b,y))
        done[a]=C
    return done[order[0]]


def check(parent,labelsets,path,cyclic=False):
    n=len(parent)
    truth={(a,x) for a in product(*labelsets) for x in range(1<<n) if literal_valid(parent,a,x)}
    assert len(path)==len(truth)==len(set(path)) and set(path)==truth
    for (a,x),(b,y) in zip(path,path[1:]+(path[:1] if cyclic else [])):
        assert sum(u!=v for u,v in zip(a,b))+(x^y).bit_count()==1
    return len(path)


def partitions(n):
    """One canonical ordered-by-size partition for each list of block sizes and f."""
    def rec(left,lo,sizes):
        if left:
            B=[];a=0
            for s in sizes:B.append(set(range(a,a+s)));a+=s
            yield B,left
        for s in range(lo,left):yield from rec(left-s,s,sizes+[s])
    yield from rec(n,1,[])


def test_layers(maxn=7):
    cases=edges=states=0
    for n in range(1,maxn+1):
        for B,f in partitions(n):
            V={x for x in range(1<<n) if all(x&mask(S) for S in B)}
            cases+=1
            for x in V:
                for c in range(n):
                    y=x^(1<<c)
                    if y not in V or y<x or not allowed_edge(n,B,x,y):continue
                    P=even_edge_path(n,B,x,y)
                    assert P[0]==x and P[-1]==y and len(P)==len(set(P))==len(V) and set(P)==V
                    assert all((a^b).bit_count()==1 for a,b in zip(P,P[1:]))
                    edges+=1;states+=len(P)
    print('puncture_products',cases,edges,states,flush=True)


def test_lifting(trials=2000):
    rng=Random(240812);counts=[0,0,0,0];states=0
    for _ in range(trials):
        k=rng.randrange(1,6);n=rng.randrange(2,9)
        parent=[rng.randrange(-k,i) for i in range(n)]
        # Direct hub arcs only toward larger-index hubs (acyclic), so layer
        # graph is the complete product and has an explicit serpentine path.
        labels=[]
        for i in range(k):
            opts=list(range(n))+[-k-1]+[-j-1 for j in range(i+1,k)]
            labels.append(rng.sample(opts,rng.randrange(1,min(4,len(opts))+1)))
        L=all_layers(parent,labels);assert len(L)==len(list(product(*labels)))
        if any(len(set().union(*B))==n for B in L.values()):counts[0]+=1;continue
        t=mask(i for i,p in enumerate(parent) if p<0)
        goodpairs=True
        for a,B in L.items():
            for i,S in enumerate(labels):
                for l in S:
                    b=a[:i]+(l,)+a[i+1:]
                    if b==a:continue
                    C=L[b]
                    good=common_good_toggles(n,B,C,t)
                    if not good:
                        # Only distinct all-but-one singleton constraints in star case.
                        assert all(p<0 for p in parent) and all(len(U)==1 for U in B+C)
                        assert len(B)==len(C)==n-1 and set().union(*B)!=set().union(*C)
                        goodpairs=False
        if not goodpairs:counts[1]+=1;continue
        path=[()]
        for S in labels:path=[a+(l,) for i,l in enumerate(S) for a in (path if i%2==0 else path[::-1])]
        P=lift_even(parent,L,path);states+=check(parent,labels,P)
        counts[2 if any(p>=0 for p in parent) else 3]+=1
    print('even_lift',counts,'states',states,flush=True)


def test_stitch(trials=100):
    rng=Random(240845);count=states=0
    for _ in range(trials):
        k=rng.randrange(2,5)
        #  k+6 leaf reservoir in forest -1; other vertices may be top leaves
        # or non-top descendants in a separate forest. Keep size moderate.
        reservoir=list(range(k+6));parent=[-1]*len(reservoir)
        for i in range(rng.randrange(2)):parent.append(-2)
        n=len(parent);labels=[]
        for i in range(k):
            opts=list(range(n))+[-k-1]+[-j-1 for j in range(k) if j!=i]
            labels.append(rng.sample(opts,rng.randrange(1,4)))
        L=all_layers(parent,labels)
        if not L:continue
        P=stitch_cycles(parent,labels,reservoir)
        states+=check(parent,labels,P,True);count+=1
    print('cycle_stitch',count,states,flush=True)


def test_stitch_strong(trials=12):
    """Every flexible vertex is targeted, all hubs lie on a direct cycle,
    and one hub has an exit. Thus the original nonroot graph is one SCC.
    Also check the independent free-overlap rule when its bound holds.
    """
    rng=Random(240901);count=states=overlap=overlapstates=0
    for _ in range(trials):
        k=rng.randrange(2,4);n=k+6
        parent=[-1]*n;labels=[[-((i+1)%k)-1] for i in range(k)]
        labels[0].append(-k-1)
        for w in range(n):labels[rng.randrange(k)].append(w)
        L=all_layers(parent,labels);P=stitch_cycles(parent,labels,list(range(n)))
        states+=check(parent,labels,P,True);count+=1
        order,T=dfs_tree(L,labels);d=max(len(T[a])+(i>0) for i,a in enumerate(order))
        F={a:set(range(n))-set().union(*B) for a,B in L.items()}
        if all(len(F[a])>=max(2,2*d+1) for a in order) and all(len(F[a]&F[b])>=2*d for a in order for b in T[a]):
            P=stitch_cycles(parent,labels);overlapstates+=check(parent,labels,P,True);overlap+=1
    print('strong_reservoir',count,states,'overlap',overlap,overlapstates,flush=True)


if __name__=='__main__':
    import sys
    test_layers(int(sys.argv[1]) if len(sys.argv)>1 else 7)
    test_lifting(int(sys.argv[2]) if len(sys.argv)>2 else 2000)
    test_stitch(int(sys.argv[3]) if len(sys.argv)>3 else 100)
    test_stitch_strong(int(sys.argv[4]) if len(sys.argv)>4 else 12)
