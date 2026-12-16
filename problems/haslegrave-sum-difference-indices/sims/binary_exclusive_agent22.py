from itertools import combinations
from random import Random

def check(labels, edges):
    n=len(labels)
    palette=sorted({labels[u]+labels[v] for u,v in edges})
    s=len(palette)
    if not s: return
    ranks={a:i for i,a in enumerate(palette)}
    h=[0]*n
    for u,v in edges:
        i=ranks[labels[u]+labels[v]]
        x=u if labels[u]<labels[v] else v
        h[x] |= 1<<i
    M=2<<s
    F=[M*x+y for x,y in zip(labels,h)]
    assert len(set(F))==n
    T={F[u]+F[v] for u,v in edges}
    assert len(T)<=(s-1)*(1<<s)+1
    for u,v in combinations(range(n),2):
        assert ((F[u]+F[v] in T)==((u,v) in edges))
        a=labels[u]+labels[v]
        if a in ranks:
            i=ranks[a]
            assert bool((h[u]+h[v])&(1<<i))==((u,v) in edges)
    W=max(F)-min(F); C=2*W+1
    pos=[x-min(F)+C for x in F]
    t={pos[u]+pos[v] for u,v in edges}
    all_labels=pos+sorted(t)
    assert len(set(all_labels))==len(all_labels)
    S=set(all_labels)
    for u,v in combinations(range(len(all_labels)),2):
        assert ((all_labels[u]+all_labels[v] in S)==((u,v) in edges))

count=0
for n in range(1,6):
    pairs=list(combinations(range(n),2))
    for mask in range(1<<len(pairs)):
        check(list(range(-n//2,n-n//2)),{e for i,e in enumerate(pairs) if (mask>>i)&1})
        count+=1
rng=Random(20261202)
for _ in range(4000):
    n=rng.randrange(2,18)
    labels=rng.sample(range(-24,25),n)
    palette=rng.sample(range(-12,13),rng.randrange(1,9))
    edges={e for e in combinations(range(n),2) if sum(labels[i] for i in e) in palette and rng.randrange(3)}
    check(labels,edges); count+=1
print(f'PASS {count} cases')
