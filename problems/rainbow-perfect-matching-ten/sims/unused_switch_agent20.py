from collections import Counter
C=[
[(0,1),(0,8),(0,10),(2,3),(4,9),(5,6),(7,11)],
[(0,9),(1,7),(2,6),(3,10),(3,11),(4,5),(5,8)],
[(0,11),(1,2),(1,5),(3,8),(4,7),(6,7),(9,10)],
[(0,2),(1,4),(2,11),(3,5),(6,10),(7,9),(8,9)],
[(0,7),(1,8),(2,10),(3,4),(4,6),(5,9),(10,11)],
[(0,3),(1,9),(2,5),(4,8),(6,11),(7,8),(8,10)],
[(0,6),(1,10),(2,8),(3,9),(4,11),(5,11),(7,10)],
[(0,4),(1,3),(2,9),(3,6),(4,10),(5,7),(8,11)],
[(0,5),(1,6),(2,4),(3,7),(5,10),(6,8),(9,11)]]
color={}
for c,E in enumerate(C):
    d=Counter(v for e in E for v in e)
    assert len(E)==7 and set(d)==set(range(12))
    assert all(min(d[u],d[v])==1 for u,v in E)
    for e in E:
        assert e not in color and e[0]<e[1]
        color[e]=c
M={(i,i+1) for i in range(0,12,2)}
assert [color[e] for e in sorted(M)]==[0,0,1,2,3,4]
def match(V):
    if not V:
        yield ()
        return
    u,*rest=V
    for v in rest:
        if (u,v) in color:
            for tail in match([w for w in rest if w!=v]):
                yield ((u,v),)+tail
hist=Counter()
total=restricted=0
for P in match(list(range(12))):
    total+=1
    if len({color[e] for e in P})!=6: continue
    D=set(P)-M
    hist[len(D)]+=1
    restricted+=all(color[e]>=5 for e in D)
assert total==7860 and sum(hist.values())==750 and restricted==0
assert hist=={3:14,4:75,5:243,6:418}
print(total,dict(sorted(hist.items())),restricted)
