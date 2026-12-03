"""Weighted clique-resource palette construction for 3-expressions.
Requires independent_resource_agent9.py in the same directory (test.py locally).
All graph operations and checks are exact.
"""
try:
    from independent_resource_agent9 import Expr
except ImportError:
    from test import Expr
from collections import defaultdict, Counter
from itertools import combinations
import random


def pure_palette(E, root, weights, p):
    """Color resource copies in clique bags; all pure-phase neighborhoods and
    all resource label classes satisfy the proved diversity bounds."""
    R = {v for v, w in weights.items() if w > 0}
    N = E.nodes
    assert all(tuple(sorted((u,v))) in N[root].edges for u,v in combinations(R,2))
    if not R:return {},{},dict(marks=0,worst=0)
    copies = {v: [(v,i) for i in range(weights[v])] for v in R}
    def size(A):return sum(weights[v] for v in A)
    classes = [{i:frozenset(v for v,l in node.labels.items() if l==i and v in R) for i in range(3)} for node in N]
    family = {A for d in classes for A in d.values() if A}
    final = [A for A in classes[root].values() if A]
    while len(final)>1:
        A=final.pop();B=final.pop();C=A|B;family.add(C);final.append(C)
    parent = {};children=defaultdict(list)
    for A in family:
        supers=[B for B in family if A<B]
        if supers:
            B=min(supers,key=len);assert all(B<=C for C in supers)
            parent[A]=B;children[B].append(A)
    assert all(len(children[A])==2 and children[A][0]|children[A][1]==A and not children[A][0]&children[A][1] for A in family if len(A)>1)
    marked=set();pure=defaultdict(set)
    for k,node in enumerate(N):
        if not node.join:continue
        a,b=node.join
        if classes[k][b]:a,b=b,a
        A=classes[k][a]
        if not A or classes[k][b]:continue
        T={v for v,l in node.labels.items() if l==b}
        if not T:continue
        for t in T:pure[t]|=A
        other=[C for C in classes[k].values() if C and C!=A]
        if len(other)==1 and parent.get(A) is not None and parent[A]==parent.get(other[0]):marked.add(A)
    col={}
    def assign(A,start):
        for j,x in enumerate(x for v in sorted(A) for x in copies[v]):
            assert x not in col;col[x]=(start+j)%p
    def fill(A,counter):
        if size(A)<p or len(A)==1:assign(A,counter);return
        B,C=sorted(children[A],key=lambda X:(size(X),min(X)))
        if size(C)<p:
            # Minimal big node (both children small). Its whole palette is full.
            assign(B,0);assign(C,size(B));return
        if size(B)<p:
            assign(B,counter if B in marked else 0)
            fill(C,counter+size(B) if B in marked else counter)
        else:
            fill(B,counter);fill(C,counter)
    fill(frozenset(R),0)
    assert set(col)=={x for v in R for x in copies[v]}
    for A in family:
        assert len({col[x] for v in A for x in copies[v]})==min(p,size(A)),A
    worst=0
    for t,P in pure.items():
        r=len({col[x] for v in P for x in copies[v]})
        if r<p:
            assert size(P)<=5*r,(t,P,r,marked)
            if r:worst=max(worst,size(P)/r)
    return col,pure,dict(marks=len(marked),worst=worst)


def clique_palette(E,root,weights,q):
    R={v for v,w in weights.items() if w>0}
    assert all(tuple(sorted((u,v))) in E.nodes[root].edges for u,v in combinations(R,2))
    def dfs(n):
        if not E.nodes[n].children:return list(E.nodes[n].labels)
        return [v for k in E.nodes[n].children for v in dfs(k)]
    order=[(v,i) for v in dfs(root) if v in R for i in range(weights[v])]
    Eset=set(order[:q]+order[-q:])
    if len(order)<2*q:
        col={x:j%q for j,x in enumerate(order)};P={};diag=dict(marks=0,worst=0)
    else:
        remaining=Counter(v for v,i in order if (v,i) not in Eset)
        raw,P,diag=pure_palette(E,root,remaining,q)
        # Remaining copies in a bag have identical neighborhoods: remap their
        # local indices to the actual unreserved copies in that bag.
        pos=defaultdict(list)
        for x in order:
            if x not in Eset:pos[x[0]].append(x)
        col={pos[v][i]:c for (v,i),c in raw.items()}
        for j,x in enumerate(order[:q]):col[x]=j
        for j,x in enumerate(order[-q:]):col[x]=j
        assert set(col)==set(order)
    nei=defaultdict(set)
    for u,v in E.nodes[root].edges:nei[u].add(v);nei[v].add(u)
    worst=0;large=0;missing=0
    for t in E.nodes[root].labels:
        A=[x for x in order if x[0] in nei[t]]
        r=len({col[x] for x in A})
        if r<q:
            missing+=1
            assert len(A)<=9*r,(q,t,len(A),r)
            if r:worst=max(worst,len(A)/r)
        if len(A)>9*(q-1):large+=1;assert r==q
    return dict(marks=diag['marks'],pure_worst=diag['worst'],worst=worst,large=large,missing=missing)


def greedy_clique(E,root,rng):
    verts=list(E.nodes[root].labels);rng.shuffle(verts);edges=E.nodes[root].edges;C=[]
    for v in verts:
        if all(tuple(sorted((u,v))) in edges for u in C):C.append(v)
    return C


def structured(rng,n,targets):
    E=Expr();a=E.leaf(0);R={0}
    for i in range(n-1):
        for _ in range(rng.randrange(targets+1)):a=E.union(a,E.leaf(2))
        v=len(E.leaves);a=E.union(a,E.leaf(1));R.add(v)
        if rng.randrange(3)==0:a=E.join(a,0,2)
        a=E.join(a,0,1)
        if rng.randrange(2):a=E.join(a,1,2)
        a=E.relabel(a,1,0)
        if rng.randrange(10)==0:a=E.relabel(a,2,0)
    return E,a,R


def branched(rng,n):
    E=Expr();R=set()
    def build(m):
        if m==1:
            v=len(E.leaves);R.add(v);a=E.leaf(0)
            if rng.randrange(2):a=E.union(a,E.leaf(2));a=E.join(a,0,2)
            return a
        k=rng.randrange(1,m);a=build(k);b=build(m-k)
        b=E.relabel(b,0,1);a=E.union(a,b)
        if rng.randrange(2):a=E.union(a,E.leaf(2))
        a=E.join(a,0,1)
        for l in (0,1):
            if rng.randrange(2):a=E.join(a,l,2)
        a=E.relabel(a,1,0)
        if rng.randrange(5)==0:a=E.relabel(a,2,0)
        return a
    return E,build(n),R

if __name__=='__main__':
    rng=random.Random(9202612032);stats=Counter();worst=pworst=0
    def run(E,root,R,tag):
        global worst,pworst
        for weights in ({v:1 for v in R},{v:rng.randrange(0,20) for v in R}):
            for q in (2,3,4,5,8,12):
                d=clique_palette(E,root,weights,q);stats[tag]+=1
                for k in ('marks','large','missing'):stats[k]+=d[k]
                worst=max(worst,d['worst']);pworst=max(pworst,d['pure_worst'])
    for n in (6,12,24,48,96):
        for j in range(12):
            E,root=Expr(),None;root=E.gen(n,rng)
            for k in range(3):run(E,root,greedy_clique(E,root,rng),'random')
    for n in (8,16,32,64,96):
        for j in range(6):
            for E,root,R in (structured(rng,n,2),branched(rng,n)):run(E,root,R,'structured')
    print('PASS',dict(stats),'worst pure and final missing-color ratios',pworst,worst)
