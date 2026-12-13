from itertools import combinations
adj = ['259','378','056','148','3689','02689','2457','1689','13457','0457']
F = {tuple(sorted((i,int(j)))) for i,ns in enumerate(adj) for j in ns}
assert all(str(i) in adj[int(j)] for i,ns in enumerate(adj) for j in ns)
assert len(F)==19
p = list(combinations(range(5),2))
def isbull(b):
    ds=[0]*5
    for k,(i,j) in enumerate(p):
        if b>>k&1: ds[i]+=1;ds[j]+=1
    if sorted(ds)!=[1,1,2,3,3]: return False
    return sum(all(b>>p.index(q)&1 for q in combinations(t,2)) for t in combinations(range(5),3)) == 1
B={b for b in range(1024) if isbull(b)}
assert len(B)==60
D={0,1,2,3,4,6,7,9}
labels=[i for i in range(10) for _ in range(2 if i in D else 1)]
pairs=list(combinations(range(18),2))
free=[i for i,(u,v) in enumerate(pairs) if labels[u]==labels[v] or {labels[u],labels[v]}=={5,8}]
prot=[i for i in range(len(pairs)) if i not in free]
assert len(free)==9 and len(prot)==144
Fhost=sum(1<<i for i,(u,v) in enumerate(pairs) if labels[u]!=labels[v] and tuple(sorted((labels[u],labels[v]))) in F and i not in free)
checks=0
# For each protected pair, bitset of globally free assignments for which
# an induced bull appears after exactly that protected pair is toggled.
mask={i:0 for i in prot}
for vs in combinations(range(18),5):
    ids=[pairs.index(q) for q in combinations(vs,2)]
    b=sum(1<<k for k,i in enumerate(ids) if Fhost>>i&1)
    fs=[(k,free.index(i)) for k,i in enumerate(ids) if i in free]
    ps=[(k,i) for k,i in enumerate(ids) if i in mask]
    for t in range(1<<len(fs)):
        bt=b
        for l,(k,j) in enumerate(fs):
            if t>>l&1: bt|=1<<k
        assert bt not in B, (vs,t)
        checks+=1
        valid=[i for k,i in ps if (bt^(1<<k)) in B]
        if valid:
            covered=sum(1<<u for u in range(512) if all((u>>j&1)==(t>>l&1) for l,(k,j) in enumerate(fs)))
            for i in valid: mask[i]|=covered
assert all(m==(1<<512)-1 for m in mask.values())
print('PASS: all',len(list(combinations(range(18),5))),'five-sets,',checks,'distinct local free-bit assignments, all',144*512,'guarded-flip/state combinations certified')
