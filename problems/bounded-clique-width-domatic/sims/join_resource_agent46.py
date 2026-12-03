#!/usr/bin/env python3
"""Join-closure diagnostic, using cluster graph parts and the disjoint-union palette implementation."""
from collections import Counter, defaultdict
from itertools import combinations
import random
from multipartite_resource_agent46 import Expr, classes, pure_joins, extreme, cyc, tint, random_expr
from union_resource_agent46 import union_palette

def extreme_flag(seq,part,q):
    hit=None; counts=Counter()
    for i,x in enumerate(seq,1):
        counts[part[x[0]]]+=1
        if counts[part[x[0]]]==q:hit=part[x[0]];break
        if i==3*q:break
    col=extreme(seq,part,q)
    for p in set(part.values())-{hit}:
        pal=set();unreserved=False
        for x in seq:
            unreserved|=x not in col
            if x in col and part[x[0]]!=p:pal.add(col[x])
            assert not unreserved or len(pal)==q
    return col,hit

def base(e,C,cluster,palette):
    if not C:return {}
    p=len(palette)
    if p==1:return {x:palette[0] for x in C}
    w=Counter(x[0] for x in C);comp={v:cluster[v] for v in w};parts={v:v for v in w}
    new,*_=union_palette(e,comp,parts,w,p)
    cnt=Counter(new.values())
    for c in range(p):
        if not cnt[c]:
            x=next(x for x,z in new.items() if cnt[z]>1)
            cnt[new[x]]-=1;new[x]=c;cnt[c]+=1
    by_v=defaultdict(list)
    for x in sorted(C):by_v[x[0]].append(x)
    col={x:palette[new[v,i]] for v,xs in by_v.items() for i,x in enumerate(xs)}
    assert set(col.values())==set(palette)
    for t in e.leaf:
        N=e.neighbors(t);X=[x for x in C if x[0] in N];r=len({col[x] for x in X})
        assert r==p or len(X)<=(248+2*(p-1))*r
    return col

def join_palette(expr,part,cluster,weights,q):
    D=248+2*(q-1)
    copies=[(v,i) for v in expr.dfs() if v in part for i in range(weights.get(v,0))]
    for u,v in combinations([v for v in part if weights.get(v,0)],2):
        assert (tuple(sorted((u,v))) in expr.edges)==(part[u]!=part[v] or cluster[u]==cluster[v])
    prefix,ep=extreme_flag(copies,part,q);suffix,es=extreme_flag([x for x in reversed(copies) if x not in prefix],part,q)
    col=prefix|suffix; exceptional={ep,es}-{None}; n_exception=0
    for p in exceptional:
        C=[x for x in copies if part[x[0]]==p and x not in col]
        if C:n_exception+=1;col.update(base(expr,C,cluster,list(range(min(q,len(C))))))
    rem=[x for x in copies if x not in col]
    if not rem:return col,0,0,0,0,n_exception,0,0
    cs=classes(expr,rem); allcls={A for row in cs for A in row if A}; final=[A for A in cs[expr.root] if A]
    root=final[0]
    for A in final[1:]:root=root|A;allcls.add(root)
    homogeneous=lambda A:len({part[x[0]] for x in A})==1
    mixed=lambda A:not homogeneous(A)
    atoms=[A for A in allcls if homogeneous(A) and not any(A<B and homogeneous(B) for B in allcls)]
    T=set(atoms)|{A for A in allcls if mixed(A)}
    children={A:[] for A in T}
    for A in T:
        if A==root:continue
        B=min((B for B in T if A<B),key=len);children[B].append(A)
    for A in T:
        if mixed(A):assert len(children[A])==2 and children[A][0]|children[A][1]==A,("tree",A,children[A])
        else:assert not children[A]
    joins=list(pure_joins(expr,cs));selected={}; nsel=0
    def side(A,B):
        nonlocal nsel
        assert mixed(A)
        opts=[C for n,C,_ in joins if A in cs[n] and (C<=B if homogeneous(B) else C==B)]
        if not opts:return frozenset()
        S=max(opts,key=len)
        assert all(C<=S for C in opts),("nest",A,B,opts)
        nsel+=1;selected[A,B]=S;return S
    inside={}
    def small(A,S,offset):
        assert len(A)<q and S<=A
        inside.update(tint(sorted(S)+sorted(A-S),offset,q))
    def atom(A,S,offset):
        assert homogeneous(A) and S<=A
        for C,b in ((S,offset),(A-S,offset+len(S))):
            if C:inside.update(base(expr,C,cluster,cyc(b,min(q,len(C)),q)))
    def build(A,offset):
        if len(A)<q:small(A,frozenset(),offset);return
        if homogeneous(A):atom(A,frozenset(),offset);return
        L,R=children[A];bigmix=[B for B in (L,R) if mixed(B) and len(B)>=q]
        if len(bigmix)==2:
            build(L,offset);build(R,offset);return
        if len(bigmix)==1:
            B=bigmix[0];C=R if B==L else L;S=side(B,C)
            if len(C)<q:small(C,S,offset)
            else:assert homogeneous(C);atom(C,S,offset)
            build(B,offset+len(S));return
        if len(L)<q and len(R)<q:
            small(L,frozenset(),offset);small(R,frozenset(),offset+len(L));return
        build(L,offset);build(R,offset)
    build(root,0); assert set(inside)==set(rem)
    col.update(inside)
    for A in T:
        if mixed(A):assert len({col[x] for x in A})==min(q,len(A))
    for A in atoms:
        for v in expr.leaf:
            N=expr.neighbors(v);xs=[x for x in A if x[0] in N];r=len({col[x] for x in xs});assert r==q or len(xs)<=2*D*r
    # Check pure phase and post-mix contributions separately by actual edge creation.
    maxpure=maxpost=0;mixchecks=missing=0
    for v in expr.leaf:
        N=expr.neighbors(v);xs=[x for x in copies if x[0] in N];r=len({col[x] for x in xs})
        if r==q:continue
        missing+=1
        chain=list(expr.chain(expr.leaf[v]));firstmix=next((n for n in chain if any(v in lab and A for lab,A in zip(expr.nodes[n][0],cs[n]))),None)
        if firstmix is not None:
            # Every remaining copy is in the first-mix subtree for a missing-color target.
            mixchecks+=1
            present=set().union(*cs[firstmix]);assert present==set(rem),("outside first-mix",v,r,q,exceptional,len(set(rem)-present))
        pure=set()
        for n in chain:
            if n==firstmix:break
            labs,_,op=expr.nodes[n]
            if op and op[0]=='join':
                i,j=op[1:]
                if v in labs[i]:pure|=cs[n][j]
                if v in labs[j]:pure|=cs[n][i]
        post={x for x in rem if x[0] in N}-pure
        assert len(pure)<=(10*D+2)*r,("pure",len(pure),r,q,v)
        assert len(post)<=4*D*r,("post",len(post),r,q,v)
        assert len([x for x in xs if x in prefix or x in suffix])<=8*r
        maxpure=max(maxpure,len(pure));maxpost=max(maxpost,len(post))
        assert len([x for x in xs if x not in prefix and x not in suffix and part[x[0]] in exceptional])<=2*D*r
        assert len(xs)<=(16*D+10)*r
    return col,len(atoms),nsel,maxpure,maxpost,n_exception,mixchecks,missing

def classify(e,V):
    un=set(V);parts={};clusters={};p=c=0
    while un:
        v=un.pop();P={v};todo=[v]
        for x in todo:
            for y in list(un-e.neighbors(x)):
                un.remove(y);todo.append(y);P.add(y)
        remain=set(P)
        while remain:
            x=remain.pop();C={x}|(remain&e.neighbors(x));remain-=C
            for y in C:
                if (C-{y})-e.neighbors(y) or (P-C)&e.neighbors(y):return None
                parts[y]=p;clusters[y]=c
            c+=1
        p+=1
    return parts,clusters

def random_case(rng):
    e=random_expr(rng,rng.randint(9,25));V=[];order=list(e.leaf);rng.shuffle(order)
    for v in order:
        if rng.random()<.1:continue
        if classify(e,V+[v]) is not None:V.append(v)
    return e,*classify(e,V)

def structured(rng,nparts,branch):
    e=Expr();parts={};clusters={};pnum=cnum=0
    def leaf(label,resource,p,c):
        v=len(e.leaf);root=e.vertex(label)
        if resource:parts[v]=p;clusters[v]=c
        return root
    def extend(root,label,k,resource=False,p=None,c=None):
        for _ in range(k):
            A=leaf(label,resource,p,c);root=A if root is None else e.union(root,A)
        return root
    def cluster(p,c):
        root=leaf(1,True,p,c)
        for _ in range(rng.randint(1,4)):
            root=extend(root,2,1,True,p,c);root=e.join(root,1,2);root=e.relabel(root,2,1)
            if rng.random()<.35:
                root=extend(root,2,1);root=e.join(root,1,2);root=e.relabel(root,2,1)
        return root
    def part(p):
        nonlocal cnum
        root=None
        for _ in range(rng.randint(2,4)):
            A=cluster(p,cnum);cnum+=1
            root=A if root is None else e.union(root,A)
        if rng.random()<.65:root=extend(root,1,rng.randint(1,2))
        if rng.random()<.7:
            root=extend(root,2,rng.randint(1,3));root=e.join(root,1,2)
            if rng.random()<.55:root=e.relabel(root,2,1)
        return root
    def rec(k):
        nonlocal pnum
        if k==1:
            A=part(pnum);pnum+=1;return e.relabel(A,1,0)
        if branch and k>=4:
            A=rec(k//2);B=rec(k-k//2);B=e.relabel(B,0,1)
            A=e.union(A,B);A=e.join(A,0,1);A=e.relabel(A,1,0)
        else:
            A=rec(1)
            for _ in range(k-1):
                B=rec(1);B=e.relabel(B,0,1);A=e.union(A,B)
                if rng.random()<.5:A=extend(A,2,1);A=e.join(A,1,2)
                A=e.join(A,0,1);A=e.relabel(A,1,0)
        if rng.random()<.5:A=extend(A,0,1)
        return A
    rec(nparts);return e,parts,clusters

def exceptional_fixture(q):
    # t shares x's label before same-part neighbor y appears. The x- and z-bags
    # force both extreme reserves to flag P; y is otherwise unreserved.
    e=Expr();a=e.vertex(0);x=0;t=1;a=e.union(a,e.vertex(0));mixed_at=a
    y=2;a=e.union(a,e.vertex(1));a=e.join(a,0,1);a=e.relabel(a,1,0)
    z=3;a=e.union(a,e.vertex(0));u=4;a=e.union(a,e.vertex(1));a=e.join(a,0,1)
    e.root=a;p={x:0,y:0,z:0,u:1};c={x:0,y:0,z:1,u:2}
    w={x:q,y:1,z:q,u:1};copies=[(v,i) for v in e.dfs() if v in p for i in range(w[v])]
    pre,ep=extreme_flag(copies,p,q);suf,es=extreme_flag([v for v in reversed(copies) if v not in pre],p,q)
    assert ep==es==0 and (y,0) not in pre and (y,0) not in suf
    assert y in e.neighbors(t) and y not in set().union(*e.nodes[mixed_at][0])
    col,*_=join_palette(e,p,c,w,q)
    assert len({col[v] for v in col if v[0] in e.neighbors(t)})<q
    return len(e.leaf)

def main():
    rng=random.Random(4620261205);stats=Counter();maxima=[0,0]
    for q in (3,5,8,12):stats['exceptional_fixtures']+=1;stats['targets']+=exceptional_fixture(q)
    for kind in ('random','linear','branch'):
        for _ in range(75 if kind=='random' else 30):
            e,p,c=random_case(rng) if kind=='random' else structured(rng,rng.randint(3,8),kind=='branch')
            for q in (2,3,5,8):
                w={v:rng.randint(0,5) for v in p}
                col,a,s,mp,ma,exc,mix,mis=join_palette(e,p,c,w,q)
                assert len(col)==sum(w.values());stats['cases']+=1;stats['atoms']+=a;stats['selected']+=s;stats['exceptions']+=exc;stats['first_mix_checks']+=mix;stats['missing_checks']+=mis;stats['targets']+=len(e.leaf)
                maxima[0]=max(maxima[0],mp);maxima[1]=max(maxima[1],ma)
        print(kind,dict(stats),maxima,flush=True)
    print('PASS',dict(stats),'maxpure/post',maxima)
if __name__=='__main__':main()
