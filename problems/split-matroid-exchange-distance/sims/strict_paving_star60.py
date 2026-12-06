"""Literal constructive strict-paving cycle theorem, Agent60. Stdlib only."""
from collections import Counter
from itertools import combinations
import random


def route(rows, labels, hypers, pivot=0):
    """Rows and labels in cycle order; return list of literal symmetric swaps."""
    s = len(rows)
    assert s >= 2 and len(labels) == s and len(set(labels)) == s
    r = len(rows[0]); assert r >= 3
    assert all(len(h) >= r for h in hypers)
    assert all(len(h & j) <= r - 3 for h,j in combinations(hypers,2))
    valid = lambda b: len(b)==r and not any(b <= h for h in hypers)
    before = [set(b) for b in rows]
    assert all(valid(b) for b in before)
    want = []
    for i,b in enumerate(before):
        a,z=labels[i],labels[(i-1)%s]
        assert a in b and z not in b and valid(b-{a}|{z})
        want.append(b-{a}|{z})
    rows=[set(before[(pivot+i)%s]) for i in range(s)]
    a=[labels[(pivot+i)%s] for i in range(s)]
    pending=set(range(1,s)); swaps=[]; branch='cheap'
    def swap(i,x,y):
        assert x in rows[0] and x not in rows[i]
        assert y in rows[i] and y not in rows[0]
        rows[0].remove(x); rows[0].add(y)
        rows[i].remove(y); rows[i].add(x)
        assert valid(rows[0]) and valid(rows[i])
        swaps.append((pivot,(pivot+i)%s,x,y))
    def edge(i):
        assert i in pending
        swap(i,a[i-1],a[i]); pending.remove(i)
    def tight(B):
        hs=[h for h in hypers if len(h&B)==r-1]
        assert len(hs)<=1
        return hs[0] if hs else None
    while pending:
        B=rows[0]
        available=[i for i in sorted(pending) if a[i-1] in B and a[i] not in B]
        legal=[i for i in available if valid(B-{a[i-1]}|{a[i]})]
        if legal:
            edge(legal[0]); continue
        assert len(available)==1
        t=available[0]; p=min(pending)-1; q=max(pending)
        assert pending == set(range(p+1,q+1))
        assert all(a[i] in B for i in range(p,t))
        assert all(a[i] not in B for i in range(t,q+1))
        H=tight(B); assert H is not None
        u=a[t-1]; assert u not in H and a[t] in H
        assert B-{u} <= H and valid(B-{a[p]}|{a[q]})
        exits=[j for j in range(t+1,q+1) if a[j-1] in H and a[j] not in H]
        if exits:
            j=exits[-1]; D=rows[j]
            bs=[b for b in sorted(B&H) if b not in D and valid(D-{a[j]}|{b})]
            assert bs
            b=bs[0]; swap(j,b,a[j])
            for i in range(t,j): edge(i)
            swap(j,a[j-1],b); pending.remove(j)
            for i in range(t-1,p,-1): edge(i)
            for i in range(j+1,q+1): edge(i)
            branch='exit-prefix' if t>p+1 else 'exit-no-prefix'
        else:
            assert t>p+1 and all(a[i] in H for i in range(t,q+1))
            j=t-1; D=rows[j]
            cs=[c for c in sorted(D-H-{u}) if c not in B and valid(D-{c}|{a[j-1]})]
            assert cs
            c=cs[0]; swap(j,a[j-1],c)
            for i in range(t,q+1): edge(i)
            for i in range(t-2,p,-1): edge(i)
            swap(j,c,u); pending.remove(j)
            branch='no-exit'
        assert not pending
    assert rows == [want[(pivot+i)%s] for i in range(s)]
    assert len(swaps) <= s
    assert len(swaps) == s-1 if branch=='cheap' else len(swaps)==s
    return swaps,branch


def test():
    rng=random.Random(6004120); hist=Counter(); overlap=0; repeat=0
    for _ in range(12000):
        r=rng.randrange(3,10); n=rng.randrange(2*r+2,5*r+5); E=set(range(n))
        H=[]
        for _ in range(30):
            h=set(rng.sample(sorted(E),rng.randrange(r,min(n,2*r)+1)))
            if all(len(h&j)<=r-3 for j in H): H.append(h)
        s=rng.randrange(2,min(n,16)+1); a=rng.sample(sorted(E),s); rows=[]
        valid=lambda b: not any(b<=h for h in H)
        for i in range(s):
            x,z=a[i],a[(i-1)%s]
            for attempt in range(500):
                # Heavily bias the tests toward tight rows and repeated moving labels.
                if attempt<100 and H and rng.random()<.8:
                    h=rng.choice(H)
                    if x in h:
                        if rng.random()<.5 and len(h-{x,z})>=r-2:
                            b={x}|set(rng.sample(sorted(h-{x,z}),r-2))|{rng.choice(sorted(E-h-{z}))}
                        else: continue
                    else:
                        if len(h-{z})<r-1: continue
                        b={x}|set(rng.sample(sorted(h-{z}),r-1))
                else:
                    b={x}|set(rng.sample(sorted(E-{x,z}),r-1))
                if len(b)==r and z not in b and valid(b) and valid(b-{x}|{z}): break
            else: break
            rows.append(b)
        if len(rows)!=s: continue
        # All pivots checked independently.
        for p in range(s):
            _,branch=route(rows,a,H,p); hist[branch]+=1
        overlap+=any(h&j for h,j in combinations(H,2))
        repeat+=sum(map(len,rows))>len(set.union(*rows))
    print('random cycles, all pivot routes:',dict(hist),'overlapping',overlap,'repeated',repeat)
    assert all(hist[k]>0 for k in ['cheap','exit-prefix','exit-no-prefix','no-exit'])

if __name__=='__main__': test()
