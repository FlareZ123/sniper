"""Literal witness checks and seeded tests of the efficient-isolator constructions."""
from itertools import combinations
import random


def star_edges(k):
    E = []
    for i in range(k):
        c = 10*i
        for p in (c+1,c+4,c+7):
            E.extend(((c,p),(p,p+1),(p,p+2),(p+1,p+2),(p+1,p+2)))
    return E


def expansion(n, E):
    s=n//2
    assert len(E)==3*s
    a0=n+s
    adj=[set() for _ in range(3*n)]
    for i,(u,v) in enumerate(E):
        for w in (u,v,n+i//3):
            adj[a0+i].add(w);adj[w].add(a0+i)
    assert all(len(a)==3 for a in adj)
    return adj


def covers(adj,D):
    return len(set(D).union(*(adj[v] for v in D)))==len(adj)


def obstruction():
    E=star_edges(1); adj=expansion(10,E); n=len(adj)
    masks=[sum(1<<w for w in a|{i}) for i,a in enumerate(adj)]
    full=(1<<n)-1
    iso=[]
    for S in combinations(range(n),5):
        m=0
        for v in S:m|=masks[v]
        rem=full^m
        if all(not (rem&(masks[v]^(1<<v))) for v in range(n) if rem>>v&1):iso.append(S)
    assert iso==[(1,9,11,12,13),(1,11,12,13,14),(9,10,11,12,13),(10,11,12,13,14)]
    for S in iso:
        m=0
        for v in S:m|=masks[v]
        for extra in combinations(sorted(set(range(n))-set(S)),5):
            mm=m
            for v in extra:mm|=masks[v]
            assert mm!=full
    assert covers(adj,{0,3,8,12,16,20,24,27})
    print('All four minimum isolators and all 212520 size-ten extensions PASS')


def maximum_matching(options):
    mt={}
    def aug(i,seen):
        for v in options[i]:
            if v in seen:continue
            seen.add(v)
            if v not in mt or aug(mt[v],seen):mt[v]=i;return True
        return False
    for i in range(len(options)):aug(i,set())
    return {i:v for v,i in mt.items()}


def star_repair(k,E):
    n=10*k;s=5*k;idx={}
    for i,(u,v) in enumerate(E):idx.setdefault(tuple(sorted((u,v))),[]).append(i)
    ports=[10*j+a for j in range(k) for a in (1,4,7)]
    candidates=[[idx[(p,p+1)][0],idx[(p,p+2)][0]] for p in ports]
    mt=maximum_matching([[i//3 for i in row] for row in candidates])
    assert len(mt)>=2*k
    I=[next(i for i in row if i//3==mt[j]) if j in mt else row[0] for j,row in enumerate(candidates)]
    R={v for i in I for v in E[i]};groups={i//3 for i in I}
    D=(set(range(n))-R)|{n+s+i for i in I}|{n+g for g in range(s) if g not in groups}
    assert len(D)<=2*s and covers(expansion(n,E),D)


def random_H(n,rng):
    while True:
        a=list(range(n))*3;rng.shuffle(a);E=list(zip(a[::2],a[1::2]))
        if all(u!=v for u,v in E):return E


def sat_reduction(n,E):
    s=n//2;adj=expansion(n,E);a0=n+s
    M=maximum_matching([sorted(adj[v]) for v in range(a0)])
    assert len(M)==a0
    inv={a-a0:u for u,a in M.items()};pairs=[];free=[]
    for g in range(s):
        e0=M[n+g]-a0;free.append(e0)
        q=[inv[i] for i in range(3*g,3*g+3) if i!=e0]
        assert len(q)==2 and max(q)<n
        pairs.append(q)
    assert sorted(u for pair in pairs for u in pair)==list(range(n))
    feasible=0
    for flags in range(1<<s):
        R={pair[(flags>>g)&1] for g,pair in enumerate(pairs)}
        if any(u in R and v in R for u,v in (E[i] for i in free)):continue
        D=(set(range(n))-R)|{M[u] for u in R}
        assert len(D)==2*s and covers(adj,D);feasible+=1
    return feasible


if __name__=='__main__':
    obstruction();rng=random.Random(6312026)
    for k in range(1,21):
        E=star_edges(k)
        for _ in range(100):rng.shuffle(E);star_repair(k,E)
    print('2000 arbitrary star-group partitions PASS')
    sat=unsat=0
    for s in range(2,10):
        for _ in range(200):
            E=random_H(2*s,rng)
            if sat_reduction(2*s,E):sat+=1
            else:unsat+=1
    print('1600 matching/2-SAT assignment checks PASS; satisfiable',sat,'unsatisfiable',unsat)
