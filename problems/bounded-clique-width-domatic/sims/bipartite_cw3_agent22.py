"""Constructive coloring theorem for bipartite clique-width at most three."""
from collections import defaultdict
from random import Random


def vertical_color(parent, batches, q):
    """batches: (keys, vertical path root-to-leaf); preserve min(q,len(keys)) palette."""
    def chain(v):
        a=[]
        while v is not None:
            a.append(v); v=parent[v]
        return a[::-1]
    depth={v:len(chain(v))-1 for v in parent}
    prev=[[] for _ in range(q)]
    out={}
    for keys,path in sorted(batches,key=lambda bp:depth[bp[1][0]] if bp[1] else -1):
        if not path:
            out.update((key,i%q) for i,key in enumerate(keys));continue
        p=set(path); a=set(chain(path[0])); used=[0]*q
        assert all(parent[path[i+1]]==path[i] for i in range(len(path)-1))
        for key in keys:
            def score(c):
                reach=max((depth[x] for z in prev[c] for x in z&p),default=-1)
                last=max((depth[x] for z in prev[c] for x in z&a),default=-1) if reach<0 else 0
                return reach,last,used[c],c
            c=min(range(q),key=score)
            out[key]=c; used[c]+=1; prev[c].append(p)
        assert len({out[key] for key in keys})==min(q,len(keys))
    return out


def pure_color(R,T,adj,palette):
    """Every connected induced subgraph with both sides nonempty has a universal-side vertex."""
    R=set(R); T=set(T)
    if not R:return {}
    q=len(palette);assert q
    if q==1:return dict.fromkeys(R,palette[0])
    rem=R|T; comps=[]
    while rem:
        todo=[next(iter(rem))]; rem.remove(todo[0]); C=set(todo)
        while todo:
            for x in adj[todo.pop()]&rem:
                C.add(x);todo.append(x);rem.remove(x)
        comps.append(C)
    if len(comps)>1:
        out={};offset=0
        for C in comps:
            S=R&C
            if not S:continue
            p=[palette[(offset+i)%q] for i in range(min(q,len(S)))]
            out.update(pure_color(S,T&C,adj,p));offset+=len(S)
        return out
    if not T:
        assert len(R)==1
        return {next(iter(R)):palette[0]}
    for x in R:
        if T<=adj[x]:
            out=pure_color(R-{x},T,adj,palette[1:]);out[x]=palette[0];return out
    for y in T:
        if R<=adj[y]:return pure_color(R,T-{y},adj,palette)
    raise AssertionError(('not pure',R,T))


class Node:
    def __init__(self,kind,children,labels,side,adj,join=None):
        self.kind=kind;self.children=children;self.labels=labels;self.side=side;self.adj=adj;self.join=join
        self.parent=None
        for c in children:c.parent=self
        sides=defaultdict(set)
        for x,l in labels.items():sides[l].add(side[x])
        self.mixed_labels={l for l,s in sides.items() if len(s)>1}
        self.mixed=bool(self.mixed_labels)


def leaf(v,label,side):return Node('v',[],{v:label},{v:side},{v:set()})
def union(a,b):
    assert not (a.labels.keys()&b.labels.keys())
    return Node('u',[a,b],a.labels|b.labels,a.side|b.side,a.adj|b.adj)
def relabel(a,i,j):return Node('r',[a],{v:j if l==i else l for v,l in a.labels.items()},a.side,a.adj)
def join(a,i,j):
    assert i!=j
    I=[v for v,l in a.labels.items() if l==i];J=[v for v,l in a.labels.items() if l==j]
    assert I and J and all(a.side[x]!=a.side[y] for x in I for y in J)
    adj={v:set(s) for v,s in a.adj.items()}
    for x in I:adj[x].update(J)
    for y in J:adj[y].update(I)
    return Node('j',[a],a.labels,a.side,adj,(i,j))


def color_expression(root,U,q):
    """Return resource coloring and assert the decomposition is exact."""
    nodes=[]
    def walk(a):
        nodes.append(a)
        for c in a.children:walk(c)
    walk(root)
    blocks=[a for a in nodes if not a.mixed and (a.parent is None or a.parent.mixed)]
    mark=[a for a in nodes if a.mixed and a.kind=='j']
    markset=set(mark)
    par={}
    for a in mark:
        b=a.parent
        while b is not None and b not in markset:b=b.parent
        par[a]=b
    owner={x:a for a in blocks for x in a.labels}
    assert len(owner)==len(root.labels) and sum(len(a.labels) for a in blocks)==len(owner)
    paths={}
    for x,b in owner.items():
        a=b.parent;path=[]
        while a is not None:
            if a.labels[x] in a.mixed_labels:break
            if a in markset:
                assert a.labels[x] in a.join
                path.append(a)
            a=a.parent
        paths[x]=tuple(path[::-1])
    V=list(root.labels)
    for i,x in enumerate(V):
        for y in V[:i]:
            if root.side[x]==root.side[y]:continue
            internal=owner[x] is owner[y] and y in owner[x].adj[x]
            external=bool(set(paths[x])&set(paths[y]))
            assert (y in root.adj[x])==(internal or external)
    out={}
    for side in [0,1]:
        classes=[]
        for a in blocks:
            lab=defaultdict(list)
            for x,l in a.labels.items():
                if x in U and a.side[x]==side:lab[l].append(x)
            for R in lab.values():
                p=paths[R[0]];assert all(paths[x]==p for x in R)
                classes.append((a,R,p))
        raw=vertical_color(par,[(R,p) for a,R,p in classes],q)
        for a,R,p in classes:
            palette=sorted({raw[x] for x in R})
            T=[y for y in a.labels if a.side[y]!=side]
            c=pure_color(R,T,a.adj,palette)
            assert set(c.values())==set(palette)
            for y in T:assert len({c[x] for x in a.adj[y]&set(R)})==min(len(palette),len(a.adj[y]&set(R)))
            out.update(c)
    assert set(out)==set(U)
    for v in V:
        S=root.adj[v]&U
        assert len({out[x] for x in S})>=min(q,(len(S)+2)//3),(v,S,q,out)
    return out


def random_expr(rng,n,pure_bias):
    # Most leaves follow a fixed side-to-label convention; occasional changes
    # create mixed sinks. Every requested join is actually bipartite-valid.
    def build(lo,hi):
        if hi-lo==1:
            side=rng.randrange(2)
            label=(side+1 if rng.random()<pure_bias else rng.randrange(1,4))
            return leaf(lo,label,side)
        k=rng.randrange(lo+1,hi);a=union(build(lo,k),build(k,hi))
        for _ in range(rng.randrange(2,7)):
            labels=defaultdict(set)
            for x,l in a.labels.items():labels[l].add(a.side[x])
            possible=[(i,j) for i in labels for j in labels if i<j and len(labels[i])==len(labels[j])==1 and labels[i]!=labels[j]]
            if possible and rng.random()<0.68:a=join(a,*rng.choice(possible))
            elif rng.random()<0.75:
                i=rng.choice(list(labels));j=rng.choice([l for l in range(1,4) if l!=i]);a=relabel(a,i,j)
        return a
    return build(0,n)


def structured_expr(rng,n):
    # Join-bearing tree, with a mixed sink carried upward from each leaf block.
    # At a branching node active sets can merge and then one whole side can be
    # deactivated into label 3, recreating the two-live-label regime.
    counter=iter(range(10000000))
    def make_bag(side,label,amount):
        a=leaf(next(counter),label,side)
        for _ in range(amount-1):a=union(a,leaf(next(counter),label,side))
        return a
    def rec(k):
        if k<=1:
            a=join(union(make_bag(0,1,rng.randint(1,7)),make_bag(1,2,rng.randint(1,7))),1,2)
            # Independently add both kinds to a genuinely mixed sink.
            sink=union(make_bag(0,3,1),make_bag(1,3,1))
            a=union(a,sink)
        else:
            t=rng.randrange(1,k);a=union(rec(t),rec(k-t))
            # More active resources or targets with labels 1 and 2.
            for side in [0,1]:
                if rng.random()<0.8:a=union(a,make_bag(side,side+1,rng.randint(1,4)))
            if 1 in a.labels.values() and 2 in a.labels.values():a=join(a,1,2)
            if rng.random()<0.8:a=relabel(a,rng.choice([1,2]),3)
        return a
    return rec(n)


def test():
    rng=Random(22031226);queries=0;expressions=0;positive=0
    for _ in range(300):
        n=rng.randrange(1,45);p={0:None}
        for v in range(1,n):p[v]=rng.randrange(v)
        paths=[]
        for bottom in p:
            a=bottom;s=[]
            while a is not None:s.append(a);a=p[a]
            for i in range(len(s)):paths.append(tuple(s[:i+1][::-1]))
        batches=[];k=0
        for i in range(rng.randrange(1,65)):
            m=rng.randrange(1,8);keys=list(range(k,k+m));k+=m
            batches.append((keys,rng.choice(paths)))
        q=rng.randrange(1,12);c=vertical_color(p,batches,q)
        for Q in paths:
            S=[x for keys,P in batches if set(P)&set(Q) for x in keys]
            assert len({c[x] for x in S})==min(q,len(S))
            queries+=1
    for i in range(280):
        a=random_expr(rng,rng.randrange(5,48),rng.choice([0.3,0.65,0.95])) if i<200 else structured_expr(rng,rng.randrange(1,9))
        for _ in range(4):
            q=rng.randrange(1,10);U={v for v in a.labels if rng.random()<0.85}
            c=color_expression(a,U,q);expressions+=1
            positive+=sum(len(a.adj[v]&U)>2 and len(a.adj[v]&U)>=3*(q-1)+1 for v in a.labels)
    print('PASS:',queries,'vertical path queries;',expressions,'expression/weight/color checks;',positive,'nontrivial rainbow-threshold targets')

if __name__=='__main__':test()
