#!/usr/bin/env python3
"""Actual residual orders 20,21, budget 9: complete d=6 branch.
Integer-only finite reductions for the accompanying graph proof.
"""
from functools import lru_cache as cache
from itertools import permutations, combinations, combinations_with_replacement
from collections import Counter
from order24_degree5_agent130 import cap, maximal, minimal, permute, constraints, feasible, verify_anchors
from residual_witness_agent23 import cost

def minimal_vectors(F,ds,e):
    # All componentwise-minimal feasible profiles of size at most e.
    ds=tuple(tuple((tuple(s),t) for s,t in cs if s) for cs in ds)
    if any(not cs for cs in ds):return []
    out=[];seen=set()
    def rec(v,total):
        if v in seen:return
        seen.add(v)
        if any(all(a<=b for a,b in zip(w,v)) for w in out):return
        best=None
        for cs in ds:
            alt=[]
            for s,t in cs:
                diff=t-sum(v[i] for i in s)
                if diff<=0:break
                if diff<=e-total:alt.append((s,diff))
            else:
                if not alt:return
                support={i for s,t in alt for i in s}
                score=(len(support),-min(t for s,t in alt))
                if best is None or score<best[0]:best=(score,support)
        if best is None:
            out[:]=[w for w in out if not all(a<=b for a,b in zip(v,w))]
            out.append(v);return
        if total==e:return
        for i in sorted(best[1]):
            w=list(v);w[i]+=1;rec(tuple(w),total+1)
    rec((0,)*len(F),0)
    return out

@cache(None)
def pack(ts,A):
    if not ts:return 0
    n=len(ts);best=1+pack(ts[1:],A)
    for i in range(1,n):
        if (ts[0]&ts[i]&A).bit_count()<2:
            best=min(best,1+pack(ts[1:i]+ts[i+1:],A))
        for j in range(i+1,n):
            if not ts[0]&ts[i]&ts[j]&A:
                best=min(best,1+pack(tuple(ts[k] for k in range(1,n) if k not in (i,j)),A))
    return best

def packed(ts,F):
    for A in minimal(F):
        for B in range(64):
            K=6-A.bit_count()-B.bit_count()
            if A&B or K<0:continue
            target=tuple(m for m in ts if not m&B)
            if len(target)<=3*K and pack(target,A)<=K:return True
    return False

def cliques(vertices):
    n=len(vertices);full=(1<<n)-1
    adj=tuple(sum(1<<j for j,b in enumerate(vertices) if i!=j and a&b)
              for i,a in enumerate(vertices))
    def bk(R,P,X):
        if not (P|X):yield R;return
        choices=P|X
        pivot=max((i for i in range(n) if choices>>i&1),
                  key=lambda i:(adj[i]&P).bit_count())
        rest=P&~adj[pivot]
        while rest:
            v=rest&-rest;i=v.bit_length()-1
            yield from bk(R|v,P&adj[i],X&adj[i])
            P^=v;X|=v;rest^=v
    for f in bk(0,full,0):
        yield tuple(m for i,m in enumerate(vertices) if f>>i&1)

def check_cover8():
    triples=[sum(1<<j for j in c) for c in combinations(range(8),3)]
    pairs=[sum(1<<j for j in c) for c in combinations(range(8),2)]
    count=Counter()
    for fam in cliques(triples):
        missing=[p for p in pairs if not any(t&p==p for t in fam)]
        f=len(missing);count[f]+=1
        if f>=8:continue
        if f==0:
            assert any(all(t>>i&1 for t in fam) for i in range(8))
        elif f==7:
            assert any(all(t>>i&1 for t in missing) for i in range(8))
        elif f==6:
            U=0
            for p in missing:U|=p
            assert U.bit_count()==4
            assert any(all(sum((3 if U>>j&1 else 1 if j==h else 2)
                       for j in range(8) if t>>j&1)<=6 for t in fam)
                       for h in range(8) if not U>>h&1)
        else:raise AssertionError((f,fam))
    expected={0:8,6:280,7:240,9:4200,10:6776,12:560,13:9296,14:2520,18:56}
    assert dict(count)==expected
    print("PASS eight-target covering classification",sum(count.values()),dict(sorted(count.items())),flush=True)

def check(M):
    # Verify that cap really is a feasible prefix, not merely a feasible maximum.
    for r in range(1,7):
        for s in range(7-r):
            c=cap(M,6,r,s)
            assert all(cost(M,7,4,(6,2),3,(2,1),0,3,r,s,0,y)<=6-r-s
                       for y in range(c+1))
    assert cap(M,6,2,1)==4
    seen=set();counts=Counter();detail={}
    for F in maximal(6):
        counts["labelled"]+=1
        if F in seen:continue
        counts["orbits"]+=1
        seen.update(permute(F,P) for P in permutations(range(6)))
        amin=minimal(F)
        if not feasible(amin,constraints(M,6,amin,False),12):continue
        counts["weak"]+=1
        vs=minimal_vectors(F,constraints(M,6,F,True),12)
        if not vs:continue
        counts["hard_orbits"]+=1
        # The star proof is uniform, so no profile enumeration is needed.
        if amin==(3,5,9,17,33,62):
            counts["star_orbits"]+=1
            assert len(vs)==25
            continue
        profiles=set()
        for v in vs:
            t=tuple(m for m,k in zip(F,v) for _ in range(k))
            for extra in combinations_with_replacement(F,12-len(t)):
                profiles.add(tuple(sorted(t+extra)))
        h=Counter()
        for ts in sorted(profiles):
            if packed(ts,F):h["packed"]+=1;continue
            if amin==(3,5,9,30,46,49):
                # The pure triple and two exceptional noncenter vertices.
                assert tuple(m for m in ts if not m&1)==(30,46)
                assert ts.count(49)==1 and 63 not in ts
                assert any(ts.count(1|(1<<i))==3 and
                    tuple(m for m in ts if not m&(14^(1<<i)))==
                    tuple(sorted([1|(1<<i)]*3+[49])) for i in (1,2,3))
                h["pure_group"]+=1;continue
            if amin==(3,5,14,22,38,57):
                # Red 3, blue 4, three repairs. Four bad targets, one good;
                # if >=2 lie in T, v pairs them. Else >=16 closed incidences
                # outside T among <=15 candidates guarantee a bad pair.
                target=tuple(m for m in ts if not m&4)
                bad=tuple(m for m in target if m&3==3)
                assert len(target)==5 and len(bad)==4
                assert sum(7-m.bit_count() for m in bad)>=17
                h["incidence"]+=1;continue
            raise AssertionError((M,amin,ts))
        detail[amin]=(len(vs),len(profiles),dict(h))
        pack.cache_clear()
    assert dict(counts)=={"labelled":2640,"orbits":29,"weak":14,"hard_orbits":7,"star_orbits":1},counts
    assert detail=={
        (3,5,9,30,46,49):(19,19,{"pure_group":19}),
        (3,5,14,22,38,57):(224,224,{"packed":177,"incidence":47}),
        (3,13,14,21,22,37,38,57,58):(8,8,{"packed":8}),
        (3,13,21,26,38,41,49):(3,34,{"packed":34}),
        (7,11,13,22,26,28,38,42,44,49):(1,32,{"packed":32}),
        (7,11,21,26,28,38,41,44,49,50):(1,528,{"packed":528}),
    },detail
    print("PASS complete large-union degree-six screen",M,dict(counts),detail,flush=True)

if __name__=="__main__":
    check_cover8()
    for M in (20,21):
        check(M)
        verify_anchors(M,6,range(4,9))
