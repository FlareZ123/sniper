#!/usr/bin/env python3
"""Constructive two-hub Gray paths, using functional_scc_gray_agent24.py.
A=-1, B=-2, EXIT=-3. Flexible vertex i has successor parent[i] in a forest
toward A or B and binary internal/exit labels. Hub labels are EXIT,
the other hub directly, or any flexible target. Equivalent labels are
collapsed before entry. The small exact solver uses no structural validity test.
"""
from itertools import product
from random import Random
from functools import lru_cache
from functional_scc_gray_agent24 import (
    cube_path, cube_adjacent_path, punctured_path, grid_cycle, cut_cycle, gray)
from two_hub_small_search import layer_solver, valid, check, subsets

A,B,EXIT=-1,-2,-3


def forest_info(parent):
    n=len(parent)
    dest=[]; paths=[]
    for i in range(n):
        s=set()
        while i>=0:
            assert i not in s
            s.add(i);i=parent[i]
        assert i in (A,B)
        dest.append(i);paths.append(frozenset(s))
    return dest,paths


def constraints(info,a,b):
    """Return disjoint punctured coordinate blocks; None if no state."""
    dest,paths=info
    def arrow(h,l):
        if l==EXIT:return EXIT,frozenset()
        if l<0:return l,frozenset()
        return dest[l],paths[l]
    u,S=arrow(A,a);v,T=arrow(B,b)
    blocks=[]
    if u==A:
        if not S:return None
        blocks.append(S)
    if v==B:
        if not T:return None
        blocks.append(T)
    if u==B and v==A:
        if not S|T:return None
        blocks.append(S|T)
    return blocks


def snake_paths(paths):
    """Hamilton path in product, bit supports disjoint; paths[0] fastest."""
    p=[0]
    for q in paths:
        p=[x|y for j,y in enumerate(q) for x in (p if j%2==0 else p[::-1])]
    return p


def splice(C,D,a,b,u,v):
    """Cut edges ab and uv, join a-u,b-v, as a cyclic list."""
    return cut_cycle(C,a,b)+cut_cycle(D,v,u)


def punctured_with_edge(S,x,y):
    c=(x^y).bit_length()-1
    p=cube_path(S,x,c)
    j=p.index(0)
    return p[j+1:]+p[:j]


def proper_edge_path(n,blocks,x,y):
    """Even layer adjacent endpoints. Single nonunit block uses extra lemma."""
    c=(x^y).bit_length()-1
    assert x^y==1<<c
    if not blocks:return cube_adjacent_path(list(range(n)),x,y)
    used=set().union(*blocks)
    rest=[j for j in range(n) if j not in used]
    assert rest
    masks=[sum(1<<j for j in s) for s in blocks]
    if not all((x&m).bit_count()==1 for m in masks) and all((y&m).bit_count()==1 and (x&m)!=0 for m in masks):
        return proper_edge_path(n,blocks,y,x)[::-1]
    if all((x&m).bit_count()==1 and (y&m)!=0 for m in masks):
        factors=[]
        for s,m in zip(blocks,masks):
            u=(x&m).bit_length()-1
            p=punctured_path(sorted(s),u,c if c in s else None)
            if c in s:factors.insert(0,p)
            else:factors.append(p)
        p=snake_paths(factors)
        q=cube_path(rest,x&~sum(masks),c if c in rest else None)
        if len(p)==1:return cube_adjacent_path(rest,x,y)
        C=[p[i]|q[j] for i,j in grid_cycle(len(p),len(q))]
        return cut_cycle(C,x,y)
    # The only nonunit case needed is a single punctured block.
    assert len(blocks)==1
    S=sorted(blocks[0]);m=masks[0]
    if c in S:
        p=punctured_with_edge(S,x&m,y&m)
        q=cube_path(rest,x&~m)
        C=[p[i]|q[j] for i,j in grid_cycle(len(p),len(q))]
        return cut_cycle(C,x,y)
    # Rung in an external coordinate. 2 or more external coordinates:
    # splice free-cube cycles along a spanning path in the punctured factor.
    if len(rest)>=2:
        p=punctured_path(S,S[0])
        q=cube_path(rest,x&~m,c)
        # q0-q1 is the protected edge, use two other alternating edges.
        C=[p[0]|z for z in q]
        for j in range(1,len(p)):
            k=1+(j%2)
            a,b=q[k],q[k+1]
            C=splice(C,[p[j]|z for z in q],p[j-1]|a,p[j-1]|b,p[j]|a,p[j]|b)
        return cut_cycle(C,x,y)
    # One free bit, at least three constrained bits. Split on a 1 bit of x.
    assert len(S)>=3 and len(rest)==1
    j=next(j for j in S if x>>j&1);bit=1<<j
    S2=[u for u in S if u!=j]
    cbit=1<<c
    full=[bit|z for z in cube_path([c]+S2)]
    p=punctured_path(S2,S2[0]);q=[0,cbit]
    punct=[p[i]|q[k] for i,k in grid_cycle(len(p),2)]
    z=next(z for z in (p[0],p[-1]) if z!=(x&m)^bit)
    C=splice(full,punct,bit|z,bit|z|cbit,z,z|cbit)
    return cut_cycle(C,x,y)


def odd_self_path(blocks,t):
    pp=[]
    for s in blocks:
        u=next(i for i in s if t>>i&1)
        pp.append(punctured_path(sorted(s),u))
    return snake_paths(pp)


def odd_cross_path(n,u,v=None):
    if v is None:return punctured_path(list(range(n)),u)
    assert u!=v
    p=cube_path([u]+[i for i in range(n) if i not in (u,v)]+[v])
    assert p[1]==1<<u and p[-1]==1<<v
    return p[1:]


def grid_order(aa,bb,cells,start=None):
    """Hamilton path in a rook graph with at most one absent cell.
    Return None exactly for requested start at middle of a 3-cell 2x2.
    """
    aa=list(aa);bb=list(bb);cells=set(cells)
    if not cells:return []
    if start is None:
        start=min(cells,key=lambda x:(sum(x!=y and (x[0]==y[0] or x[1]==y[1]) for y in cells),x))
    if len(aa)==1 or len(bb)==1:
        return [start]+sorted(cells-{start})
    if len(aa)==len(bb)==2:
        def go(p,unused):
            if not unused:return p
            for u in sorted(unused):
                if u[0]==p[-1][0] or u[1]==p[-1][1]:
                    q=go(p+[u],unused-{u})
                    if q is not None:return q
            return None
        return go([start],cells-{start})
    if len(bb)==2:
        q=grid_order(bb,aa,[(b,a) for a,b in cells],(start[1],start[0]))
        return [(b,a) for a,b in q]
    rows=[start[0]]+[a for a in aa if a!=start[0]]
    rows[1:]=sorted(rows[1:],key=lambda a:-sum((a,b) in cells for b in bb))
    col=start[1];p=[]
    for j,a in enumerate(rows):
        cs=[b for b in bb if (a,b) in cells]
        assert col in cs
        if j==len(rows)-1:
            p.extend((a,b) for b in [col]+[b for b in cs if b!=col]);break
        nxt=next(b for b in cs if b!=col and (rows[j+1],b) in cells)
        p.extend((a,b) for b in [col]+[b for b in cs if b not in (col,nxt)]+[nxt]);col=nxt
    assert set(p)==cells and len(p)==len(cells)
    return p


def both_odd_order(aa,bb,cells,ss,cc):
    """Start at ss, protect the three-layer cross block; preceding even count.
    The missing cell, if any, lies outside both special rows and columns.
    """
    r1,c1=ss;r2,c2=cc
    p1=(r1,c2);p2=(r2,c1)
    pre=[ss,p1,cc,p2];cells=set(cells)
    R=[a for a in aa if a not in (r1,r2)]
    C=[b for b in bb if b not in (c1,c2)]
    missing=set(product(aa,bb))-cells
    assert len(missing)<=1 and all(a in R and b in C for a,b in missing)
    if len(R)==len(C)==1 and missing:
        a,b=R[0],C[0]
        return [ss,(a,c1),(a,c2),p1,cc,p2,(r2,b),(r1,b)]
    if not R and not C:return pre
    if not R:
        return pre+grid_order([r1,r2],C,set(product([r1,r2],C)),(r2,C[0]))
    if not C:
        return pre+grid_order(R,[c1,c2],set(product(R,[c1,c2])),(R[0],c1))
    # Visit extra columns in r2, then r1, then all extra rows.
    badr,badc=next(iter(missing)) if missing else (None,None)
    exitcol=next(c for c in C if len(R)>1 or badr is None or c!=badc)
    entry=next((c for c in C if c!=exitcol),exitcol)
    row2=[c for c in C if c!=entry]+[entry]
    row1=[entry]+[c for c in C if c not in (entry,exitcol)]+([] if entry==exitcol else [exitcol])
    rr=next(a for a in R if a!=badr or exitcol!=badc)
    p=pre+[(r2,c) for c in row2]+[(r1,c) for c in row1]
    p+=grid_order(R,bb,{(a,b) for a,b in cells if a in R},(rr,exitcol))
    assert len(p)==len(cells) and set(p)==cells
    return p


def one_hub_anchor(parent,labels):
    """One-hub path with endpoint valid in every possible layer, except the
    D=2 star with exactly two facets and no full layer (endpoints both units).
    """
    n=len(parent);labels=list(labels)
    if n<=1 or any(p!=-1 for p in parent):return gray(parent,labels)
    t=(1<<n)-1
    if n==2 and set(labels)=={0,1}:return gray(parent,labels)
    if n==2 and len(labels)==3:labels=[0,-1,1]
    joins=[]
    for i,(a,b) in enumerate(zip(labels,labels[1:])):
        if i%2==1:joins.append(t)
        else:
            c=next(j for j in range(n) if j not in (a,b))
            joins.append(t^(1<<c))
    out=[]
    for i,w in enumerate(labels):
        free=[j for j in range(n) if j!=w]
        x=joins[i-1] if i else t
        y=joins[i] if i<len(joins) else (t if x!=t else t^(1<<free[0]))
        out.extend((w,z) for z in cube_adjacent_path(free,x,y))
    return out


def clique_product_start(p,labels,desired=None):
    """Product of a spanning path p and clique, arbitrary start if m>=2."""
    labels=list(labels);a=len(p);b=len(labels)
    if b==1:
        if desired is not None:
            if p[-1]==desired[0]:p=p[::-1]
            assert p[0]==desired[0]
        return [(x,labels[0]) for x in p]
    if a==1:
        q=[(p[0],l) for l in labels]
        if desired is not None:
            i=q.index(desired);q=q[i:]+q[:i]
        return q
    if b==2:
        C=[(p[i],labels[j]) for i,j in grid_cycle(a,2)]
    else:
        C=[(p[0],l) for l in labels]
        for i in range(1,a):
            j=(i-1)%2;l,k=labels[j],labels[j+1]
            C=splice(C,[(p[i],z) for z in labels],(p[i-1],l),(p[i-1],k),(p[i],l),(p[i],k))
    if desired is not None:
        j=C.index(desired);C=C[j:]+C[:j]
    return C


def expand_one_hub_path(p,groups):
    """Expand equivalent hub labels via clique columns, matching a run."""
    out=[];i=0
    while i<len(p):
        w=p[i][0];ls=groups[w];k=0
        while i<len(p) and p[i][0]==w:
            order=[ls[k]]+[l for l in ls if l!=ls[k]]
            out.extend((l,p[i][1]) for l in order)
            k=ls.index(order[-1]);i+=1
    return out


def one_side(parent,aa,bb):
    """All flexible vertices have ultimate hub A. B has no forest."""
    assert all(p!=B for p in parent)
    aa=list(aa);bb=list(bb);m=len(bb)
    reg=[a for a in aa if a!=B];special=B in aa
    to_key=lambda x: -1 if x==EXIT else x
    bkey={to_key(b):b for b in bb if b!=A}
    akey={to_key(a):a for a in reg}
    if not bkey:special=False
    if not reg:
        if not special:return []
        return [(B,bkey[w],x) for w,x in one_hub_anchor(parent,bkey)]
    if not special:
        p=[(akey[w],x) for w,x in gray(parent,akey)]
        return [(a,b,x) for (a,x),b in clique_product_start(p,bb)]
    if m==1:
        b=bb[0];groups={k:[a] for k,a in akey.items()}
        groups.setdefault(to_key(b),[]).append(B)
        p=expand_one_hub_path(gray(parent,groups),groups)
        return [(a,b,x) for a,x in p]
    p=[(akey[w],x) for w,x in gray(parent,akey)]
    q=[(B,bkey[w],x) for w,x in one_hub_anchor(parent,bkey)]
    # The special row has an endpoint valid in at least one regular layer.
    for qq in (q,q[::-1]):
        _,b,x=qq[-1]
        a=next((a for a,z in p if z==x),None)
        if a is not None:
            r=clique_product_start(p,bb,((a,x),b))
            return qq+[(a,b,x) for (a,x),b in r]
    raise AssertionError('no anchor')


def gray_two(parent,aa,bb):
    n=len(parent);aa=list(aa);bb=list(bb)
    info=forest_info(parent);dest,paths=info
    blocks={(a,b):s for a,b in product(aa,bb) if (s:=constraints(info,a,b)) is not None}
    if not blocks:return []
    if n==0:
        return [(a,b,0) for a,b in grid_order(aa,bb,blocks)]
    if B not in dest:return one_side(parent,aa,bb)
    if A not in dest:
        p=[B if v==A else A if v==B else v for v in parent]
        # Exchange hub names everywhere, preserving vertex labels.
        ex=lambda v: B if v==A else A if v==B else v
        q=one_side(p,[ex(b) for b in bb],[ex(a) for a in aa])
        return [(ex(b),ex(a),x) for a,b,x in q]
    if n<=3:
        # Canonicalize to the three finite representatives in the certificate.
        if dest.count(A)<dest.count(B):
            ex=lambda v: B if v==A else A if v==B else v
            q=gray_two([ex(v) for v in parent],[ex(v) for v in bb],[ex(v) for v in aa])
            return [(ex(b),ex(a),x) for a,b,x in q]
        old=sorted(range(n),key=lambda j:(dest[j]!=A,len(paths[j]),j))
        new={j:i for i,j in enumerate(old)}
        conv=lambda j:new[j] if j>=0 else j
        p=[conv(parent[j]) for j in old]
        ca=sorted(map(conv,aa));cb=sorted(map(conv,bb))
        q=layer_solver(p,ca,cb)
        assert q is not None
        inv=lambda j:old[j] if j>=0 else j
        return [(inv(a),inv(b),sum(1<<j for i,j in enumerate(old) if x>>i&1)) for a,b,x in q]
    top=[i for i in range(n) if parent[i]<0];t=sum(1<<i for i in top)
    non_top=[i for i in range(n) if parent[i]>=0]
    odd=[l for l,s in blocks.items() if sum(map(len,s))==n]
    out=[]
    def add(l,p):out.extend((*l,x) for x in p)
    def ep(l,x,y):return proper_edge_path(n,blocks[l],x,y)
    if not non_top:
        assert not odd
        order=grid_order(aa,bb,blocks)
        joins=[]
        for j,(l,k) in enumerate(zip(order,order[1:])):
            if j%2==0:joins.append(t)
            else:
                singleton={next(iter(s)) for z in (l,k) for s in blocks[z] if len(s)==1}
                c=next(i for i in range(n) if i not in singleton)
                joins.append(t^(1<<c))
        for j,l in enumerate(order):
            x=joins[j-1] if j else None;y=joins[j] if j+1<len(order) else None
            singleton={next(iter(s)) for s in blocks[l] if len(s)==1}
            c=next(i for i in range(n) if i not in singleton)
            if x is None:x=t if y!=t else t^(1<<c)
            if y is None:y=t if x!=t else t^(1<<c)
            add(l,ep(l,x,y))
        return out
    c=non_top[0];t1=t|(1<<c)
    ss=next((l for l in odd if len(blocks[l])==2),None)
    cc=next((l for l in odd if len(blocks[l])==1),None)
    assert len(odd)==(ss is not None)+(cc is not None)
    if cc is not None or ss is not None:
        u=next(i for i in top if dest[i]==A);v=next(i for i in top if dest[i]==B)
        # Both forests must be chains if either odd layer exists.
        assert t==(1<<u)|(1<<v)
    if ss is not None and cc is not None:
        order=both_odd_order(aa,bb,blocks,ss,cc)
        p1=(ss[0],cc[1]);p2=(cc[0],ss[1])
        add(ss,odd_self_path(blocks[ss],t)[::-1]);x=t
        for l in order[1:]:
            if l==p1:
                assert x==t;add(l,ep(l,t,1<<u));x=1<<u
            elif l==cc:
                assert x==1<<u;add(l,odd_cross_path(n,u,v));x=1<<v
            elif l==p2:
                assert x==1<<v;add(l,ep(l,1<<v,t));x=t
            else:
                y=t1 if x==t else t;add(l,ep(l,x,y));x=y
        return out
    start=ss if ss is not None else cc
    order=grid_order(aa,bb,blocks,start)
    if order is None:
        assert len(blocks)==3 and start is not None
        neigh=[l for l in blocks if l!=start]
        if ss is not None:
            p=odd_self_path(blocks[ss],t)
            for i,l in enumerate(neigh):
                x=p[0] if i==0 else p[-1]
                free=next(j for j in range(n) if j not in blocks[l][0])
                y=x^(1<<free)
                if i==0:add(l,ep(l,y,x));add(ss,p)
                else:add(l,ep(l,x,y))
        else:
            a,b=neigh
            i=next(j for j in top if j in blocks[a][0]);k=next(j for j in top if j in blocks[b][0])
            add(a,ep(a,t,1<<i));add(cc,odd_cross_path(n,i,k));add(b,ep(b,1<<k,t))
        return out
    x=t;idx=0
    if ss is not None:
        add(ss,odd_self_path(blocks[ss],t)[::-1]);idx=1
    elif cc is not None:
        if len(order)==1:
            add(cc,odd_cross_path(n,u));return out
        l=order[1]
        assert len(blocks[l])<=1
        i=next(j for j in top if not blocks[l] or j in blocks[l][0])
        add(cc,odd_cross_path(n,i)[::-1]);add(l,ep(l,1<<i,t));idx=2
    for l in order[idx:]:
        y=t1 if x==t else t;add(l,ep(l,x,y));x=y
    return out


def main():
    rng=Random(247593);count=states=0
    # All nonempty-forest representatives through D=3 with every label subset;
    # additional one-side cases and eight representative shapes at D=4.
    reps=[(),(A,),(A,A),(A,0),(A,B),(A,A,A),(A,0,1),(A,A,B),(A,0,B),
          (A,A,A,B),(A,0,1,B),(A,A,0,B),(A,A,B,B),(A,0,B,B),(A,0,B,2),
          (A,A,A,A),(A,0,1,2)]
    for p in reps:
        aopts=[EXIT,B,*range(len(p))];bopts=[EXIT,A,*range(len(p))]
        c=s=0
        for aa in subsets(aopts):
            for bb in subsets(bopts):
                q=gray_two(p,aa,bb);s+=check(p,aa,bb,q);c+=1
        count+=c;states+=s;print(p,c,s,flush=True)
    print('exhaustive',count,states,flush=True)
    rc=rs=0
    for _ in range(500):
        n=rng.randrange(4,9)
        parent=[rng.randrange(-2,i) for i in range(n)]
        perm=list(range(n));rng.shuffle(perm);p=[None]*n
        for i,v in enumerate(parent):p[perm[i]]=v if v<0 else perm[v]
        aa=[a for a in [EXIT,B,*range(n)] if rng.random()<0.45]
        bb=[b for b in [EXIT,A,*range(n)] if rng.random()<0.45]
        if not aa:aa=[EXIT]
        if not bb:bb=[EXIT]
        rng.shuffle(aa);rng.shuffle(bb)
        q=gray_two(p,aa,bb);rs+=check(p,aa,bb,q);rc+=1
    print('random',rc,rs,flush=True)


if __name__=='__main__':main()
