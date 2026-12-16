#!/usr/bin/env python3
"""Exhaustive paired graph patterns modulo local label permutations.
Labels -1 = residual, 0..g-1 = K5. Only retain touched/bad/mixed K5 groups.
A sole nontrivial path has endpoints a,c; every other component is a cycle.
"""
from itertools import combinations
from collections import Counter
from functools import lru_cache
import sys

def label(i):return -1 if i<8 else (i-8)//5

def patterns(g,bt,a,c):
    n=8+5*g;b=0 if bt=='R' else 8
    labs=tuple(range(-1,g));cap={j:sum(label(i)==j and i!=b for i in range(n)) for j in labs}
    A,C=label(a),label(c)
    def finish(p,rem):
        # Every remaining K5 uses one alternating cycle with equal-sized other orbit.
        if any(0<rem[j]<3 for j in range(g)):return
        used=set(p)
        def cyc(rr,groups,acc):
            if not groups:
                if rr==0:yield tuple(acc)
                elif rr>=5:yield tuple(acc)+(((-1,)*rr),)
                return
            j=groups[0];r=rem[j];rest=groups[1:]
            # A K5-residual cycle.
            if rr>=r:yield from cyc(rr-r,rest,acc+[((j,-1)*r)])
            # A K5-K5 cycle, except discarded untouched complete pairs.
            for k in rest:
                if rem[k]!=r:continue
                if j not in used and k not in used and j!=label(b) and k!=label(b):continue
                yield from cyc(rr,[x for x in rest if x!=k],acc+[((j,k)*r)])
        for cycles in cyc(rem[-1],[j for j in range(g) if rem[j]],[]):
            yield tuple(p),cycles
    # DFS path label sequences, testing nonincreasing distance-two directions.
    # flag zero means a forced epsilon=0 already occurred, forbidding later forced 1.
    def visit(p,counts,groups,zero):
        if len(p)>=2 and p[-1]==C:
            if not (A==C and tuple(p)>tuple(reversed(p))):
                rem={j:cap[j]-counts[j] for j in labs}
                yield from finish(p,rem)
        for j in labs:
            if counts[j]>=cap[j]:continue
            if j>=0 and p[-1]==j:continue
            if j>=0 and j not in groups and len(groups)>=2:continue
            zz=zero
            if len(p)>=2:
                k=p[-2]
                if j>=0 and k>=0 and j!=k:continue
                if k==-1 and j>=0 and zero:continue
                if k>=0 and j==-1:zz=True
            counts[j]+=1;p.append(j)
            yield from visit(p,counts,groups|({j} if j>=0 else set()),zz)
            p.pop();counts[j]-=1
    counts=Counter({j:0 for j in labs});counts[A]=1
    yield from visit([A],counts,({A} if A>=0 else set()),False)

def instantiate(g,bt,a,c,pat):
    n=8+5*g;b=0 if bt=='R' else 8;path,cycles=pat
    pool={j:[i for i in range(n) if label(i)==j and i not in (b,a,c)] for j in range(-1,g)}
    pp=[a]+[pool[j].pop(0) for j in path[1:-1]]+[c]
    E={tuple(sorted((u,v))) for u,v in zip(pp,pp[1:])}
    for cy in cycles:
        cc=[pool[j].pop(0) for j in cy]
        E.update(tuple(sorted((u,v))) for u,v in zip(cc,cc[1:]+cc[:1]))
    assert not any(pool.values())
    return E

if __name__=='__main__':
    from oddstar_tight2_agent62 import cases
    for g in (1,3):
      for bt in ('R','B'):
        for a,c in cases(g,bt):
          pats=list(patterns(g,bt,a,c)); print(g,bt,a,c,len(pats),'path lengths',dict(sorted(Counter(len(p) for p,_ in pats).items())),flush=True)
