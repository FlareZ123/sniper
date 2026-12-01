from collections import defaultdict, deque, Counter
from itertools import combinations
from random import Random
from math import comb

stats=Counter()
def pairs(a): return combinations(a,2)
def metric(adj):
    n=len(adj); d=[]
    for i in range(n):
        ds=[n+1]*n; ds[i]=0; q=deque([i])
        while q:
            x=q.popleft()
            for y in adj[x]:
                if ds[y]>n:
                    ds[y]=ds[x]+1; q.append(y)
        if max(ds)>n: return None
        d.append(ds)
    return d

def cuts(adj):
    n=len(adj); out=set()
    for x in range(n):
        root=next(i for i in range(n) if i!=x); seen={root,x}; q=[root]
        for v in q:
            for u in adj[v]-seen: seen.add(u); q.append(u)
        if len(seen)!=n: out.add(x)
    return out

def check(adj,side,d,T,C,rng):
    n=len(adj); T=set(T)
    if any(adj[t]&T for t in T) or not T: return
    R=set(range(n))-T
    prof={t:frozenset(adj[t]) for t in T}
    cnt=Counter(prof.values()); Q=sorted(t for t in T-C if cnt[prof[t]]==1)
    M=sorted(t for t in T if cnt[prof[t]]>1)
    def line(x,y):
        a=d[x][y]
        return frozenset(z for z in range(n) if d[x][z]+d[y][z]==a or abs(d[x][z]-d[y][z])==a)
    alltt={p:line(*p) for p in pairs(sorted(T))}
    E=lambda U:{(x,y) for x,y in pairs(sorted(U)) if prof[x]&prof[y] and not (prof[x]<=prof[y] or prof[y]<=prof[x])}
    Eall=E(Q); Elines={alltt[e] for e in Eall}
    assert len(Elines)==len(Eall)
    assert len(T&C)<=len(R)-1
    dup=[alltt[p] for p in pairs(M)]; assert len(set(dup))==len(dup)
    assert not set(dup)&Elines
    stats['marked_cases']+=1
    if max(map(max,d))>5: return
    side_lines=[]
    for b in (0,1):
        U=[x for x in Q if side[x]==b]; edges=E(U); lines2={alltt[e] for e in edges}; e=len(edges)
        allP={p for p in pairs(U) if not prof[p[0]]&prof[p[1]]}
        fs=[U,[x for x in U if rng.randrange(2)]]
        for F in fs:
            F=set(F); EF=E(F); P={p for p in allP if set(p)<=F}; groups=defaultdict(list)
            for p in P:
                assert d[p[0]][p[1]]==4
                groups[alltt[p]].append(p)
            deg=Counter(v for p in EF for v in p); used=Counter()
            for L,ps in groups.items():
                assert not any(side[t]!=b for t in L&T)
                if len(ps)>1:
                    assert L not in lines2
                    stats['multiple_lines']+=1
                for (x,y),(z,w) in pairs(ps):
                    assert len({x,y,z,w})==4
                    assert prof[x]|prof[y]==prof[z]|prof[w]
                    for u,v in [(x,z),(x,w),(y,z),(y,w)]:
                        edge=tuple(sorted((u,v)))
                        assert edge in EF; used[edge]+=1
                    stats['collision_pairs']+=1
            assert all(v<=min(deg[x],deg[y]) for (x,y),v in used.items())
            assert sum(used.values())==4*sum(comb(len(ps),2) for ps in groups.values())
            den2=2*len(P)+len(EF)*max(deg.values(),default=0)
            assert (len(lines2|set(groups))-e)*den2>=2*max(0,len(P)-e)**2
            stats['finite_inequalities']+=1
        side_lines.append(lines2|{alltt[p] for p in allP})
    assert not side_lines[0]&side_lines[1]
    stats['diameter5_cases']+=1

def main():
    rng=Random(20261201)
    for a in range(1,4):
        for b in range(a,8-a):
            if a*b>12: continue
            n=a+b; side=[0]*a+[1]*b
            for bits in range(1,1<<(a*b)):
                adj=[set() for _ in range(n)]
                for i in range(a):
                    for j in range(b):
                        if bits>>(i*b+j)&1: adj[i].add(a+j); adj[a+j].add(i)
                d=metric(adj)
                if d is None: continue
                C=cuts(adj); stats['connected_bases']+=1
                for mask in range(1,1<<n):
                    T={i for i in range(n) if mask>>i&1}
                    check(adj,side,d,T,C,rng)
    for _ in range(1200):
        a=rng.randrange(3,10); b=rng.randrange(3,14); n=a+b; side=[0]*a+[1]*b
        adj=[set() for _ in range(n)]; p=rng.choice([.2,.35,.5,.75])
        for i in range(a):
            for j in range(a,n):
                if rng.random()<p: adj[i].add(j); adj[j].add(i)
        d=metric(adj)
        if d is None: continue
        C=cuts(adj); stats['random_bases']+=1
        T=set(range(a)) if rng.randrange(3)==0 else set(range(a,n)) if rng.randrange(2) else set()
        if not T:
            order=list(range(n)); rng.shuffle(order)
            for t in order:
                if not adj[t]&T and rng.randrange(4): T.add(t)
        check(adj,side,d,T,C,rng)
    for k in (2,3,4):
        prof=list(combinations(range(2*k),k)); a=2*k; n=a+len(prof)
        adj=[set() for _ in range(n)]
        for i,A in enumerate(prof,a):
            for r in A: adj[i].add(r); adj[r].add(i)
        d=metric(adj); assert d is not None
        check(adj,[0]*a+[1]*len(prof),d,set(range(a,n)),cuts(adj),rng)
        stats['complement_fixtures']+=1
    print(dict(stats))
if __name__=='__main__': main()
