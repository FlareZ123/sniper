from itertools import combinations
from random import Random

def construct(labels, edges):
    n=len(labels)
    palette=sorted({labels[u]+labels[v] for u,v in edges})
    s=len(palette); m=(s+1)//2
    if not s: return labels[:], [], []
    groups={a:i//2 for i,a in enumerate(palette)}
    P=[[] for _ in range(m)]
    for u,v in combinations(range(n),2):
        a=labels[u]+labels[v]
        if a in groups: P[groups[a]].append((u,v))
    h=[0]*n
    for j in range(m):
        adj=[[] for _ in range(n)]
        for u,v in P[j]:
            c=(h[u]+h[v])>>j
            assert c in (0,1)
            b=int((u,v) in edges)^c
            adj[u].append((v,b));adj[v].append((u,b))
        bit=[-1]*n
        for root in range(n):
            if bit[root]!=-1: continue
            bit[root]=0; q=[root]
            for u in q:
                for v,b in adj[u]:
                    if bit[v]==-1:bit[v]=bit[u]^b;q.append(v)
                    else:assert bit[v]==bit[u]^b
        h=[x+(y<<j) for x,y in zip(h,bit)]
        for u,v in P[j]:
            assert bool((h[u]+h[v])&(1<<j))==((u,v) in edges)
    M=2<<m
    F=[M*x+y for x,y in zip(labels,h)]
    T={F[u]+F[v] for u,v in edges}
    assert len(set(F))==n
    assert len(T)<=s*((1<<m)-1)
    for u,v in combinations(range(n),2):
        assert ((F[u]+F[v] in T)==((u,v) in edges))
        a=labels[u]+labels[v]
        if a in groups:
            j=groups[a]
            assert bool((h[u]+h[v])&(1<<j))==((u,v) in edges)
    W=max(F)-min(F); C=2*W+1
    pos=[x-min(F)+C for x in F]
    t={pos[u]+pos[v] for u,v in edges}
    all_labels=pos+sorted(t)
    S=set(all_labels)
    assert len(S)==len(all_labels)
    for u,v in combinations(range(len(all_labels)),2):
        assert ((all_labels[u]+all_labels[v] in S)==((u,v) in edges))
    return F,h,T

count=0
for n in range(1,6):
    pairs=list(combinations(range(n),2))
    for mask in range(1<<len(pairs)):
        construct(list(range(-n//2,n-n//2)),{e for i,e in enumerate(pairs) if (mask>>i)&1});count+=1
rng=Random(20261202)
for _ in range(6000):
    n=rng.randrange(2,20); labels=rng.sample(range(-24,25),n)
    palette=rng.sample(range(-12,13),rng.randrange(1,12))
    edges={e for e in combinations(range(n),2) if sum(labels[i] for i in e) in palette and rng.randrange(3)}
    construct(labels,edges);count+=1
print('PASS paired carry construction',count)
count=0
for s in range(2,22):
    for N in range(s,s+10):
        E={(i,N+j) for i in range(N) for j in range(N) if 0<=i-j<s}
        assert len(E)==s*N-s*(s-1)//2
        assert all((i,N+i) in E for i in range(N))
        assert all((i+1,N+i) in E for i in range(N-1))
        assert all((s-1,N+j) in E for j in range(s))
        assert max(sum(v in e for e in E) for v in range(2*N))==s
        count+=1
print('PASS host counts',count)
