#!/usr/bin/env python3
"""Independent exact census of q25 interval-partner matchings with coverage."""
from itertools import combinations
from collections import Counter
q,c=25,5
U=(1<<q)-1
W=[sum(1<<((i+j)%q) for j in range(c+1)) for i in range(q)]
st=[]
for points in combinations(range(q),c):
    T=sum(1<<i for i in points)
    hits=[(w&T).bit_count() for w in W]
    if all(h in (1,2) for h in hits):
        S=sum(1<<i for i,h in enumerate(hits) if h==2)
        assert S.bit_count()==c
        st.append((S,T))
assert len(st)==630
contains=[sum(1<<k for k,(S,T) in enumerate(st) if S>>i&1) for i in range(q)]
compatible=[[sum(1<<k for k,(S,T) in enumerate(st) if (S>>i&1)==(T>>j&1)) for j in range(q)]for i in range(q)]
counts=Counter();hist=Counter()
def bits(mask):
    while mask:
        v=mask&-mask;yield v.bit_length()-1;mask^=v
def dfs(i,used,active):
    counts['nodes']+=1
    if any(not (active&x) for x in contains):
        counts['pruned']+=1;return
    if i==q:
        counts['leaves']+=1
        supports=[st[k][0]for k in bits(active)]
        remaining=U;sizes=[]
        while remaining:
            x=remaining&-remaining
            while True:
                y=x
                for S in supports:
                    if S&x:y|=S
                if y==x:break
                x=y
            assert x&remaining==x
            remaining^=x;sizes.append(x.bit_count())
        assert len(sizes)>=2
        hist[tuple(sorted(sizes))]+=1
        return
    for j in bits(W[i]&~used):dfs(i+1,used|(1<<j),active&compatible[i][j])
dfs(0,0,(1<<len(st))-1)
print(dict(counts));print(dict(sorted(hist.items())))
assert counts==Counter(nodes=1272615,pruned=565602,leaves=10232)
assert hist==Counter({(5,5,5,5,5):352,(5,5,5,10):3120,(5,10,10):6760})
print('PASS: every surviving matching has disconnected transversal hypergraph')
