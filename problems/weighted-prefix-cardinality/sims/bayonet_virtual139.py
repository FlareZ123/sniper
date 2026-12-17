#!/usr/bin/env python3
"""Exact local diagnostic of the virtual-digit charge injection (Agent 139).

The theorem is analytic; the finite test samples literal UD dictionaries and
checks the *actual* injection (not just the resulting count). No numerical
arithmetic or external solver. Imported tilings/cut graph are the published
A125 routines; the charge construction and targeted extension are new.
"""
from collections import Counter, defaultdict
from itertools import combinations
import argparse, random
from bayonet_window125 import tilings, Graph, edge, cut_ok

def charges(P,A,B,m,L):
    T={a+b:(a,b) for a in A for b in B}
    assert len(T)==len(A)*len(B)
    V=m+L
    out=[]
    for i,j in P:
        if i in T and j in T:
            a,u=T[i]; v,b=T[j]
            c=a+b; typ='R'
        else:
            assert (i in T) != (j in T)
            a,b=T[V-i-j]
            if i not in T: c=i+b;typ='X'
            else: c=j+a;typ='Y'
        assert m<=c<=V
        out.append((c,typ))
    return out,T

def first_radix(A,B,m,L):
    # Extract the first alternating product exceeding L from actual axes.
    axes=(A,B);side=0 if 1 in A else 1;W=1
    digits=((0,),(0,))
    while True:
        other=[x//W for x in axes[1-side] if x>0 and x%W==0]
        p=min(other,default=(m+W-1)//W)
        assert p>=2
        D=list(digits)
        D[side]=tuple(x+j*W for j in range(p) for x in digits[side])
        w=p*W
        if w>L:return W,w,side,digits,tuple(D)
        W=w;side=1-side;digits=tuple(D)

def inject_terminal(P,A,B,m,L,stats):
    """Inject everything except the explicitly bounded bad-right set."""
    old,T=charges(P,A,B,m,L)
    W,w,last,prior,full=first_radix(A,B,m,L)
    assert w>m
    if last:return inject_terminal([(j,i) for i,j in P],B,A,m,L,stats)
    U,Z=prior;Q=m//W*W;r=m-Q;V=m+L;upper=min(V,Q+W-1)
    assert 0<r and Q<=L and Q>=W
    guard={a+b:(a,b) for a in U for b in Z}
    assert set(guard)==set(range(W))
    assert {c:T[c] for c in range(m,upper+1) if c in T}=={
        Q+a+b:(Q+a,b) for a in U if a<r for b in Z
        if m<=Q+a+b<=upper}
    X=[];Y=[];bad=[];new=[c for c,t in old]
    for v,((i,j),(c,t)) in enumerate(zip(P,old)):
        if not m<=c<=upper:
            assert t!='R'
            continue
        if t=='Y':
            assert r<=j-Q<W
            if i>=Q:
                bad.append(v);new[v]=None
                assert i-Q+j-m<=L-Q
            else:Y.append((v,j-Q))
        else:
            assert 0<=i-Q<W
            a,b=guard[i-Q];u,z=T[j]
            assert z in Z
            cv=Q+a+z
            assert m<=cv<=upper
            X.append((v,i-Q,cv))
    dirs=set()
    for _,i,_ in X:
        for _,l in Y:
            if i>=l+max(U)+1:dirs.add('F')
            elif l>=i+max(Z)+1:dirs.add('B')
            else:raise AssertionError(('conflicting terminal guard labels',P,A,B,m,L,i,l))
    assert len(dirs)<=1
    if dirs=={'F'}:
        for v,_,_ in X:
            i,j=P[v];assert i>=m
            a,b=T[V-i-j];new[v]=i+b
        stats['terminal_forward']+=1
    else:
        for v,_,cv in X:new[v]=cv
        stats['terminal_backward' if dirs else 'terminal_one_orientation']+=1
    Bbad=[(i,j) for i,j in P if i>=Q and m<=j<Q+W and j not in T]
    assert len(bad)<=len(Bbad)
    if Bbad:
        assert r<=max(U)
        # Terminal width W has at least two blocks on B. U's max is less
        # than the preceding block width; obtain that width exactly.
        zother=min(z for z in Z if z>max(U))
        for i,j in Bbad:
            assert j-Q<zother
            assert guard[j-Q][0]>=r
    if L-Q<=1:assert len(Bbad)<=L-Q+1
    used=[c for c in new if c is not None]
    assert all(m<=c<=V for c in used) and len(used)==len(set(used))
    stats['terminal_bad_points']+=len(bad)
    stats['terminal_injections']+=1
    return new

def inject(P,A,B,m,L,stats):
    old,T=charges(P,A,B,m,L)
    cnt=Counter(c for c,t in old)
    assert max(cnt.values(),default=0)<=2
    if all(n==1 for n in cnt.values()):
        stats['original_injection']+=1
        return [c for c,t in old]
    W,w,last,prior,full=first_radix(A,B,m,L)
    if w>m and (m//W)*W<=L:return inject_terminal(P,A,B,m,L,stats)
    collision=next(c for c,n in cnt.items() if n==2)
    kinds={t for c,t in old if c==collision}
    assert 'R' in kinds and len(kinds)==2
    if 'Y' in kinds:
        return inject([(j,i) for i,j in P],B,A,m,L,stats)
    W,w,last,prior,full=first_radix(A,B,m,L)
    if w>m and (m//W)*W<=L:
        stats['outside_theorem_short_terminal']+=1
        return None
    d=W if last==0 else w
    U,Z=prior if last==0 else full
    Q=m//d*d;r=m-Q;V=m+L;upper=min(V,Q+d-1)
    if last==0 and Q<=L:
        stats['outside_theorem_short_partial']+=1
        return None
    assert 0<r<=max(U) and Q>=d,(P,A,B,m,L,W,w,last,prior,full,Q,r,d,collision,old)
    guard={a+b:(a,b) for a in U for b in Z}
    assert set(guard)==set(range(d))
    assert {a-b for a in U for b in Z}==set(range(-max(Z),max(U)+1))
    # Confirm the relevant actual partial-block and no other overlapping slot.
    assert {c:T[c] for c in range(m,upper+1) if c in T}=={
        Q+a+b:(Q+a,b) for a in U if a<r for b in Z
        if m<=Q+a+b<=upper}
    for c,n in cnt.items():
        if n==2:
            assert m<=c<=upper
            assert {t for c0,t in old if c0==c}=={'R','X'}
    X=[];Y=[]
    new=[c for c,t in old]
    for v,((i,j),(c,t)) in enumerate(zip(P,old)):
        if not m<=c<=upper:continue
        if t=='Y':
            assert r<=j-Q<d
            Y.append((v,j-Q))
        else:
            assert 0<=i-Q<d
            a,b=guard[i-Q];u,z=T[j]
            assert z in Z
            cv=Q+a+z
            assert m<=cv<=upper
            X.append((v,i-Q,cv))
    dirs=set()
    for _,i,_ in X:
        for _,l in Y:
            if i>=l+max(U)+1:dirs.add('F')
            elif l>=i+max(Z)+1:dirs.add('B')
            else:raise AssertionError(('conflicting guard labels',P,A,B,m,L,i,l))
    assert len(dirs)<=1
    if dirs=={'F'}:
        for v,_,_ in X:
            i,j=P[v]
            assert i>=m
            a,b=T[V-i-j]
            new[v]=i+b
        stats['forward']+=1
    else:
        for v,_,cv in X:new[v]=cv
        stats['backward' if dirs else 'one_orientation']+=1
    stats['case_I' if last==0 else 'case_II']+=1
    stats['wide' if upper==V else 'narrow']+=1
    assert min(new)>=m and max(new)<=V and len(new)==len(set(new)),(P,A,B,m,L,old,new)
    return new

def fixture(A,B,m,L,P,stats):
    base=[(a,b) for a in A for b in B if a+b<m]
    assert len(base)==m
    assert cut_ok({edge(a,b) for a,b in combinations(base+P,2)})
    result=inject(P,A,B,m,L,stats)
    if result is not None:assert sum(c is not None for c in result)<=L+1
    return result

def sample(m,L,A,B,rng,stats,limit=4):
    V=m+L
    base=[(a,b) for a in A for b in B if a+b<m]
    assert len(base)==m
    candidates=[(i,n-i) for n in range(m+1,V+1) for i in range(n+1)]
    graph=Graph(candidates,base)
    good=[i for i,f in enumerate(graph.forced) if cut_ok(graph.base_edges|f)]
    stats['tilings']+=1
    # Target actual doubled-slot candidates (not a random guess of a collision).
    slots=defaultdict(list)
    for i in good:
        (c,t),=charges([candidates[i]],A,B,m,L)[0]
        slots[c].append((i,t))
    overlaps=[]
    for c,o in slots.items():
        for (i,s),(j,t) in combinations(o,2):
            if (s=='R')==(t=='R'):continue
            F=graph.add(graph.base_edges,i,())
            if F is None:continue
            F=graph.add(F,j,(i,))
            if F is not None:overlaps.append((i,j,F))
    rng.shuffle(overlaps)
    seeds=overlaps[:limit]
    # Try an opposite exterior orientation as an explicit third seed. This
    # exercises the separation branch even when greedy extension would pick
    # other points first.
    triples=[]
    kindmap={i:t for o in slots.values() for i,t in o}
    for i,j,F in seeds:
        kind=kindmap[i] if kindmap[i]!='R' else kindmap[j]
        target='Y' if kind=='X' else 'X'
        others=[k for k in good if kindmap[k]==target]
        rng.shuffle(others)
        for k in others:
            G=graph.add(F,k,(i,j))
            if G is not None:
                triples.append((i,j,k,G));break
    for i,j,k,E in triples:
        P=[candidates[z] for z in (i,j,k)]
        new=inject(P,A,B,m,L,stats)
        if new is not None:assert sum(c is not None for c in new)<=L+1
        stats['mixed_triples']+=1
    if good:
        i=rng.choice(good);seeds.append((i,None,graph.base_edges|graph.forced[i]))
    for i,j,E in seeds:
        chosen=[i] if j is None else [i,j]
        g=good.copy();rng.shuffle(g)
        # Multiple different genuine tails, including every selected overlap.
        for k in g:
            if k in chosen:continue
            F=graph.add(E,k,chosen)
            if F is not None:
                chosen.append(k);E=F
        P=[candidates[k] for k in chosen]
        assert cut_ok(E)
        new=inject(P,A,B,m,L,stats)
        if new is not None:assert sum(c is not None for c in new)<=L+1
        stats['literal_tails']+=1
        stats['tail_points']+=len(P)
        stats['targeted_overlaps']+=j is not None

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--trials',type=int,default=800)
    parser.add_argument('--seed',type=int,default=1395929)
    parser.add_argument('--max-m',type=int,default=65)
    a=parser.parse_args();rng=random.Random(a.seed);stats=Counter()
    # A5's published genuine example of a collision of the old charges.
    fixture((0,1,4,5),(0,2,8),9,4,[(1,11),(4,8)],stats)
    for n in range(a.trials):
        m=rng.randint(4,a.max_m)
        # Both analytic regimes and the unclaimed small residual.
        L=rng.randint(2,m-1)
        A,B=rng.choice(tilings(m))
        sample(m,L,A,B,rng,stats)
    print(dict(stats))
    assert stats['targeted_overlaps'] and stats['case_II']
    print('PASS: every literal tail had distinct charges except explicitly bounded terminal bad points')
if __name__=='__main__':main()
