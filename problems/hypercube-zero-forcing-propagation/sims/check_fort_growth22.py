"""Exact base and first doubling checks; Python 3.10+."""
from itertools import combinations

C={6,17,29,30,33,39,40,58,66,75,77,80,108,116,119,123,132,136,139,147,175,178,180,189,197,215,216,222,225,226,238,249}

def inspect(C,n):
    assert len(C)==(1<<n)//n and all(v.bit_count()%2==0 for v in C)
    counts=[0]*(1<<n)
    for v in C:
        for i in range(n):
            counts[v^(1<<i)]+=1
    assert all(counts[v]==2 for v in range(1<<n) if v.bit_count()%2)
    pairs=[(1<<i)^(1<<j) for i,j in combinations(range(n),2)]
    adj={v:{v^p for p in pairs if v^p in C} for v in C}
    assert all(len(W)==n//2 for W in adj.values())
    seen={min(C)}
    q=list(seen)
    for v in q:
        for w in adj[v]-seen:
            seen.add(w)
            q.append(w)
    assert seen==C
    labels={}
    for v in sorted(C):
        for w in sorted(adj[v]):
            if v<w:
                labels.setdefault(v^w,[]).append((v,w))
    seen={0}
    q=[0]
    for i in q:
        for j in range(n):
            if ((1<<i)^(1<<j)) in labels and j not in seen:
                seen.add(j)
                q.append(j)
    assert len(seen)==n
    print("PASS",n,len(C),len(labels))
    return labels

L=inspect(C,8)
v=next(E[0][0] for E in L.values() if len(E)>=2)
D={x|((x^s)<<8) for s in C for x in range(256) if x.bit_count()%2==(s==v)}
inspect(D,16)
