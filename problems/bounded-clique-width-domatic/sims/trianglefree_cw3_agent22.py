"""Triangle-free width-three extension of bipartite_cw3_agent22.py."""
from collections import defaultdict
from random import Random
from bipartite_cw3_agent22 import vertical_color

class Node:
    def __init__(self,kind,children,labels,adj,join=None):
        self.kind=kind;self.children=children;self.labels=labels;self.adj=adj;self.join=join;self.parent=None
        for c in children:c.parent=self
        self.impure_labels={labels[v] for v in labels if any(labels[w]==labels[v] for w in adj[v])}
        self.impure=bool(self.impure_labels)

def leaf(v,label):return Node('v',[],{v:label},{v:set()})
def union(a,b):return Node('u',[a,b],a.labels|b.labels,a.adj|b.adj)
def relabel(a,i,j):return Node('r',[a],{v:j if l==i else l for v,l in a.labels.items()},a.adj)
def join(a,i,j):
    I=[v for v,l in a.labels.items() if l==i];J=[v for v,l in a.labels.items() if l==j]
    adj={v:set(s) for v,s in a.adj.items()}
    for x in I:adj[x].update(J)
    for y in J:adj[y].update(I)
    return Node('j',[a],a.labels,adj,(i,j))
def trianglefree(a):return all(not (N&a.adj[w]) for v,N in a.adj.items() for w in N)

def comps(V,adj):
    rem=set(V);out=[]
    while rem:
        todo=[next(iter(rem))];C=set(todo);rem-=C
        while todo:
            for x in adj[todo.pop()]&rem:
                C.add(x);todo.append(x);rem.remove(x)
        out.append(C)
    return out

def bipartition(V,adj):
    side={}
    for v in V:
        if v in side:continue
        side[v]=0;todo=[v]
        while todo:
            x=todo.pop()
            for y in adj[x]&V:
                if y in side:assert side[x]!=side[y],(x,y)
                else:side[y]=1-side[x];todo.append(y)
    return side

def last_join(a,V):
    # Restrict the pure expression to V. Find a highest nonempty join
    # after the final effective union. In a connected nontrivial restriction
    # there cannot be a nonempty two-operand union above that join.
    if a.kind=='j':
        i,j=a.join;I={v for v in V if a.labels[v]==i};J={v for v in V if a.labels[v]==j}
        if I and J:return I,J,V-I-J
    children=[c for c in a.children if V&c.labels.keys()]
    assert len(children)==1 and V<=children[0].labels.keys(),('bad last join',a.kind,V)
    return last_join(children[0],V)

def pure_exact(a,R,T,palette):
    """Exact per-neighborhood palettes for any restriction of an independent-label block."""
    R=set(R);T=set(T);q=len(palette)
    if not R:return {}
    if q==1:return dict.fromkeys(R,palette[0])
    cc=comps(R|T,a.adj)
    if len(cc)>1:
        out={};offset=0
        for C in cc:
            S=R&C
            if not S:continue
            p=[palette[(offset+i)%q] for i in range(min(q,len(S)))]
            out.update(pure_exact(a,S,T&C,p));offset+=len(S)
        return out
    if not T:
        assert len(R)==1
        return {next(iter(R)):palette[0]}
    A,B,C=last_join(a,R|T)
    if not A<=R:A,B=B,A
    assert A<=R and B<=T
    CR=C&R;CT=C&T
    assert all(not(a.adj[x]&B) for x in CT) and all(not(a.adj[x]&A) for x in CR)
    assert all(B<=a.adj[x] for x in A)
    assert all(not (a.adj[x]&C) for x in C)
    s=min(q,len(A))
    out=pure_exact(a,A,CT,palette[:s])
    if s==q:out.update(dict.fromkeys(CR,palette[0]))
    else:out.update(pure_exact(a,CR,B,palette[s:]))
    return out

def pure_class(a,S,palette):
    side=bipartition(set(a.labels),a.adj);out={};offset=0;q=len(palette)
    for i in [0,1]:
        R={v for v in S if side[v]==i};T={v for v in a.labels if side[v]!=i}
        if not R:continue
        p=[palette[(offset+j)%q] for j in range(min(q,len(R)))]
        out.update(pure_exact(a,R,T,p));offset+=len(R)
    assert set(out.values())==set(palette)
    for v in a.labels:
        N=a.adj[v]&S
        assert len({out[x] for x in N})==min(q,len(N)),('local exact failed',v,N,q)
    return out

def color_expression(root,U,q):
    assert trianglefree(root)
    nodes=[]
    def walk(a,parent=None):
        a.parent=parent;nodes.append(a)
        for c in a.children:walk(c,a)
    walk(root)
    blocks=[a for a in nodes if not a.impure and (a.parent is None or a.parent.impure)]
    mark=[a for a in nodes if a.impure and a.kind=='j' and all(i in a.labels.values() for i in a.join)]
    markset=set(mark);par={}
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
            if a.labels[x] in a.impure_labels:break
            if a in markset:
                assert a.labels[x] in a.join
                path.append(a)
            a=a.parent
        paths[x]=tuple(path[::-1])
    V=set(root.labels);H={v:set() for v in V}
    for a in mark:
        i,j=a.join;I={v for v,l in a.labels.items() if l==i};J={v for v,l in a.labels.items() if l==j}
        for x in I:H[x].update(J)
        for y in J:H[y].update(I)
    side=bipartition(V,H)
    for x in V:
        for y in V-{x}:
            internal=owner[x] is owner[y] and y in owner[x].adj[x]
            external=side[x]!=side[y] and bool(set(paths[x])&set(paths[y]))
            assert (y in H[x])==external
            assert (y in root.adj[x])==(internal or external)
    classes=[]
    for a in blocks:
        lab=defaultdict(list)
        for x,l in a.labels.items():
            if x in U:lab[l].append(x)
        for C in lab.values():
            p=paths[C[0]];assert all(paths[x]==p for x in C)
            assert not p or len({side[x] for x in C})==1
            classes.append((a,C,p))
    raw={}
    for i in [0,1]:
        raw.update(vertical_color(par,[(C,p) for a,C,p in classes if p and side[C[0]]==i],q))
    out={}
    for a,C,p in classes:
        palette=sorted({raw[x] for x in C}) if p else list(range(min(q,len(C))))
        out.update(pure_class(a,set(C),palette))
    for v in V:
        S=H[v]&U
        assert len({out[x] for x in S})==min(q,len(S))
        S=root.adj[v]&U
        assert len({out[x] for x in S})>=min(q,(len(S)+2)//3),(v,S,q,out)
    return out

def random_expr(rng,n):
    def build(lo,hi):
        if hi-lo==1:return leaf(lo,rng.randrange(1,4))
        k=rng.randrange(lo+1,hi);a=union(build(lo,k),build(k,hi))
        for _ in range(rng.randrange(2,8)):
            labels=set(a.labels.values());possible=[]
            for i in labels:
                for j in labels:
                    if i<j:
                        b=join(a,i,j)
                        if trianglefree(b):possible.append((i,j))
            if possible and rng.random()<0.7:a=join(a,*rng.choice(possible))
            elif rng.random()<0.9:
                i=rng.choice(list(labels));j=rng.choice([l for l in range(1,4) if l!=i]);a=relabel(a,i,j)
        return a
    return build(0,n)

def odd_cactus(rng,k):
    counter=iter(range(10000000))
    def bag(label):
        a=leaf(next(counter),label)
        for _ in range(rng.randrange(1,5)):a=union(a,leaf(next(counter),label))
        return a
    def cycle5():
        left=join(union(bag(2),bag(1)),1,2)
        right=join(union(bag(2),bag(3)),2,3)
        a=relabel(join(union(left,right),1,3),1,3)
        return relabel(join(union(a,bag(1)),1,2),2,3)
    def rec(k):
        a=cycle5()
        left=k-1
        while left:
            t=rng.randint(1,left);a=union(a,relabel(rec(t),1,2));left-=t
        if k>1:a=relabel(join(a,1,2),2,3)
        return a
    return rec(k)

def test():
    rng=Random(22031227);checks=0;nonbip=0;positive=0
    for i in range(560):
        a=random_expr(rng,rng.randrange(5,46)) if i<480 else odd_cactus(rng,rng.randrange(1,7))
        try:bipartition(set(a.labels),a.adj)
        except AssertionError:nonbip+=1
        for _ in range(4):
            q=rng.randrange(1,9);U={v for v in a.labels if rng.random()<0.86}
            color_expression(a,U,q);checks+=1
            positive+=sum(len(a.adj[v]&U)>2 and len(a.adj[v]&U)>=3*(q-1)+1 for v in a.labels)
    print('PASS:',checks,'triangle-free expression/weight/color checks;',nonbip,'nonbipartite expressions;',positive,'nontrivial rainbow-threshold targets')
if __name__=='__main__':test()
