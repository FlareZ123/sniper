"""Exact constructive rank-two exchange bound; distinct occurrence tokens."""
from itertools import permutations
from collections import Counter
import random


def sort_pairs(X,Y,C,stats=None):
    X=[set(p) for p in X]; Y=[set(p) for p in Y]; n=len(X)
    assert len(Y)==n and all(len(p)==2 and len({C[x] for x in p})==2 for p in X+Y)
    pos={x:i for i,p in enumerate(X) for x in p}; dest={x:i for i,p in enumerate(Y) for x in p}
    assert len(pos)==len(dest)==2*n and pos.keys()==dest.keys()
    steps=[]; live=set(range(n)); stats=Counter() if stats is None else stats
    def other(i,x): return next(iter(X[i]-{x}))
    def legal(i,x,j,y): return i!=j and C[other(i,x)]!=C[y] and C[other(j,y)]!=C[x]
    def swap(i,x,j,y):
        assert i in live and j in live and x in X[i] and y in X[j] and legal(i,x,j,y)
        X[i].remove(x);X[j].remove(y);X[i].add(y);X[j].add(x)
        pos[x]=j;pos[y]=i;steps.append((i,x,j,y))
    def fix_shared(i):
        a=next(iter(X[i]&Y[i]));d=other(i,a); b=next(iter(Y[i]-{a}));j=pos[b]
        if legal(i,d,j,b):swap(i,d,j,b);return
        K=C[d];h=next(h for h in sorted(live) if all(C[x]!=K for x in X[h]))
        w=next(w for w in X[h] if C[w]!=C[a]);swap(i,d,h,w);swap(i,w,j,b)
    def easy_plan(i):
        for a,b in permutations(sorted(Y[i])):
            j=pos[a]
            for x in sorted(X[i]):
                if not legal(i,x,j,a):continue
                z=other(i,x);h=pos[b]
                # After the first swap, b's partner changes iff both targets
                # originally lie in the same donor row.
                partner=x if h==j else other(h,b)
                if C[partner]!=C[z]:return (x,j,a,z,h,b)
        return None
    while live:
        i=next((i for i in sorted(live) if X[i]==Y[i]),None)
        if i is not None:live.remove(i);stats['already']+=1;continue
        i=next((i for i in sorted(live) if X[i]&Y[i]),None)
        if i is not None:
            fix_shared(i);assert X[i]==Y[i];live.remove(i);stats['shared']+=1;continue
        found=False
        for i in sorted(live):
            plan=easy_plan(i)
            if plan is not None:
                x,j,a,z,h,b=plan;swap(i,x,j,a);swap(i,z,h,b)
                assert X[i]==Y[i];live.remove(i);stats['easy']+=1;found=True;break
        if found:continue
        # All rows are disjoint from their targets and obstructed.
        K={i:C[other(pos[a],a)] for i in live for a in Y[i]}
        assert all({C[other(pos[a],a)] for a in Y[i]}=={K[i]} and K[i] in {C[x] for x in X[i]} and all(C[a]!=K[i] for a in Y[i]) for i in live)
        u={i:next(x for x in X[i] if C[x]==K[i]) for i in live}
        v={i:other(i,u[i]) for i in live};L={i:C[v[i]] for i in live}
        i=next((i for i in sorted(live) if K[i] not in {C[x] for x in X[dest[u[i]]]}),None)
        if i is not None:
            h=dest[u[i]];assert K[h]==L[i]
            a=next(a for a in Y[i] if C[a]!=L[i]);b=next(iter(Y[i]-{a}));j=pos[a];j2=pos[b]
            swap(i,v[i],j,a);swap(i,u[i],h,u[h]);swap(i,u[h],j2,b)
            t=next(iter(Y[h]-{u[i]}));swap(h,v[h],pos[t],t)
            assert X[i]==Y[i] and X[h]==Y[h];live.remove(i);live.remove(h);stats['hard_double']+=1;continue
        # Special all-hard case: f,g are permutations. First sort v within
        # each bad-color class; then u within each alternating color-pair orbit.
        f={i:dest[v[i]] for i in live};g={i:dest[u[i]] for i in live}
        assert set(f.values())==set(g.values())==live
        assert all(K[f[i]]==K[i] and K[g[i]]==L[i] and L[g[i]]==K[i] for i in live)
        for tokens,perm in ((v,f),(u,g)):
            goal={perm[i]:tokens[i] for i in live};current={i:tokens[i] for i in live}
            for i in sorted(live):
                a=goal[i]
                if current[i]!=a:
                    j=pos[a];b=current[i];swap(i,b,j,a);current[i]=a;current[j]=b
        assert all(X[i]==Y[i] for i in live);stats['hard_permutations']+=1;live.clear()
    assert X==Y and len(steps)<=2*max(0,n-1), (X,Y,steps)
    return steps


def partitions(n,m):
    if n==0:yield ();return
    for a in range(min(n,m),0,-1):
        for p in partitions(n-a,a):yield (a,)+p


def matchings(tokens,C):
    if not tokens:yield ();return
    a=tokens[0]
    for b in tokens[1:]:
        if C[a]==C[b]:continue
        for m in matchings(tuple(c for c in tokens if c not in (a,b)),C):yield ((a,b),)+m


def run():
    stats=Counter();total=0
    for k in range(1,5):
        count=0
        for p in partitions(2*k,k):
            C=tuple(i for i,a in enumerate(p) for _ in range(a));seen=set();M=list(matchings(tuple(range(2*k)),C))
            for X in M:
                sig=tuple(sorted(tuple(sorted(C[a] for a in edge)) for edge in X))
                if sig in seen:continue
                seen.add(sig)
                for Y0 in M:
                    for Y in permutations(Y0):sort_pairs(X,Y,C,stats);count+=1
        total+=count;print('exhaustive',k,count,flush=True)
    rng=random.Random(24333)
    for k in range(2,61):
        for _ in range(100):
            # Random balanced 2k-token color profiles by starting with valid pairs.
            q=rng.randrange(2,9);C=[]
            for i in range(k):C.extend(rng.sample(range(q),2))
            X=tuple((2*i,2*i+1) for i in range(k));Y=[list(x) for x in X]
            for _ in range(10*k):
                i,j=rng.sample(range(k),2);p,r=rng.randrange(2),rng.randrange(2)
                if C[Y[i][1-p]]!=C[Y[j][r]] and C[Y[j][1-r]]!=C[Y[i][p]]:Y[i][p],Y[j][r]=Y[j][r],Y[i][p]
            sort_pairs(X,Y,C,stats)
    # Explicit all-hard instances with all six ordered color types.
    for rep in (1,2,3,4):
        types=[(a,b) for a in range(3) for b in range(3) if a!=b for _ in range(rep)]
        k=len(types);C=tuple(c for t in types for c in t);X=tuple((2*i,2*i+1) for i in range(k))
        for _ in range(100):
            Y=[[] for _ in range(k)]
            for K in range(3):
                rows=[i for i,(a,b) in enumerate(types) if a==K]
                for L in range(3):
                    if L==K:continue
                    pool=[x for x in range(2*k) if C[x]==L and C[x^1]==K]
                    while True:
                        rng.shuffle(pool)
                        if all(x//2!=i for i,x in zip(rows,pool)):break
                    for i,x in zip(rows,pool):Y[i].append(x)
            sort_pairs(X,Y,C,stats)
    assert stats['hard_double'] and stats['hard_permutations']
    print('PASS',total,'exhaustive pairs;',5900,'random;',400,'all-hard;',dict(stats),flush=True)

if __name__=='__main__':run()
