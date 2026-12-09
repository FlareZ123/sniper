#!/usr/bin/env python3
"""Independent exact enumeration of finite disperse edit fibres.
Pure standard library; masks on lexicographically ordered k-subsets.
"""
from collections import defaultdict, deque
from itertools import combinations


def check(k,n):
    edges=list(combinations(range(n),k))
    sets=list(combinations(range(n),k+1))
    ind={e:i for i,e in enumerate(edges)}
    faces=[sum(1<<ind[e] for e in combinations(s,k)) for s in sets]
    allowed={0,1,k,k+1}
    fibres=defaultdict(list)
    minimum=len(edges)
    for mask in range(1<<len(edges)):
        counts=[(mask&f).bit_count() for f in faces]
        if any(c not in allowed for c in counts):continue
        key=sum(1<<i for i,c in enumerate(counts) if c>=k)
        fibres[key].append(mask)
    pairs=0; medians=0
    for key,vertices in fibres.items():
        members=set(vertices)
        adj={v:[u for i in range(len(edges)) if (u:=v^(1<<i)) in members] for v in vertices}
        minimum=min(minimum,*map(len,adj.values()))
        for v in vertices:
            dist={v:0}; q=deque([v])
            while q:
                x=q.popleft()
                for y in adj[x]:
                    if y not in dist:dist[y]=dist[x]+1;q.append(y)
            assert len(dist)==len(vertices)
            assert all(d==(v^u).bit_count() for u,d in dist.items())
            pairs+=len(vertices)
        # The coordinatewise majority is in the same fibre.
        for a,b,c in combinations(vertices,3):
            assert ((a&b)|(b&c)|(c&a)) in members
            medians+=1
    ordermask=sum(1<<i for i,e in enumerate(edges) if e[0]%2)
    key=next(key for key,vs in fibres.items() if ordermask in vs)
    assert sum((ordermask^(1<<i)) in fibres[key] for i in range(len(edges)))==1
    # Majority lift is itself disperse.
    si={s:i for i,s in enumerate(sets)}
    higher=[sum(1<<si[s] for s in combinations(t,k+1)) for t in combinations(range(n),k+2)]
    for key in fibres:
        assert all((key&m).bit_count() in {0,1,k+1,k+2} for m in higher)
    assert minimum==1
    print(k,n,sum(map(len,fibres.values())),len(fibres),pairs,medians,minimum,'PASS',flush=True)


if __name__=='__main__':
    for k,n in [(3,3),(3,4),(3,5),(3,6),(4,4),(4,5),(4,6),(5,5),(5,6),(5,7)]:
        check(k,n)
