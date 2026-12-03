from itertools import combinations, permutations

def check(n):
    T=list(combinations(range(n),3)); J={t:i for i,t in enumerate(T)}
    Q=list(combinations(range(5),3)); I={t:i for i,t in enumerate(Q)}
    H=[(0,1,2),(0,1,3),(0,1,4),(0,2,3)]
    orb={sum(1<<I[tuple(sorted(p[v] for v in e))] for e in H) for p in permutations(range(5))}
    old5=[tuple(J[tuple(s[i] for i in t)] for t in Q) for s in combinations(range(n),5)]
    S5=[tuple(tuple(s[i] for i in t) for t in Q) for s in combinations(range(n+2),5)]
    roots=0; hosts=0
    for m in range(1<<len(T)):
        if any(sum((m>>j&1)<<i for i,j in enumerate(s)) in orb for s in old5):continue
        hosts+=1
        for a,b,c in permutations(range(n),3):
            X=tuple(sorted((a,b,c))); bit=m>>J[X]&1
            labels=list(range(n))+[a,b]
            def col(t):
                x,y,z=sorted(labels[i] for i in t)
                if x<y<z:return m>>J[x,y,z]&1
                d,w=(x,z) if x==y else (y,x)
                return int(d==a and (not bit or w!=b))
            for s in S5:
                assert sum(col(t)<<i for i,t in enumerate(s)) not in orb
            s=sorted([a,b,c,n,n+1]); mask=sum((col(tuple(s[i] for i in t))^int(tuple(s[i] for i in t)==X))<<j for j,t in enumerate(Q))
            assert mask in orb
            roots+=1
    print(n,hosts,roots,'PASS')
for n in range(3,6):check(n)
