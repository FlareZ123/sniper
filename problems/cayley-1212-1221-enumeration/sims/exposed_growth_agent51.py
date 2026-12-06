#!/usr/bin/env python3
"""Finite diagnostics for the exposed-triple / extra-copy growth proof.

Run: python3 exposed_growth_agent51.py
Uses exact arithmetic; exhaustive max-insertion and independent literal
avoidance/exposure tests for small alphabets plus seeded mixed samples.
"""
from itertools import combinations
from collections import Counter
from fractions import Fraction
import random

def spans(w):
    a = {}
    for i, x in enumerate(w):
        if x not in a:
            a[x] = [i, i]
        else:
            a[x][1] = i
    return a

def gaps(w):
    a = spans(w)
    return [frozenset(x for x, (f,l) in a.items() if f < g <= l)
            for g in range(len(w)+1)]

def avoids(w):
    a = spans(w)
    return all(not any(c >= 2 for c in Counter(
        x for x in w[f+1:l] if x > y).values()) for y,(f,l) in a.items())

def exposed(w):
    A = gaps(w)
    return all(any(not any(y < x for y in A[g]) for g in range(f+1,l+1))
               for x,(f,l) in spans(w).items())

def insert(w, x, loc):
    z = []
    c = Counter(loc)
    for i in range(len(w)+1):
        z.extend([x]*c[i])
        if i < len(w):
            z.append(w[i])
    return tuple(z)

def legal_insertions(w,m):
    A = gaps(w)
    def rec(start,left,used,loc):
        if left == 0:
            yield tuple(loc)
            return
        for g in range(start,len(A)):
            if not (A[g]&used):
                yield from rec(g,left-1,used|A[g],loc+[g])
    yield from rec(0,m,frozenset(),[])

def words(m,k):
    if k==0:
        yield ()
    else:
        for w in words(m,k-1):
            for loc in legal_insertions(w,m):
                yield insert(w,k,loc)

def split(w):
    A = gaps(w)
    cuts = [i for i in range(len(w)+1) if not A[i]]
    return [w[i:j] for i,j in zip(cuts,cuts[1:]) if i<j]

def compat(w):
    A = gaps(w)
    return [(i,j) for i in range(1,len(w)) for j in range(i+1,len(w))
            if not (A[i]&A[j])]

def encode(w, stats):
    """Recursively encode and reconstruct one nonempty connected component.

    Returns the encoded tree, decoded word, heavy-path accounting data.
    """
    assert len(split(w)) == 1 and exposed(w) and avoids(w)
    root = max(w)
    childwords = split(tuple(x for x in w if x!=root))
    n = len(w)//3
    lengths = [len(c) for c in childwords]
    assert len(w)==3*n and len(w)==3+sum(lengths)
    # Old gap indices of the three root copies.
    loc = []
    old = 0
    for x in w:
        if x==root:
            loc.append(old)
        else:
            old+=1
    cuts = [0]
    for L in lengths: cuts.append(cuts[-1]+L)
    regions = []
    positions = {}
    for g in loc:
        if g in cuts:
            regions.append(2*cuts.index(g))
        else:
            t = next(i for i in range(len(lengths)) if cuts[i]<g<cuts[i+1])
            regions.append(2*t+1)
            positions.setdefault(t,[]).append(g-cuts[t])
    assert all(len(p)<=2 for p in positions.values())
    heavy = max(range(len(lengths)),key=lengths.__getitem__) if lengths else -1
    kids = [encode(c,stats) for c in childwords]
    codes = {}
    charges = []
    qsum = sum(k[2] for k in kids)
    Lp = len(w)
    parent_pairs = set(compat(w))
    # Injection chooses gap just after its old left token.
    oldpos = [i+1 for i,x in enumerate(w) if x!=root]
    for t,c in enumerate(childwords):
        L = len(c)
        Pairs = compat(c)
        mapped = [(oldpos[cuts[t]+i-1],oldpos[cuts[t]+j-1])
                  for i,j in Pairs]
        R = sum(p not in parent_pairs for p in mapped)
        assert len(parent_pairs)<=len(Pairs)-R+(Lp-L)*(Lp-1)
        if t==heavy:
            # For every heavy edge (including single/zero placement).
            charges.append(Fraction(R,Lp))
        if t not in positions: continue
        p = positions[t]
        if len(p)==1:
            codes[t] = ('single',p[0])
        else:
            assert len(p)==2 and len(set(p))==2 and tuple(p) in Pairs
            third = next(g for g in loc if not cuts[t]<g<cuts[t+1])
            left = third<=cuts[t]
            ordered=sorted(Pairs,key=(lambda x:(x[1],x[0])) if left
                           else (lambda x:(-x[0],-x[1])))
            r=ordered.index(tuple(p))+1
            assert r<=R+L
            denom=Lp if t==heavy else L
            q,u=divmod(r-1,denom)
            q+=1; u+=1
            assert q*Lp<=R+2*Lp if t==heavy else q<=L
            codes[t]=('double',left,q,u)
            qsum+=q
            stats["double"]+=1
        stats["edge"]+=1
    # Reconstruct the original root placement from its finite codes.
    recovered = []
    for reg in sorted(set(regions)):
        if reg%2==0:
            recovered += [cuts[reg//2]]*regions.count(reg)
        else:
            t=reg//2
            c=kids[t][1]
            code=codes[t]
            if code[0]=='single':
                recovered.append(cuts[t]+code[1])
            else:
                _,left,q,u=code
                den=Lp if t==heavy else len(c)
                ordered=sorted(compat(c),key=(lambda x:(x[1],x[0]))
                               if left else (lambda x:(-x[0],-x[1])))
                recovered += [cuts[t]+g for g in ordered[(q-1)*den+u-1]]
    dec=insert(tuple(x for k in kids for x in k[1]),root,recovered)
    assert dec==w
    # Recursively calculate top-size total, and heavy telescoping.
    # kids return their current root-heavy path charges, and all path top sizes.
    pathcharges=sum(charges)+(kids[heavy][3] if heavy>=0 else 0)
    assert pathcharges <= len(w)
    tops=n+sum(k[4]-(len(childwords[t])//3 if t==heavy else 0)
               for t,k in enumerate(kids))
    assert qsum <= 8*tops
    stats["node"]+=1
    code=(root,tuple(k[0] for k in kids),tuple(regions),tuple(sorted(codes.items())))
    return code,dec,qsum,pathcharges,tops

def compress(w,stats):
    A=spans(w)
    keep=set()
    counts=Counter(w)
    constrained=Counter()
    charges=set()
    for x,(f,l) in A.items():
        keep.update((f,l))
        inner=[i for i in range(f+1,l) if w[i]==x]
        bad=[]
        for i in inner:
            candidates=[y for y,(a,b) in A.items() if y<x and a<i<b]
            if candidates:
                y=max(candidates,key=lambda y:A[y][1])
                assert y not in charges
                charges.add(y)
                bad.append(i)
        constrained[x]=len(bad)
        keep.update(bad or inner[:1])
    assert len(charges)<=len(A)-1
    H={x for x,c in constrained.items() if c>=2}
    assert 2*len(H)<=len(A)-1
    v=tuple(w[i] for i in sorted(keep))
    low=tuple(x for x in v if x not in H)
    high=tuple(x for x in v if x in H)
    assert avoids(low) and avoids(high)
    assert all(c==3 for c in Counter(low).values())
    assert all(c>=4 for c in Counter(high).values())
    assert len(high)<=len(A)+2*len(H)-1
    assert len(v)<=4*len(A)-1
    if all(c>=4 for c in counts.values()):
        assert exposed(low)
    # Deleted tokens are uniquely specified by gap sizes and min active labels.
    G=gaps(v)
    sizes=[0]*(len(v)+1)
    j=0
    for i,x in enumerate(w):
        if i in keep:
            j+=1
        else:
            assert G[j] and x==min(G[j])
            sizes[j]+=1
    decoded=[]
    for j,c in enumerate(sizes):
        if c: decoded += [min(G[j])]*c
        if j<len(v): decoded.append(v[j])
    assert tuple(decoded)==w
    stats["compression"]+=1

def main():
    stats=Counter()
    for m,k in [(3,1),(3,2),(3,3),(3,4),(4,1),(4,2),(4,3),(5,3),(6,3)]:
        cnt=exp=0
        seen=set()
        for w in words(m,k):
            assert avoids(w)
            cnt+=1
            if m==3 and exposed(w):
                exp+=1
                code=tuple(encode(c,stats)[0] for c in split(w))
                assert code not in seen
                seen.add(code)
            compress(w,stats)
        print("m,k,count,exposed-triples:",m,k,cnt,exp)
    rng=random.Random(5100626)
    for k in (8,12,16,24):
        for trial in range(100):
            w=()
            for a in range(1,k+1):
                m=rng.randrange(4,9)
                A=gaps(w); used=set(); loc=[]
                for _ in range(m):
                    cand=[i for i,S in enumerate(A) if not used.intersection(S)]
                    g=rng.choice(cand)
                    loc.append(g); used.update(A[g])
                w=insert(w,a,sorted(loc))
            assert avoids(w)
            compress(w,stats)
        for trial in range(100):
            w=()
            for a in range(1,k+1):
                A=gaps(w); used=set()
                # Force at least one root copy into an uncovered old gap.
                loc=[rng.choice([i for i,S in enumerate(A) if not S])]
                for _ in range(2):
                    g=rng.choice([i for i,S in enumerate(A) if not used.intersection(S)])
                    loc.append(g); used.update(A[g])
                w=insert(w,a,sorted(loc))
            assert exposed(w) and avoids(w)
            for c in split(w): encode(c,stats)
    print("PASS",dict(stats))

if __name__=="__main__":
    main()
