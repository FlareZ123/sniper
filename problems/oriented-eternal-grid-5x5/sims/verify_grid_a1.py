"""Exact lower and upper grid certificates. Python stdlib only."""
from itertools import combinations

DATA = {
    (5,10): [[6,11,13,15,18,22,26,31,33,35,37,38],[11,13,15,17,19,22,26,31,33,35,37,38],[3,11,15,16,18,22,24,27,31,33,36,38],[11,13,15,16,18,22,27,31,34,36,38,42]],
 (5,8): [[5,9,12,14,18,25,28,30,35],[9,12,14,18,21,25,28,35,38],[4,9,11,14,21,26,28,30,33],[8,10,12,14,21,24,26,28,30],[6,9,11,13,18,21,25,27,30],[4,9,11,14,21,24,26,28,30],[9,10,12,14,21,25,27,28,30],[9,12,14,16,21,25,28,30,35],[5,9,11,14,21,25,28,30,34],[3,8,12,14,18,21,25,28,30],[1,4,11,14,17,21,26,28,30],[4,10,14,17,19,21,25,28,30],[2,6,11,13,18,22,25,27,29],[9,10,14,19,21,25,26,28,30],[9,11,13,14,18,21,25,28,30]],
 (5,11): [[6,12,14,16,18,20,24,30,34,36,38,42,50],[12,14,16,18,20,24,26,30,34,38,40,42,47],[8,12,14,16,18,24,28,31,34,36,38,41,43],[3,12,16,18,20,24,26,30,34,36,39,42,51],[12,14,16,18,21,24,28,31,34,36,38,40,42],[12,14,16,18,20,24,28,30,34,37,42,46,51],[2,12,14,16,18,20,26,30,33,35,38,40,42],[12,14,16,18,20,24,26,30,34,37,39,42,52],[12,14,16,18,20,24,28,30,34,37,39,42,47],[12,14,16,18,20,26,28,30,34,36,40,42,49],[12,15,18,20,24,26,28,32,34,36,38,40,42],[4,12,14,16,18,20,24,28,34,36,38,41,53],[12,15,17,20,24,27,30,34,37,39,42,46,52],[4,12,14,16,18,20,24,28,31,34,36,38,40]],
 (6,7): [[5,9,11,14,17,19,23,29,31,33],[7,10,12,15,18,20,23,29,31,33],[8,10,12,15,18,23,26,29,31,34],[8,10,12,16,18,22,26,31,36,39],[3,9,12,15,18,23,26,29,31,40],[8,10,12,18,20,21,23,29,31,33],[7,10,12,15,18,23,26,29,31,40]],
 (6,6): [[4,7,9,13,16,20,25,28,33],[7,8,10,15,19,22,24,26,34]],
}

def check(rows, cols, deletions):
    n = rows*cols
    edges = [(u,v) for u,v in combinations(range(n),2)
             if (u//cols == v//cols and v-u == 1) or v-u == cols]
    eid = {e:i for i,e in enumerate(edges)}
    near = [[v for v in range(n) if tuple(sorted((u,v))) in eid]
            for u in range(n)]
    k = len(deletions[0]); states = {(0,0)}; sizes=[]; frontiers=[]
    for deleted in deletions:
        assert len(deleted)==k==len(set(deleted)) and set(deleted)<=set(range(n))
        keep = set(range(n))-set(deleted)
        patterns=set()
        def visit(root,path,seen):
            v=path[-1]
            for u in near[v]:
                if u==root and len(path)>=3:
                    if path[1]>path[-1]: continue
                    A=B=0
                    for x,y in zip(path,path[1:]+[root]):
                        bit=1<<eid[tuple(sorted((x,y)))]
                        if x<y: A|=bit
                        else: B|=bit
                    assert not A&B
                    patterns.add((A,B));patterns.add((B,A))
                elif u>root and u in keep and u not in seen:
                    visit(root,path+[u],seen|{u})
        for root in sorted(keep): visit(root,[root],{root})
        sizes.append(len(patterns)//2)
        states={(A|a,B|b) for A,B in states for a,b in patterns
                if not(A&b or B&a)}
        frontiers.append(len(states))
    assert not states, (rows,cols,len(states))
    print(f'{rows}x{cols}: guards >= {n-k}; cycles {sum(sizes)}; frontiers {frontiers}; PASS')
    return n-k

# Prior tiles: A88 5x5, A5 5x6. Recheck their span conditions.
L55 = [1,1,2,2,2,1,9,3,6,4,8,8,12,4,4,8,40,48,20,16,32,32,32,16,16]
A55 = [(0,1),(1,2),(2,3),(3,4),(6,5),(6,7),(8,7),(8,9),(10,11),(11,12),(13,12),(14,13),(16,15),(16,17),(18,17),(18,19),(21,20),(22,21),(23,22),(24,23),(5,0),(1,6),(7,2),(3,8),(4,9),(10,5),(11,6),(12,7),(13,8),(9,14),(15,10),(11,16),(12,17),(13,18),(14,19),(20,15),(21,16),(17,22),(23,18),(19,24)]
L56 = [1,1,2,70,68,68,1,1,2,2,68,68,24,24,24,32,4,64,24,8,48,32,96,64,16,16,16,32,32,64]
A56 = [(0,1),(6,0),(1,7),(2,3),(8,2),(4,3),(3,9),(4,5),(10,4),(5,11),(7,6),(9,8),(10,9),(11,10),(10,16),(11,17),(12,13),(18,12),(13,14),(13,19),(14,20),(15,16),(21,15),(16,17),(22,16),(17,23),(19,18),(24,18),(19,20),(25,19),(21,20),(20,26),(21,22),(27,21),(23,22),(22,28),(23,29),(25,24),(26,25),(27,26),(28,27),(29,28),(1,2),(6,12),(7,8),(7,13),(8,14),(9,15),(14,15)]
TILES={(5,5):(6,L55,A55),(5,6):(7,L56,A56),(2,2):(1,[1]*4,[(0,1),(1,3),(3,2),(2,0)])}

def edge(u,v,cols):
    return (u//cols==v//cols and abs(u-v)==1) or abs(u-v)==cols

def tile_upper(rows,cols,placements):
    n=rows*cols; labels=[0]*n; arcs=set(); used=set(); shift=0
    for r,c,h,w,transpose in placements:
        k,l,a=TILES[(h,w)]; mapping=[]
        for v in range(h*w):
            i,j=divmod(v,w)
            if transpose:i,j=j,i
            assert 0<=r+i<rows and 0<=c+j<cols
            mapping.append((r+i)*cols+c+j)
        assert not used.intersection(mapping)
        used.update(mapping)
        for v,x in zip(mapping,l):labels[v]=x<<shift
        arcs.update((mapping[u],mapping[v]) for u,v in a)
        shift+=k
    assert all(edge(u,v,cols) and (v,u) not in arcs for u,v in arcs)
    for u,v in combinations(range(n),2):
        if edge(u,v,cols) and (v,u) not in arcs:arcs.add((u,v))
    assert all(((u,v) in arcs)+((v,u) in arcs)==int(edge(u,v,cols))
               for u,v in combinations(range(n),2))
    for v,l in enumerate(labels):
        span={0}
        for u in range(n):
            if (u,v) in arcs:span |= {x^labels[u] for x in span}
        assert l in span,(rows,cols,v,l,span)
    initial=[labels.index(1<<i) for i in range(shift)]
    assert len(set(initial))==shift and all(0<=l<1<<shift for l in labels)
    print(f'{rows}x{cols}: guards <= {n-shift}; tile rank {shift}; PASS')
    return n-shift,labels,arcs,initial

PLACEMENTS={
    (5,7):[(0,0,5,5,False),(0,5,2,2,False),(2,5,2,2,False)],
    (5,9):[(0,0,5,5,False)]+[(r,c,2,2,False) for r in (0,2) for c in (5,7)],
    (5,10):[(0,0,5,5,False),(0,5,5,5,False)],
    (5,12):[(0,0,5,6,False),(0,6,5,6,False)],
    (6,8):[(r,c,2,2,False) for r in range(0,6,2) for c in range(0,8,2)],
    (7,7):[(0,0,5,5,False)]+[(r,5,2,2,False) for r in (0,2,4)]+[(5,c,2,2,False) for c in (0,2)],
    (5,8):[(0,0,5,6,False),(0,6,2,2,False),(2,6,2,2,False)],
    (5,11):[(0,0,5,5,False),(0,5,5,6,False)],
    (6,6):[(r,c,2,2,False) for r in range(0,6,2) for c in range(0,6,2)],
    (6,7):[(0,0,5,6,True)]+[(r,5,2,2,False) for r in range(0,6,2)],
}
if __name__=='__main__':
    for (m,n),ds in DATA.items():assert check(m,n,ds)==tile_upper(m,n,PLACEMENTS[(m,n)])[0]
    for (m,n),p in PLACEMENTS.items():
        if (m,n) not in DATA:tile_upper(m,n,p)
