from itertools import combinations
H = [(0,1),(1,2),(2,4),(0,3),(3,4),(3,5),(3,6),(5,6),(6,7),(4,7),(6,8),(4,8)]

def check(n,edges):
    edges={tuple(sorted(e)) for e in edges}
    adj=[set() for _ in range(n)]
    for u,v in edges: adj[u].add(v); adj[v].add(u)
    reach=set()
    count=0
    def dfs(path):
        nonlocal count
        if len(path)==6:
            count+=1
            reach.add(tuple(sorted((path[0],path[-1])))); return
        for y in adj[path[-1]]-set(path): dfs(path+[y])
    for x in range(n): dfs([x])
    missing=set(combinations(range(n),2))-edges
    print(n,len(edges), 'path count',count,'missing',len(missing),'C6',len(reach&edges),'uncovered',len(missing-reach),'D',3*len(edges)-4*n+3)
    if reach!=missing: print('bad', sorted(reach&edges), sorted(missing-reach))
    assert reach==missing
    assert adj[0]=={1,3} and adj[1]=={0,2} and adj[2]=={1,4}
    # peripheral P is a K4 marked group with leaves at two marks
    assert {9,10,11,12} <= adj[3]
    assert adj[13]=={9} and adj[14]=={10}
    assert 10 in adj[9]
    b=[v for v in range(9,n) if v not in adj[3]|adj[4] and len(adj[v])>1 and adj[v] & (adj[3]|adj[4])]
    assert not any(u in adj[9] and v in adj[10] and v in adj[u] for u in b for v in b)
    print('B',b)
    return edges
E=H+list(combinations([3,9,10,11,12],2))+[(9,13),(10,14)]
check(15,E)
F=E+list(combinations([11,15,16,17,18],2))+[(15,19)]
check(20,F)
