#!/usr/bin/env python3
"""Diagnostic for disjoint-union resource palette closure (multipartite components)."""
from collections import Counter, defaultdict
from itertools import combinations
import random
from multipartite_resource_agent46 import Expr, classes, class_of, path_color, multipartite, random_expr, tint


def union_palette(e, comp, parts, weights, q):
    copies=[(v,i) for v in e.dfs() if v in comp for i in range(weights.get(v,0))]
    for u,v in combinations([v for v in comp if weights.get(v,0)],2):
        assert (v in e.neighbors(u))==(comp[u]==comp[v] and parts[u]!=parts[v])
    cs=classes(e,copies)
    hom=lambda A:len({comp[x[0]] for x in A})==1
    het=lambda A:len({comp[x[0]] for x in A})>=2
    big=lambda A:len(A)>=q
    region=[any(het(A) and big(A) for A in row) for row in cs]
    fam=set();witness={};marks=set();kind={}
    for n,(labs,_,op) in enumerate(e.nodes):
        if not region[n] or not op or op[0]!='join':continue
        i,j=op[1:];A,B=cs[n][i],cs[n][j]
        if not labs[i] or not labs[j]:continue
        for C in (A,B):
            if big(C):fam.add(C);witness.setdefault(C,n)
        if A and B:
            assert hom(A) and hom(B)
            marks.add(n);kind[n]=2
        elif (A and not big(A)) or (B and not big(B)):
            marks.add(n);kind[n]=1
    minimal=[A for A in fam if not any(B<A for B in fam)]
    reserves={};reserved_group={}
    for j,A in enumerate(minimal):
        for i,x in enumerate(sorted(A)[:q]):
            assert x not in reserves
            reserves[x]=i;reserved_group[x]=j
    assert all(len({reserves[x] for x in A if x in reserves})==q for A in fam)
    allhom={A for row in cs for A in row if hom(A)}
    atoms=[A for A in allhom if not any(A<B for B in allhom)]
    atom_of={x:i for i,A in enumerate(atoms) for x in A}
    assert len(atom_of)==len(copies)
    supports=[set() for _ in atoms];active=[set() for _ in cs]
    for n,row in enumerate(cs):
        if not region[n]:continue
        for A in row:
            if hom(A):
                i=atom_of[next(iter(A))];assert A<=atoms[i]
                supports[i].add(n);active[n].add(i)
        assert len(active[n])<=2
    depth=e.depths();types={}
    for i in sorted(range(len(atoms)),key=lambda i:min((depth[n] for n in supports[i]),default=10**9)):
        S=supports[i]
        if not S:types[i]=0;continue
        root=min(S,key=depth.get)
        assert all(n==root or e.parents[n] in S for n in S)
        forbidden={types[j] for j in active[root] if j in types}
        assert len(forbidden)<=1
        types[i]=next(t for t in (0,1) if t not in forbidden)
    for A in active:assert len({types[i] for i in A})==len(A)
    typ=lambda x:types[atom_of[x]]
    paths={};batches=defaultdict(list)
    for x in copies:
        if x in reserves:continue
        chain=list(e.chain(e.leaf[x[0]]))
        block=next(n for n in chain if e.parents[n] is None or region[e.parents[n]])
        assert not region[block]
        lab=next(i for i,A in enumerate(cs[block]) if x in A)
        paths[x]=tuple(reversed([n for n in chain if n in marks and not big(class_of(cs[n],x))]))
        batches[block,lab,typ(x)].append(x)
    col=dict(reserves)
    for t in (0,1):
        B=[xs for (block,lab,tt),xs in batches.items() if tt==t]
        col.update(path_color(paths,B,e,q))
    # Repair local batch palettes without changing any late path palette.
    old_parts=e.parts
    for (block,lab,t),B in batches.items():
        A=cs[block][lab];palette=sorted({col[x] for x in B});p=len(palette)
        assert p==min(q,len(B))
        if not hom(A):
            assert len(B)<q;continue
        w=Counter(x[0] for x in B)
        e.parts={v:parts[v] for v in w}
        if p==1:continue
        new,*_=multipartite(e,w,p)
        cnt=Counter(new.values())
        for c in range(p):
            if cnt[c]:continue
            x=next(x for x,z in new.items() if cnt[z]>1)
            cnt[new[x]]-=1;new[x]=c;cnt[c]+=1
        by_v=defaultdict(list)
        for x in sorted(B):by_v[x[0]].append(x)
        for v,xs in by_v.items():
            for i,x in enumerate(xs):col[x]=palette[new[v,i]]
        assert {col[x] for x in B}==set(palette)
    e.parts=old_parts
    # Verify exact vertical-query palettes survived repair and separate phase bounds.
    checks=Counter();maxima=[0]*5
    for v in e.leaf:
        N=e.neighbors(v);seen={x for x in copies if x[0] in N};r=len({col[x] for x in seen})
        checks['target']+=1
        if r==q:continue
        checks['missing']+=1
        rs={x for x in seen if x in reserves}
        assert len({reserved_group[x] for x in rs})<=3
        assert len(rs)<=3*r
        chain=list(e.chain(e.leaf[v]));block=next(n for n in chain if e.parents[n] is None or region[e.parents[n]])
        local=set();pure=set();other=set();same=set();large=set();frozen=set()
        for n in chain:
            labs,_,op=e.nodes[n]
            if not op or op[0]!='join':continue
            i,j=op[1:]
            if v in labs[i]:a,b=i,j
            elif v in labs[j]:a,b=j,i
            else:continue
            A,B=cs[n][a],cs[n][b];new=set(B)-reserves.keys()
            if not region[n]:local|=new;continue
            if B:assert not big(B)
            if not A:pure|=new
            elif het(A):frozen|=new
            elif big(A):large|=new
            else:
                own=atom_of[next(iter(A))]
                for x in new:
                    (same if atom_of[x]==own else other).add(x)
        assert not frozen
        assert len(local)<=240*r,(v,r,len(local))
        assert len(pure)<=2*r,(v,r,len(pure))
        assert len(other)<=r,(v,r,len(other))
        assert len(same)<=2*(q-1),(v,r,len(same),q)
        assert len(large)<=2*r,(v,r,len(large))
        assert seen==rs|local|pure|other|same|large
        assert len(seen)<=248*r+2*(q-1)
        for i,X in enumerate((rs,pure,other,same,large)):maxima[i]=max(maxima[i],len(X))
    return col,checks,len(minimal),len(atoms),len(marks),maxima


def resource_parts(e,rng):
    # Greedily grow a P3-complement-free component partition.
    def classify(V):
        un=set(V);comp={};parts={};c=0;p=0
        while un:
            v=un.pop();C={v};todo=[v]
            for x in todo:
                for y in list(un & e.neighbors(x)):
                    un.remove(y);todo.append(y);C.add(y)
            rem=set(C)
            while rem:
                x=rem.pop();P={x}|(rem-e.neighbors(x));rem-=P
                for y in P:
                    if (C-P)-e.neighbors(y) or (P-{y}) & e.neighbors(y):return None
                    comp[y]=c;parts[y]=p
                p+=1
            c+=1
        return comp,parts
    V=[];order=list(e.leaf);rng.shuffle(order)
    for v in order:
        if rng.random()<.12:continue
        if classify(V+[v]) is not None:V.append(v)
    return classify(V)


def structured(e,rng,k,branch):
    comp={};parts={};cnum=0;pnum=0
    def newpart(root,label,size,c):
        nonlocal pnum
        p=pnum;pnum+=1
        for _ in range(size):
            v=len(e.leaf);root=e.batch(root,label,1,p);comp[v]=c;parts[v]=p
        return root
    def component(k,c):
        if branch and k>=4 and rng.random()<.6:
            A=component(k//2,c);B=component(k-k//2,c)
            B=e.relabel(B,1,2);A=e.union(A,B);A=e.join(A,1,2);return e.relabel(A,2,1)
        root=None
        for _ in range(k):
            root=e.batch(root,1,rng.randint(0,2)) # target shares accumulator label
            root=newpart(root,2,rng.randint(1,5),c)
            root=e.join(root,1,2);root=e.relabel(root,2,1)
        return root
    root=None
    for j in range(k):
        if j==0 or (branch and rng.random()<.4):
            A=component(rng.randint(2,7),cnum)
            root=A if root is None else e.union(root,A)
        else:
            for _ in range(rng.randint(2,7)):
                if rng.random()<.55:root=e.batch(root,1,rng.randint(1,3))
                if rng.random()<.55:root=e.batch(root,2,rng.randint(1,3))
                root=newpart(root,2,rng.randint(1,5),cnum)
                root=e.join(root,1,2);root=e.relabel(root,2,1)
                if rng.random()<.3:
                    root=e.batch(root,2,1);root=e.join(root,1,2);root=e.relabel(root,2,1)
        root=e.relabel(root,1,0)
        if rng.random()<.7:
            root=e.batch(root,1,rng.randint(1,3));root=e.join(root,0,1);root=e.relabel(root,1,0)
        cnum+=1
    e.root=root
    return comp,parts


def main():
    rng=random.Random(4620261204);stats=Counter();maxima=[0]*5
    for name in ('random','linear','branch'):
        for _ in range(70 if name=='random' else 35):
            if name=='random':e=random_expr(rng,rng.randint(8,28));comp,parts=resource_parts(e,rng)
            else:e=Expr();comp,parts=structured(e,rng,rng.randint(3,6),name=='branch')
            for q in (2,3,5,8):
                weights={v:rng.randint(0,6) for v in comp}
                _,checks,reserves,atoms,marks,maxs=union_palette(e,comp,parts,weights,q)
                stats.update(checks);stats['cases']+=1;stats['reserves']+=reserves;stats['atoms']+=atoms;stats['marks']+=marks
                for i,x in enumerate(maxs):maxima[i]=max(maxima[i],x)
        print(name,dict(stats),maxima,flush=True)
    print('PASS',dict(stats),'maxreserve/pure/other/same/large',maxima)
if __name__=='__main__':main()
