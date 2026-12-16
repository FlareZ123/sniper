#!/usr/bin/env python3
"""Exact anchored parity repair, plus replayable finite corroboration.

Each state is a loopless balanced directed simple graph A and a successor map
on its single arcs. Test all reduced n<=5 supports (canonical orientation,
all reciprocal completions and all splits), and seeded random larger states.
No random search result is used in the analytic proof.
"""
from collections import Counter
from itertools import combinations, product
import argparse
import random


def arcs_of(s):
    return set(s)


def rev(e):
    return e[1], e[0]


def trails(s):
    unseen = set(s)
    out = []
    while unseen:
        start = min(unseen)
        t = [start]
        unseen.remove(start)
        e = s[start]
        while e != start:
            assert e in unseen
            unseen.remove(e)
            t.append(e)
            e = s[e]
        out.append(t)
    return out


def lookup(s):
    return {e: i for i,t in enumerate(trails(s)) for e in t}


def pred(s, e):
    return next(f for f,g in s.items() if g == e)


def at(s, e, x):
    assert x in e
    return e if e[1] == x else pred(s,e)


def vertices(t):
    return {e[0] for e in t}


def countodd(s):
    return sum(len(t) % 2 for t in trails(s))


def check(A,s,n):
    assert all(0<=a<n and 0<=b<n and a!=b for a,b in A)
    assert set(s)=={e for e in A if rev(e) not in A}
    assert set(s.values())==set(s)
    assert all(e[1]==f[0] for e,f in s.items())
    d=tuple(sum(a==i for a,b in A) for i in range(n))
    assert d==tuple(sum(b==i for a,b in A) for i in range(n))
    k=tuple(sum(a==i for a,b in s) for i in range(n))
    assert k==tuple(sum(b==i for a,b in s) for i in range(n))
    assert sum(d)%2==0
    return d,k


def reverse_trail(A,s,e):
    t=next(t for t in trails(s) if e in t)
    for f in t:
        A.remove(f);del s[f]
    rt=[rev(f) for f in reversed(t)]
    A.update(rt)
    s.update(zip(rt,rt[1:]+rt[:1]))
    return rev(e)


def trans(s,p,q):
    assert p!=q and p[1]==q[1]
    s[p],s[q]=s[q],s[p]


def anchored(s,e,x,q):
    """Splice using mark/cross-arc e and a cut on a different trail.
    Return other output cut, the only free inverse cut choice."""
    p=at(s,e,x)
    assert lookup(s)[p]!=lookup(s)[q]
    trans(s,p,q)
    anchor=at(s,e,x)
    assert anchor in (p,q)
    return q if anchor==p else p


def undo_anchored(s,e,x,other):
    trans(s,at(s,e,x),other)


def pure(A,a,b):
    x=(a,b) in A;y=(b,a) in A
    return int(x) if x==y else None


def cross(A,s,e,f,bit):
    """Transport the pairing through the two-arc cross switch.
    This same routine inverts the switch (merging or splitting trails)."""
    a,b=e;c,d=f
    assert len({a,b,c,d})==4
    assert pure(A,a,d)==pure(A,c,b)==bit
    g=(a,d);h=(c,b)
    if bit==0:
        A.remove(e);A.remove(f);A.add(g);A.add(h)
    else:
        A.remove(rev(g));A.remove(rev(h));A.add(rev(e));A.add(rev(f))
    pe=pred(s,e);pf=pred(s,f);se=s[e];sf=s[f]
    assert pe not in (e,f) and pf not in (e,f)
    assert se not in (e,f) and sf not in (e,f)
    del s[e];del s[f]
    s[pe]=g;s[pf]=h;s[g]=sf;s[h]=se
    return g,h


def mark(e,side):return side[e[0]]==side[e[1]]


def defects(A,side):
    n=len(side)
    # side 1 = clique, 0 = independent
    return {(a,b) for a,b in combinations(range(n),2)
            if side[a]==side[b] and ((a,b) in A)!=bool(side[a])
            or side[a]==side[b] and ((b,a) in A)!=bool(side[a])}


def defect_count(A,side):
    n=len(side)
    return sum(side[a]==side[b] and (((a,b) in A)!=bool(side[a]))
               for a in range(n) for b in range(n) if a!=b)


def dirty(A,side,e):
    pair=tuple(sorted(e))
    return any(x!=pair and set(x)&set(e) for x in defects(A,side))


def incoming(t,x):return next(e for e in t if e[1]==x)


def replay_repair(A0,s0,side):
    A=set(A0);s=dict(s0);ts=trails(s);T,U=[t for t in ts if len(t)%2][:2]
    before=countodd(s);vT=vertices(T);vU=vertices(U)
    assert before>=2 and before%2==0
    def finish(kind,undo):
        assert check(A,s,len(side))==check(A0,s0,len(side))
        assert countodd(s)==before-2
        assert defect_count(A,side)==defect_count(A0,side)
        B=set(A);t=dict(s)
        undo(B,t)
        assert B==A0 and t==s0,(kind,B,A0,t,s0)
        return kind,A,s
    # A: contact at any marked endpoint.
    for P,Q in ((T,U),(U,T)):
        for e in P:
            if not mark(e,side):continue
            for x in e:
                if x in vertices(Q):
                    cut=anchored(s,e,x,incoming(Q,x))
                    return finish('contact',lambda B,t: undo_anchored(t,e,x,cut))
    # B: a single arc between any marked endpoint of one trail and the other trail.
    li=lookup(s)
    for P,Q in ((T,U),(U,T)):
        for e in P:
            if not mark(e,side):continue
            for x in e:
                for y in sorted(vertices(Q)):
                    c=(x,y) if (x,y) in s else ((y,x) if (y,x) in s else None)
                    if c is None:continue
                    W=ts[li[c]]
                    assert W!=Q
                    if W==P:
                        cut=anchored(s,c,y,incoming(Q,y))
                        return finish('single-own',lambda B,t: undo_anchored(t,c,y,cut))
                    if len(W)%2:
                        cut=anchored(s,e,x,incoming(W,x))
                        return finish('single-third-odd',lambda B,t: undo_anchored(t,e,x,cut))
                    flip=(e[1]==x)!=(c[1]==x)
                    if flip:c=reverse_trail(A,s,c)
                    p=at(s,e,x);q=at(s,c,x)
                    assert p!=q
                    trans(s,p,q)
                    assert {at(s,e,x),at(s,c,x)}=={p,q}
                    cut=anchored(s,c,y,incoming(Q,y))
                    def undo(B,t):
                        undo_anchored(t,c,y,cut)
                        trans(t,at(t,e,x),at(t,c,x))
                        if flip:reverse_trail(B,t,c)
                    return finish('single-third-even',undo)
    # C: enumerate only pairs with a marked first arc. Reject unencodable
    # opposite-side double switches. The binary-run lemma proves another
    # encodable choice exists whenever this rejection occurs.
    saw_compat=False;saw_reject=False
    for P,Q in ((T,U),(U,T)):
        for e in P:
            if not mark(e,side):continue
            for f0 in Q:
                for flip in (False,True):
                    f=rev(f0) if flip else f0
                    a,b=e;c,d=f
                    assert len({a,b,c,d})==4 or not mark(e,side)
                    bit=pure(A,a,d)
                    assert bit is not None and pure(A,c,b) is not None
                    if bit!=pure(A,c,b):continue
                    saw_compat=True
                    g=(a,d);h=(c,b)
                    if mark(g,side) or mark(h,side):kind='new-mark'
                    else:
                        assert mark(e,side) and mark(f,side) and side[a]!=side[c]
                        gone,remain=(e,f) if side[a]==bit else (f,e)
                        remain_trail=P if remain==e else Q
                        if dirty(A,side,gone):kind='double-dirty'
                        elif all(mark(x,side) for x in remain_trail):kind='double-pure'
                        else:
                            saw_reject=True
                            continue
                    if flip:assert reverse_trail(A,s,f0)==f
                    assert cross(A,s,e,f,bit)==(g,h)
                    if kind=='new-mark':assert mark(g,side) or mark(h,side)
                    elif kind=='double-dirty':
                        assert tuple(sorted(remain)) in defects(A,side)
                        assert any(set(z)&set(gone) for z in defects(A,side))
                    else:
                        # Recover joining arcs from an unchanged mark on the
                        # all-same-side original trail. Boundaries are cross.
                        anchor=next(x for x in remain_trail if x!=remain and x!=rev(remain))
                        if flip and remain==f:anchor=rev(anchor)
                        assert mark(anchor,side) and anchor in s
                        p=anchor
                        while mark(pred(s,p),side):p=pred(s,p)
                        left=pred(s,p)
                        p=anchor
                        while mark(s[p],side):p=s[p]
                        right=s[p]
                        assert {left,right}=={g,h}
                    def undo(B,t):
                        assert cross(B,t,g,h,bit)==(e,f)
                        if flip:reverse_trail(B,t,f)
                    return finish(kind+(' after-reject' if saw_reject else ''),undo)
    raise AssertionError(('no encodable switch',saw_compat,saw_reject,A,s,side,T,U))


def pairings(xs):
    if not xs:yield [];return
    x=xs[0]
    for y in xs[1:]:
        for p in pairings([z for z in xs[1:] if z!=y]):yield [(x,y)]+p


def canonical_states(n):
    """All even undirected supports, all local pairings; one orientation per
    trail, and all absent/reciprocal completions. Odd-free states skipped."""
    pairs=list(combinations(range(n),2))
    for mask in range(1<<len(pairs)):
        S=[e for j,e in enumerate(pairs) if mask>>j&1]
        if len(S)<6 or len(S)%2:continue
        inc=[[e for e in S if i in e] for i in range(n)]
        if any(len(x)%2 for x in inc):continue
        for pp in product(*(list(pairings(x)) for x in inc)):
            links={}
            for i,local in enumerate(pp):
                for e,f in local:links[i,e]=f;links[i,f]=e
            unseen=set(S);cycles=[]
            while unseen:
                e=min(unseen);a,b=e;cycle=[(a,b)];unseen.remove(e)
                while True:
                    f=links[b,e]
                    if f not in unseen:break
                    c=f[0] if f[1]==b else f[1]
                    cycle.append((b,c));unseen.remove(f);e=f;b=c
                assert cycle[-1][1]==cycle[0][0]
                cycles.append(cycle)
            if sum(len(t)%2 for t in cycles)<2:continue
            s={e:f for t in cycles for e,f in zip(t,t[1:]+t[:1])}
            extra=[e for e in pairs if e not in S]
            for bits in range(1<<len(extra)):
                A=set(s)
                for j,e in enumerate(extra):
                    if bits>>j&1:A.update((e,rev(e)))
                yield A,s


def random_state(rng,n):
    """Generate oriented edge-disjoint cycles; random splice transitions,
    then independently fill unused unordered pairs with reciprocal arcs."""
    s={};used=set()
    for _ in range(rng.randrange(2,4*n+1)):
        l=rng.randrange(3,min(n,8)+1)
        t=rng.sample(range(n),l)
        es=list(zip(t,t[1:]+t[:1]));pairs={tuple(sorted(e)) for e in es}
        if pairs&used:continue
        used|=pairs;s.update(zip(es,es[1:]+es[:1]))
    if len(s)%2 or countodd(s)<2:return None
    # preserve even total but generate nontrivial repeated-vertex trails.
    for _ in range(rng.randrange(n+1)):
        x=rng.randrange(n);inc=[e for e in s if e[1]==x]
        if len(inc)<2:continue
        p,q=rng.sample(inc,2);trans(s,p,q)
        if countodd(s)<2:trans(s,p,q)
    A=set(s)
    p=rng.choice((0.,.15,.5,.85,1.))
    for e in combinations(range(n),2):
        if e not in used and rng.random()<p:A.update((e,rev(e)))
    return A,s


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--exhaustive-n',type=int,default=5)
    ap.add_argument('--random',type=int,default=30000);ap.add_argument('--seed',type=int,default=490116)
    args=ap.parse_args();rng=random.Random(args.seed);stats=Counter();tot=0;states=0
    for n in range(3,args.exhaustive_n+1):
        nc=0
        for A,s in canonical_states(n):
            states+=1
            for mask in range(1<<n):
                side=[(mask>>i)&1 for i in range(n)]
                curA,curs=A,s
                while countodd(curs):
                    kind,curA,curs=replay_repair(curA,curs,side);stats[kind]+=1;tot+=1
                nc+=1
        print('exhaustive',n,'split-state cases',nc,flush=True)
    tries=0;accepted=0
    while accepted<args.random:
        tries+=1;n=rng.randrange(6,23);state=random_state(rng,n)
        if state is None:continue
        A,s=state;side=[rng.randrange(2) for _ in range(n)]
        while countodd(s):
            kind,A,s=replay_repair(A,s,side);stats[kind]+=1;tot+=1
        accepted+=1
    print('canonical states',states,'random accepted/tries',accepted,tries,'rounds',tot)
    print(dict(sorted(stats.items())))
    assert tot==sum(stats.values())

if __name__=='__main__':main()
