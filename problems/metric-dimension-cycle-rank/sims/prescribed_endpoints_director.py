from itertools import product, combinations
from collections import deque
import random


def check(paths, h, extra):
    n=len(h); E=set(extra); S=set(); f=t=0; base=set()
    for p in paths:
        S.update((p[0],p[-1])); base.update((p[0],p[-1]))
        prev=None
        for i,(u,v) in enumerate(zip(p,p[1:])):
            E.add(tuple(sorted((u,v))))
            a=h[v]-h[u]
            assert a in (-1,0,1)
            if a==0:
                S.add(v); f+=1
            if prev is not None and a*prev==-1:
                S.add(u); t+=1
            prev=a
    assert len(S)<=len(base)+f+t
    adj=[[] for _ in h]
    for u,v in E:
        adj[u].append(v);adj[v].append(u)
    def dist(s):
        d=[-1]*n;d[s]=0;Q=deque([s])
        while Q:
            u=Q.popleft()
            for v in adj[u]:
                if d[v]<0:d[v]=d[u]+1;Q.append(v)
        return d
    S=sorted(S); D=[dist(s) for s in S]
    if -1 in D[0]:return False
    codes=[tuple(d[x]-D[0][x] for d in D) for x in range(n)]
    assert len(set(codes))==n, (paths,h,extra,S,codes)
    for x in range(n):
        lo=max(h[s]-d[x] for s,d in zip(S,D)); hi=min(h[s]+d[x] for s,d in zip(S,D))
        assert lo<=h[x]<=hi and hi-lo<=1, (paths,h,extra,S,x,lo,hi)
        if n>1:
            assert any(D[i][x]+D[j][x]<=D[i][S[j]]+1 for i,j in combinations(range(len(S)),2))
    if len(paths)==1:
        p=paths[0]; a,b=p[0],p[-1]; M={a}
        for i,(u,v) in enumerate(zip(p,p[1:])):
            if h[u]==h[v]: M.add(v)
            if i and (h[u]-h[p[i-1]])*(h[v]-h[u])==-1: M.add(u)
        last=max(M)
        if b not in M and last>a and h[last-1]==h[last]:
            M.remove(last); M.add(last-1)
        assert len(M)<=1+f+t
        M=sorted(M); D=[dist(s) for s in M]
        codes=[tuple(d[x] for d in D) for x in range(n)]
        assert len(set(codes))==n, ('weak',paths,h,extra,M,codes)
        for x in range(n):
            diffs=[d[x]-d[b] for d in D]
            assert not (min(diffs)==max(diffs)>0), ('unsafe',paths,h,extra,M,x,diffs)
    return True


def exhaustive(nmax=7):
    connected=0; total=0
    for n in range(1,nmax+1):
        for inc in product((-1,0,1), repeat=n-1):
            h=[0]
            for a in inc:h.append(h[-1]+a)
            candidates=[(i,j) for i in range(n) for j in range(i+2,n) if h[i]==h[j]]
            for mask in range(1<<len(candidates)):
                extra=[e for i,e in enumerate(candidates) if mask>>i&1]
                connected+=check([list(range(n))],h,extra);total+=1
    return total,connected


def randomized(trials=20000, seed=12142026):
    rng=random.Random(seed);passed=0
    for _ in range(trials):
        n=rng.randrange(2,55); k=rng.randrange(1,min(9,n)+1)
        cut=[0]+sorted(rng.sample(range(1,n),k-1))+[n]
        P=[list(range(a,b)) for a,b in zip(cut,cut[1:])];h=[0]*n
        for p in P:
            h[p[0]]=rng.randrange(-3,4)
            for u,v in zip(p,p[1:]):h[v]=h[u]+rng.randrange(-1,2)
        f={tuple(sorted((u,v))) for p in P for u,v in zip(p,p[1:])}
        p=rng.choice((.1,.25,.5,.75,1.0)); extra=[(u,v) for u in range(n) for v in range(u+1,n) if (u,v) not in f and h[u]==h[v] and rng.random()<p]
        passed+=check(P,h,extra)
    return trials,passed

if __name__=='__main__':
    print('exhaustive single path',exhaustive())
    print('random disjoint paths',randomized())
