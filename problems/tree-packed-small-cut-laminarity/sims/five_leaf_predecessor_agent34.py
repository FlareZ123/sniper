"""Exact five-leaf predecessor bound above epsilon=1/5; Python 3.10+.
No LP or external graph database is required.  The integer weight list is a
certificate: its origin is immaterial to the exhaustive checks below.
"""
from itertools import combinations, permutations
from collections import Counter
from maximal_clique_rigidity_agent34 import mst

WEIGHTS = {
    5: [(2,(1,1,1,1,3)),(2,(1,1,1,3,3)),(1,(0,1,1,2,2)),
        (1,(0,1,1,1,1)),(3,(1,1,1,1,2)),(2,(1,1,1,1,1)),
        (1,(0,0,1,2,2))],
    6: [(2,(1,1,1,1,3,3)),(2,(1,1,1,3,3,3)),(3,(1,1,1,1,2,5)),
        (2,(1,1,1,1,1,3)),(3,(1,1,1,1,1,1)),(3,(1,1,1,1,1,2)),
        (1,(0,1,1,1,1,1)),(4,(1,1,1,1,1,1))],
}


def graphs(h):
    edges=list(combinations(range(h),2))
    eidx={e:i for i,e in enumerate(edges)}
    maps=[[eidx[tuple(sorted((p[i],p[j])))] for i,j in edges]
          for p in permutations(range(h))]
    seen=set()
    for mask in range(1<<len(edges)):
        if mask in seen:
            continue
        ind=[i for i in range(len(edges)) if mask>>i&1]
        for p in maps:
            seen.add(sum(1<<p[i] for i in ind))
        E={edges[i] for i in ind}
        if any(all(e not in E for e in combinations(t,2))
               for t in combinations(range(h),4)):
            continue
        deg=[sum(i in e for e in E) for i in range(h)]
        tri=[t for t in combinations(range(h),3)
             if all(e in E for e in combinations(t,2))]
        if any(any(deg[i]!=2 for i in t) for t in tri):
            continue
        yield E,deg,tri


def check(h):
    W=sorted({(w,)+p for w,v in WEIGHTS[h] for p in permutations(v)},
             key=lambda w:(sum(w),w))
    count=Counter(); survivors=[]
    for E,deg,tri in graphs(h):
        count['graphs']+=1
        tv={i for t in tri for i in t}
        fixed=[1|(1<<(i+1)) for i in range(h)]
        fixed += [sum(1<<(i+1) for i in t) for t in tri]
        fixed += [(1<<(i+1))|(1<<(j+1)) for i,j in E if i not in tv]
        fixed += [1<<(i+1) for i in range(h) if not deg[i]]
        opt=[0,1]+[1<<(i+1) for i in range(h) if deg[i] and i not in tv]
        for mask in range(1<<len(opt)):
            S=tuple(sorted(fixed+[x for i,x in enumerate(opt) if mask>>i&1]))
            if any(not any(not(s&1) and not(s>>(i+1)&1) for s in S)
                   for i in range(h)):
                continue
            count['raw']+=1
            if 5*mst(S,(1,)*(h+1))>=9*(h+1):
                continue
            count['uniform']+=1
            if any(5*mst(S,w)>=9*sum(w) for w in W):
                continue
            count['survive']+=1
            survivors.append((E,S))
    if h==5:
        assert len(survivors)==1
        E,S=survivors[0]
        assert len(E)==4 and sorted(sum(i in e for e in E) for i in range(h))==[1,1,2,2,2]
        assert 1 in S and 0 not in S and len(S)==8
        assert sorted(s.bit_count() for s in S if not(s&1))==[2,3]
    else:
        assert not survivors
    print(h,dict(count),survivors)
    return count


def pack():
    S={1,3,5,9,14,17,33,48}
    core=[(1,3),(1,5),(1,9),(1,17),(1,33)]
    trees=[core+[(14,48),(33,48)],core+[(9,14),(17,48)],
           core+[(33,48),(3,14)],core+[(17,48),(5,14)]]
    loads=[]
    for t in trees:
        assert len(t)==len(S)-1
        reached={1}
        for _ in S:
            for i,j in t:
                if i in reached or j in reached:
                    reached.update((i,j))
        assert reached==S
        loads.append(tuple(sum((i^j)>>k&1 for i,j in t) for k in range(6)))
    assert tuple(sum(r[k] for r in loads) for k in range(6))==(7,7,7,7,7,7)
    print('pack',loads)


if __name__=='__main__':
    check(5);check(6);pack();print('PASS')
