"""Self-contained certificate for the nine-vertex strong/nonrobust graph."""
from itertools import product
V=set(range(9))
E=((0,2),(0,4),(0,6),(1,2),(1,8),(1,3),(2,8),(2,3),(2,6),(2,4),(3,5),(3,6),(4,5),(5,7),(6,7),(7,8))
witnesses=("010221102","012001120","001220012","011021202","012012101","001021202","012012102","001120212","001221102","012021120","012010120","001220212","012011120","012012120","012012110","012012100")
rows=(
({2},8,(8,1,7,5,3,4,0,6)),
({2},4,(4,0,5,7,6,3,1,8)),
({2},1,(1,8,7,5,3,4,0,6)),
({2},0,(0,4,5,7,6,3,1,8)),
({4},5,(5,7,8,1,3,6,0,2)),
({2,5},7,(4,0,7,6,3,1,8)),
({2,5},6,(4,0,6,3,1,7,8)),
({2,5},3,(3,1,4,0,6,7,8)),
)
adj={v:{w for w in V if (v,w) in E or (w,v) in E} for v in V}
assert all(adj.values())
assert all("001220312"[u]!="001220312"[v] for u,v in E)
for e,c in zip(E,witnesses):
    assert set(c)<=set("012") and len(c)==9
    assert {f for f in E if c[f[0]]==c[f[1]]}=={e}
assert not any(all(c[u]!=c[v] for u,v in E) for c in product(range(3),repeat=9))
T=(0,2,1);Id=(0,1,2);twist={(3,6),(4,5),(6,7)}
assert not any(all(c[v]!=(T if (u,v) in twist else Id)[c[u]] for u,v in E) for c in product(range(3),repeat=9))
assert (2,3) in E and (3,6) in E and (2,6) in E and T!=Id
for I,j,order in rows:
    Q=V-{j}
    assert I<=Q and all(not (adj[v]&I) for v in I)
    R=V-I
    assert set(order)==R and len(order)==len(R)
    for v in order:
        assert len(adj[v]&R)<3-int(v in Q and bool(adj[v]&I))
        R.remove(v)
    assert not R
count=0
for mask in range(1,511):
    P={v for v in V if mask>>v&1}
    if 2 not in P:continue
    assert any(I<=P<=V-{j} for I,j,_ in rows)
    count+=1
assert count==255
print("PASS: 4-criticality, noncanonical bad DP-cover, eight peeling certificates, all 255 relevant supports.")
