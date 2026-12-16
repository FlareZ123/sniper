"""Independent exact finite-game and graphic-path audit, Python stdlib only.
Source game: one guard moves from f to an attacked hole e along f->e.
The greatest closed family is computed by deletion, not matroid assumptions.
"""
from itertools import combinations
from collections import deque

N = 25
ARCS = [(0,1),(1,2),(2,3),(3,4),(6,5),(6,7),(8,7),(8,9),
        (10,11),(11,12),(13,12),(14,13),(16,15),(16,17),(18,17),(18,19),
        (21,20),(22,21),(23,22),(24,23),
        (5,0),(1,6),(7,2),(3,8),(4,9),(10,5),(11,6),(12,7),(13,8),(9,14),
        (15,10),(11,16),(12,17),(13,18),(14,19),(20,15),(21,16),(17,22),(23,18),(19,24)]
ENDS = [(0,1),(0,1),(0,2),(0,2),(0,2),(0,1),(1,4),(1,2),(2,3),
        (0,3),(0,4),(0,4),(3,4),(0,3),(0,3),(0,4),(4,6),(5,6),
        (3,5),(0,5),(0,6),(0,6),(0,6),(0,5),(0,5)]
PATHS = [[5],[0],[7,1],[2],[3],[6,10],[1,11],[6,12,8],[3,13],[8,4],
         [15],[10],[11,13],[14],[9],[16,20],[11,21],[16,12,18],[13,23],
         [18,14],[21],[22],[17,23],[24],[19]]

def bits(x):
    while x:
        l = x & -x
        yield l.bit_length()-1
        x ^= l


def audit():
    expected = {(u,v) for u in range(N) for v in range(u+1,N)
                if abs(u//5-v//5)+abs(u%5-v%5)==1}
    assert len(ARCS)==40 and {tuple(sorted(e)) for e in ARCS}==expected
    arcs=set(ARCS)
    for e,path in enumerate(PATHS):
        # Check the literal endpoints form a path in one of the two orders.
        assert all(f!=e and (f,e) in arcs for f in path)
        reached={ENDS[e][0]}
        for f in path:
            a,b=ENDS[f]
            reached=({b} if a in reached else set())|({a} if b in reached else set())
        if ENDS[e][1] not in reached:
            reached={ENDS[e][1]}
            for f in path:
                a,b=ENDS[f]
                reached=({b} if a in reached else set())|({a} if b in reached else set())
            assert ENDS[e][0] in reached, (e,path)


def forest(H):
    parent=list(range(7))
    def root(x):
        while parent[x]!=x:
            x=parent[x]
        return x
    for e in bits(H):
        a,b=map(root,ENDS[e])
        if a==b:
            return False
        parent[a]=b
    return True # acyclic, with isolated vertices allowed


def main():
    audit()
    inc=[[] for _ in range(N)]; out=[[] for _ in range(N)]
    for u,v in ARCS:
        inc[v].append(u); out[u].append(v)
    print('PASS 40 grid edges, 25 literal graphic paths')
    print('holes all winning forests')
    for k in range(7):
        states=[sum(1<<e for e in h) for h in combinations(range(N),k)]
        # For every surviving state, number of still-surviving legal responses
        # to each attack. The count dictionary keys are actual hole labels.
        degree={}; queue=deque(); losing=set()
        for H in states:
            d={e:sum(not(H>>f&1) for f in inc[e]) for e in bits(H)}
            degree[H]=d
            if 0 in d.values():
                queue.append(H);losing.add(H)
        while queue:
            X=queue.popleft()
            for f in bits(X):
                for e in out[f]:
                    if X>>e&1: continue
                    H=X^(1<<f)^(1<<e)
                    if H in losing: continue
                    degree[H][e]-=1
                    assert degree[H][e]>=0
                    if degree[H][e]==0:
                        losing.add(H);queue.append(H)
        winning=set(states)-losing
        forests={H for H in states if forest(H)}
        assert forests==winning
        # Independently recheck closure of every surviving state.
        for H in winning:
            assert all(any(not(H>>f&1) and H^(1<<f)^(1<<e) in winning
                           for f in inc[e]) for e in bits(H))
        print(k,len(states),len(winning),len(forests))

if __name__=='__main__':
    main()
