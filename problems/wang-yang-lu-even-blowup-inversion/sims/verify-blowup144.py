from itertools import combinations

def arcs(n, inv_sets=()):
    E=set()
    for i,j in combinations(range(n),2):
        a,b=(j,i) if i==0 and j%2==0 else (i,j)
        if sum(a in S and b in S for S in inv_sets)%2:a,b=b,a
        E.add((a,b))
    return E

def topo(n,E):
    indeg=[0]*n
    for u,v in E:indeg[v]+=1
    S={i for i in range(n) if indeg[i]==0};out=[]
    while S:
        u=S.pop();out.append(u)
        for a,b in E:
            if a==u:
                indeg[b]-=1
                if indeg[b]==0:S.add(b)
    return out if len(out)==n else None
for n in [5,6]:
    assert all(topo(n,arcs(n,[{i for i in range(n) if mask>>i&1}])) is None for mask in range(1<<n))
    evens={i for i in range(1,n) if i%2==0}
    assert topo(n,arcs(n,[evens|{0},evens]))==list(range(n))
    E=set();T=arcs(n)
    for i,j in combinations(range(3*n),2):
        bi,bj=i//3,j//3
        if bi==bj:
            forward=((j-i)==1) != (bi==0)
        else:forward=(bi,bj) in T
        E.add((i,j) if forward else (j,i))
    # Construct inversion sets directly from orthogonal components, then apply sequentially.
    e={0,1};f={1,2};G=[{0,1,2}]+[{i} for i in range(3,n+1)]
    labels=[f,f^e,f]
    for j in range(1,n):
        z=e if j%2==0 else set()
        labels.extend([z^G[j-1],z,z^G[j-1]])
    inv_sets=[{i for i,v in enumerate(labels) if h in v} for h in range(n+1)]
    for S in inv_sets:E={(v,u) if u in S and v in S else (u,v) for u,v in E}
    assert E==set(combinations(range(3*n),2))
    print(n,'base all',1<<n,'inversion subsets fail; two succeed;',n+1,'sequential blow-up inversions succeed', [sorted(S) for S in inv_sets])
