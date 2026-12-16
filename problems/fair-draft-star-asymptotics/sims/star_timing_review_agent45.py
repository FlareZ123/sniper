#!/usr/bin/env python3
"""Independent exact preference oracle and star timing slack checks.

This program's preference oracle optimizes over all linear extensions of
the observer's picking constraints. It does not impose chronological target
order and does not use a suffix-walk formula. Large construction checks use
the reviewed formula only after this small independent comparison.
"""
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import importlib.util


def preference_defect(own, target, m):
    ownmask = sum(1 << (x-1) for x in own)
    targmask = sum(1 << (x-1) for x in target)
    full = (1 << m) - 1
    # Each observer pick must rank above every good still available then.
    pred = [ownmask & ((1 << g)-1) for g in range(m)]

    @lru_cache(None)
    def best(mask):
        if mask == full:
            return 0
        score = m - mask.bit_count()
        ans = -10**9
        rest = full ^ mask
        todo = rest
        while todo:
            bit = todo & -todo
            todo -= bit
            g = bit.bit_length()-1
            if pred[g] & ~mask:
                continue
            if bit & ownmask:
                w = -1
            elif bit & targmask:
                # The last target in the ranking is its least-valued good.
                w = int(bool(targmask & rest & ~bit))
            else:
                w = 0
            ans = max(ans, w*score+best(mask|bit))
        return ans
    return best(0)


def critical_defect(own, target, m):
    events=sorted([(t,-1) for t in own]+[(t,1) for t in target[:-1]]+[(target[-1],0)])
    h=[0]
    for _,a in events:
        h.append(h[-1]+a)
    suffix=h[:]
    for j in range(len(h)-2,-1,-1):
        suffix[j]=max(suffix[j],suffix[j+1])
    correction=sum(a-b for a,b in zip(suffix[1:],h[1:]))
    return m*h[-1]+sum((t-1)*(suffix[j]-suffix[j+1]) for j,(t,_) in enumerate(events))-correction


def verify_oracle():
    checked=0
    for m in range(7,11):
        positions=range(1,m+1)
        for c in combinations(positions,3):
            available=[t for t in positions if t not in c]
            for l in combinations(available,4):
                for own,target in [(c,l),(l,c)]:
                    a=preference_defect(own,target,m)
                    b=critical_defect(own,target,m)
                    assert a==b,(m,own,target,a,b)
                    checked+=1
    return checked


def verify_identity_and_rigidity():
    p=Path(__file__).with_name('star_optimal_timing_agent25.py')
    spec=importlib.util.spec_from_file_location('author_timing',p)
    author=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(author)
    cases=arcs=0
    for N in list(range(495,551))+[700,1000,2000,5000,10000]:
        t=author.first_ge(lambda x:x*(x-1)//2+3,N)
        r=author.first_ge(lambda x:x*(x-1)//2+5,3*N)
        S=t*(t-1)//2+3-N
        R=r*(r-1)//2+5-3*N
        assert 0<=S<=t-2 and 0<=R<=r-2
        for kind,fn in [(2,author.word_min_second),(3,author.word_min_third)]:
            w=fn(N)
            pos=[[] for _ in range(N+1)]
            for k,a in enumerate(w,1): pos[a].append(k)
            c1,c2,c3=pos[0]
            ds=[critical_defect(pos[a],pos[0],len(w)) for a in range(1,N+1)]
            W=c2*(c2-1)//2+c3+2*c1-3*N-6
            assert -sum(ds)==W
            assert all(x<=0 for x in ds)
            assert ds.count(0)>=N-W
            if kind==2:
                assert c2==t and 0<=W<=S
            else:
                assert c3==r and 0<=W<=R
                if R<r-2: assert c2==r-1
                else: assert c2 in [r-2,r-1]
                if R==0: assert c1==5 and c2==r-1 and all(x==0 for x in ds)
            cases+=1
            arcs+=N
    return cases,arcs


if __name__=='__main__':
    n=verify_oracle()
    print(f'PASS independent preference oracle: {n} directed words, lengths 7 through 10')
    c,a=verify_identity_and_rigidity()
    print(f'PASS center-time slack identity and rigidity: {c} constructed words, {a} leaf arcs')
