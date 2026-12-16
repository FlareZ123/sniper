#!/usr/bin/env python3
"""Constant-in-n nearest-mark parity repair with exact record-only inverse replay.
Uses state and switch primitives from marked-repair-agent49.py.
"""
from collections import Counter
from itertools import combinations
import argparse, importlib.util, pathlib, random
p=pathlib.Path(__file__).with_name('marked-repair-agent49.py')
if not p.exists():p=p.with_name('marked_repair_agent49.py')
spec=importlib.util.spec_from_file_location('primitives',p)
mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
for name in ('rev','trails','lookup','pred','at','vertices','countodd','check','reverse_trail','trans','pure','cross','mark','defects','defect_count','canonical_states','random_state'):
    globals()[name]=getattr(mod,name)


def scan(s,f,forward):
    g=f
    while True:
        yield g
        g=s[g] if forward else pred(s,g)
        if g==f:break


def first_gap(s,f,x,forward):
    if forward:return next(e for e in scan(s,f,True) if e[1]==x)
    return next(pred(s,e) for e in scan(s,f,False) if e[0]==x)


def nearest(s,e,x,f):
    trans(s,at(s,e,x),first_gap(s,f,x,e[1]==x))


def find_crossing(s,f,x,enters):
    # The surviving anchor's original trail avoided x. The inserted single
    # crossing is the first edge reaching x in the direction opposite its cut.
    if enters:return next(e for e in scan(s,f,False) if e[0]==x)
    return next(e for e in scan(s,f,True) if e[1]==x)


def boundaries(s,F,e):
    a,b=e
    g=next(f for f in scan(s,F,False) if f[0] in e)
    h=next(f for f in scan(s,F,True) if f[1] in e)
    assert g[0]==a and h[1]==b,(F,e,g,h)
    return g,h


def defect_vertices(A,side):return set().union(*(set(e) for e in defects(A,side)))


def restore_cross(A,s,g,h,bit,flip):
    e,f=cross(A,s,g,h,bit)
    if flip:reverse_trail(A,s,f)


def decode(A,s,side,record):
    kind,*r=record
    if kind=='contact':
        e,f,x=r;nearest(s,e,x,f);return
    if kind in ('own','third-even'):
        e,F,x,enters,*extra=r
        c=find_crossing(s,F,x,enters);y=c[1] if enters else c[0]
        nearest(s,c,y,F)
        if kind=='third-even':
            trans(s,at(s,e,x),at(s,c,x))
            if extra[0]:reverse_trail(A,s,c)
        return
    if kind=='same-marks':
        g,h,bit,flip=r
        assert mark(g,side) and mark(h,side)
    elif kind=='dirty-anchor':
        e,F,bit,flip=r
        assert set(e)<=defect_vertices(A,side) and mark(F,side)
        g,h=boundaries(s,F,e)
    elif kind=='mixed-lost-anchor':
        new,b,a,F,bit,flip=r
        assert mark(new,side) and mark(F,side) and side[a]==side[b] and a in defect_vertices(A,side)
        e=(a,b) if new[1]==b else (b,a)
        g,h=boundaries(s,F,e)
        assert new in (g,h)
    elif kind=='mixed-cross-anchor':
        new,b,x,F,bit,flip=r
        assert mark(new,side) and mark(F,side) and side[b]!=side[x] and x in defect_vertices(A,side)
        enters=new[1]==b
        def eligible(f):
            if mark(f,side):return False
            if (f[1] if enters else f[0])!=x:return False
            z=f[0] if enters else f[1]
            return pure(A,b,z)==bit or set((b,z))==set(new)
        other=next(f for f in scan(s,F,not enters) if eligible(f))
        g,h=(other,new) if enters else (new,other)
    elif kind=='mixed-double':
        double,l,rr,bit,flip=r;c,d=double
        assert tuple(sorted(double)) in defects(A,side)
        ds=defect_vertices(A,side)
        assert l[1]==c and rr[0]==d
        assert mark(l,side) or l[0] in ds
        assert mark(rr,side) or rr[1] in ds
        g,h=pred(s,rr),s[l]
    else:raise AssertionError(kind)
    restore_cross(A,s,g,h,bit,flip)


def candidates(A,s,side,P,Q):
    for e in P:
        if not mark(e,side):continue
        for f0 in Q:
            for flip in (False,True):
                f=rev(f0) if flip else f0
                a,b=e;c,d=f
                assert len({a,b,c,d})==4
                bit=pure(A,a,d);assert bit is not None and pure(A,c,b) is not None
                if bit==pure(A,c,b):yield e,f0,f,bit,flip


def repair(A0,s0,side):
    A=set(A0);s=dict(s0);ts=trails(s);odd=[t for t in ts if len(t)%2];before=len(odd)
    assert before>=2 and before%2==0
    def finish(record):
        assert check(A,s,len(side))==check(A0,s0,len(side))
        assert countodd(s)==before-2
        assert defect_count(A,side)==defect_count(A0,side)
        B=set(A);t=dict(s);decode(B,t,side,record)
        assert B==A0 and t==s0,(record,B,A0,t,s0)
        return record[0],A,s,record
    # Prefer same-side marked odd pairs so all costly repairs occur only at
    # the final mixed pair. Contact/single crossing are always cheap.
    pair=None
    for P,Q in combinations(odd,2):
        for e in P:
            if not mark(e,side):continue
            f=next((x for x in Q if mark(x,side) and side[x[0]]==side[e[0]]),None)
            if f is not None:pair=P,Q,e,f;break
        if pair:break
    if pair:T,U,e0,f0=pair
    else:T,U=odd;assert len(odd)==2
    for P,Q in ((T,U),(U,T)):
        F=next(f for f in Q if mark(f,side))
        for e in P:
            if not mark(e,side):continue
            for x in e:
                if x in vertices(Q):
                    nearest(s,e,x,F);return finish(('contact',e,F,x))
    li=lookup(s)
    for P,Q in ((T,U),(U,T)):
        F=next(f for f in Q if mark(f,side))
        for e in P:
            if not mark(e,side):continue
            for x in e:
                for y in sorted(vertices(Q)):
                    c=(x,y) if (x,y) in s else ((y,x) if (y,x) in s else None)
                    if c is None:continue
                    W=ts[li[c]];assert W!=Q
                    if W==P:
                        nearest(s,c,y,F);return finish(('own',e,F,x,c[1]==y))
                    if len(W)%2:
                        H=next(h for h in W if mark(h,side));nearest(s,e,x,H)
                        return finish(('contact',e,H,x))
                    flip=(e[1]==x)!=(c[1]==x)
                    if flip:c=reverse_trail(A,s,c)
                    trans(s,at(s,e,x),at(s,c,x));nearest(s,c,y,F)
                    return finish(('third-even',e,F,x,c[1]==y,flip))
    # All selected marked endpoints avoid opposite vertices and single pairs.
    if pair:
        # Try the two selected same-side marks first.
        opts=[c for c in candidates(A,s,side,T,U) if c[0]==e0 and c[1]==f0]
        if opts:
            e,f0,f,bit,flip=opts[0]
            if flip:reverse_trail(A,s,f0)
            g,h=cross(A,s,e,f,bit);return finish(('same-marks',g,h,bit,flip))
        # Blocked 2x2 pure matrix has exactly two double defects sharing one
        # endpoint of one mark, covering both endpoints of the other mark.
        if all(any(pure(A,a,b)!=side[a] for b in f0) for a in e0):P,Q,E,F=T,U,e0,f0
        else:P,Q,E,F=U,T,f0,e0
        assert all(any(pure(A,a,b)!=side[a] for b in F) for a in E)
        e,f0,f,bit,flip=next(c for c in candidates(A,s,side,P,Q) if c[0]==E)
        if flip:reverse_trail(A,s,f0);F=rev(F)
        g,h=cross(A,s,e,f,bit)
        if mark(g,side) and mark(h,side):return finish(('same-marks',g,h,bit,flip))
        assert F in s and set(e)<=defect_vertices(A,side)
        return finish(('dirty-anchor',e,F,bit,flip))
    # Final mixed pair. Prefer a cross splice with one of two bounded anchors:
    # either its lost same-side endpoint remains defective, or its opposite
    # endpoint is defective and can anchor the nearest-eligible scan.
    D=defects(A,side);ds=defect_vertices(A,side)
    for P,Q in ((T,U),(U,T)):
        opts=[]
        for opt in candidates(A,s,side,P,Q):
            e,f0,f,bit,flip=opt
            if mark(f0,side):continue
            a,b=e;c,d=f
            lost,x=(a,d) if side[a]==side[c] else (b,c)
            keep=bit!=side[lost] or any(lost in p and set(p)!=set(e) for p in D)
            if keep or x in ds:opts.append((opt,keep))
        if not opts:continue
        (e,f0,f,bit,flip),keep=opts[0];F=next(g for g in Q if mark(g,side))
        if flip:reverse_trail(A,s,f0);F=rev(F)
        a,b=e;c,d=f
        if side[a]==side[c]:new=(c,b);ret=b;lost=a;x=d;enters=True
        else:new=(a,d);ret=a;lost=b;x=c;enters=False
        if not keep:
            def eligible(q):
                if mark(q,side) or (q[1] if enters else q[0])!=x:return False
                z=q[0] if enters else q[1]
                return pure(A,ret,z)==bit
            f=next(q for q in scan(s,F,not enters) if eligible(q))
            new=(f[0],ret) if enters else (ret,f[1])
        g,h=cross(A,s,e,f,bit);assert new in (g,h)
        if keep:return finish(('mixed-lost-anchor',new,ret,lost,F,bit,flip))
        return finish(('mixed-cross-anchor',new,ret,x,F,bit,flip))
    # No anchored mark/cross splice is compatible. The odd-run grid lemma
    # supplies an opposite-mark splice. Choose the disappearing mark first.
    for P,Q in ((T,U),(U,T)):
        opt=next((c for c in candidates(A,s,side,P,Q) if mark(c[1],side) and side[c[0][0]]==c[3]),None)
        if opt is None:continue
        e,f0,f,bit,flip=opt
        if flip:reverse_trail(A,s,f0)
        l,rr=pred(s,f),s[f]
        g,h=cross(A,s,e,f,bit)
        return finish(('mixed-double',f,l,rr,bit,flip))
    raise AssertionError(('no repair',A,s,side,T,U))


def check_state(A,s,side,stats):
    while countodd(s):
        kind,A,s,record=repair(A,s,side);stats[kind]+=1
        if kind.startswith('mixed-'):assert countodd(s)==0


def disjoint(rng,n,lengths):
    vs=list(range(n));rng.shuffle(vs);S={};j=0;single=set()
    for k in lengths:
        v=vs[j:j+k];j+=k;arcs=list(zip(v,v[1:]+v[:1]));single|={tuple(sorted(e)) for e in arcs}
        S.update(zip(arcs,arcs[1:]+arcs[:1]))
    A=set(S)
    for i,j in combinations(range(n),2):
        if (i,j) not in single and rng.randrange(2):A.update([(i,j),(j,i)])
    return A,S


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--random',type=int,default=20000);args=ap.parse_args()
    rng=random.Random(4911602);stats=Counter();cases=0
    for n in range(3,6):
        for A,s in canonical_states(n):
            for mask in range(1<<n):
                check_state(A,s,[(mask>>i)&1 for i in range(n)],stats);cases+=1
    # All reciprocal completions of two disjoint directed triangles, all splits.
    s={(0,1):(1,2),(1,2):(2,0),(2,0):(0,1),(3,4):(4,5),(4,5):(5,3),(5,3):(3,4)}
    extra=[e for e in combinations(range(6),2) if e not in s and rev(e) not in s]
    for mask in range(1<<len(extra)):
        A=set(s)
        for j,e in enumerate(extra):
            if mask>>j&1:A.update((e,rev(e)))
        for z in range(64):check_state(A,s,[(z>>i)&1 for i in range(6)],stats);cases+=1
    print('exhaustive cases',cases,flush=True)
    print(dict(stats),flush=True)
    count=attempt=0
    while count<args.random:
        n=rng.randrange(6,23);attempt+=1
        item=random_state(rng,n)
        if item is None:continue
        A,s=item;side=[rng.randrange(2) for _ in range(n)]
        check_state(A,s,side,stats);count+=1
    for _ in range(args.random):
        lengths=rng.choice([(3,3),(3,5),(5,5),(3,3,3,3),(3,5,4),(5,7,4)])
        n=sum(lengths);A,s=disjoint(rng,n,lengths);side=[rng.randrange(2) for _ in range(n)]
        check_state(A,s,side,stats)
    # More difficult: near-split states with only sparse double defects and
    # opposite mark sides, with the number of unmarked cross positions varied.
    for _ in range(args.random):
        lengths=rng.choice([(3,3),(3,5),(5,5),(5,7),(7,7),(9,9),(3,9),(5,11)])
        n=sum(lengths);_,s=disjoint(rng,n,lengths);ts=trails(s);side=[None]*n
        for P,t in enumerate(ts):
            for v in vertices(t):side[v]=P
            for e in t:
                v=e[0];p=pred(s,e)[0];w=e[1]
                if side[p]==side[w]==P and rng.random()<.45:side[v]=1-P
        A=set(s);q=rng.choice([.0,.03,.08,.2,.4])
        for i,j in combinations(range(n),2):
            if (i,j) in s or (j,i) in s:continue
            val=(rng.random()<.5) if side[i]!=side[j] else (rng.random()<q)^bool(side[i])
            if val:A.update([(i,j),(j,i)])
        check_state(A,s,side,stats)
    print('random accepted',count,'attempts',attempt,'disjoint',args.random,'sparse-split',args.random)
    print('rounds',sum(stats.values()),dict(stats))
