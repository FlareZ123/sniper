"""Exact census of small four-port cores (n <= 8).
Ambient boundary stubs are counted in degree and red degree.
Normalize the first terminal's two neighbors to 2,3; the second has
intersection size 0,1,2. Check both hard (C,delta) pairs. No graph library.
"""
from itertools import combinations

def run(k,j):
    n=k+2
    if 4-j>k:return
    uv=range(n)
    outer=[(0,2),(0,3)]+[(1,2+i) for i in range(j)]+[(1,4+i) for i in range(2-j)]
    pairs=list(combinations(range(2,n),2))
    counts=[[0,0,0],[0,0,0]] # eligible, bridgeless, wrong-sign feasible
    for mask in range(1<<len(pairs)):
        edges=outer+[p for i,p in enumerate(pairs) if mask>>i&1]
        adj=[[] for v in uv];d=[1,1]+[0]*k
        for a,b in edges:adj[a].append(b);adj[b].append(a);d[a]+=1;d[b]+=1
        if min(d)<2 or sum(x//2 for x in d)%2:continue
        seen={2};q=[2]
        for a in q:
            for b in adj[a]:
                if b>=2 and b not in seen:seen.add(b);q.append(b)
        if len(seen)!=k:continue
        color=[None]*n;comp=[None]*n;C=0;ok=True
        for a in uv:
            if color[a] is not None:continue
            color[a]=0;comp[a]=a;q=[a]
            for b in q:
                for c in adj[b]:
                    if (d[b]^d[c])&1:continue
                    if color[c] is None:color[c]=1-color[b];comp[c]=a;q.append(c)
                    elif color[c]==color[b]:ok=False
            if len(q)%2:ok=False
            C^=sum(color[x] for x in q)%2
        if not ok or comp[0]!=comp[1] or color[0]^color[1] != 1-C:continue
        counts[C][0]+=1
        if any(sum(((s>>a)^(s>>b))&1 for a,b in edges+[(0,1)])<2 for s in range(1,(1<<n)-1,2)):continue
        counts[C][1]+=1
        for z in range(1<<len(edges)):
            w=d.copy();w[1]+=2*(1-C)
            for i,(a,b) in enumerate(edges):
                if z>>i&1:w[a]+=2;w[b]+=2
            if all((w[a]-w[b])%8 for a,b in edges):
                counts[C][2]+=1;break
        else:raise AssertionError((k,j,C,mask,edges))
    print(k,j,counts,flush=True)
    return counts

if __name__=='__main__':
    totals=[[0]*3 for _ in range(2)]
    for k in (2,4,6):
        for j in range(3):
            c=run(k,j)
            if c:
                for i in range(2):
                    for l in range(3):totals[i][l]+=c[i][l]
    print('TOTAL',totals)
    assert totals==[[688,688,688],[1119,1095,1095]]
