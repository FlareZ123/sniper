#!/usr/bin/env python3
"""A143 triangular free-pivot cycle routing for arbitrary matroid rows.
Each oracle is a matroid-basis predicate of fixed rank on the common labels.
None denotes an unconstrained row of its initial size.
Stops when all free rows agree with target. If at most one constrained row
remains, compatibility forces complete agreement.
"""
import argparse
import collections
import itertools
import random

def route(X,Y,oracles):
    X=[set(x) for x in X];Y=[set(y) for y in Y]
    n=len(X);sizes=list(map(len,X));moves=[];cycles=0;max_visits=0
    free=[i for i in range(n) if oracles[i] is None]
    assert free and len(Y)==len(oracles)==n
    def legal(i,b):
        return len(b)==sizes[i] and (oracles[i] is None or oracles[i](b))
    assert all(legal(i,X[i]) and legal(i,Y[i]) for i in range(n))
    assert collections.Counter(e for a in X for e in a)==collections.Counter(e for a in Y for e in a)
    def W():return sum(len(a-b) for a,b in zip(X,Y))
    W0=W();p=max(free,key=lambda i:len(X[i]-Y[i]));D=len(X[p]-Y[p])
    while any(X[i]!=Y[i] for i in free):
        if X[p]==Y[p]:p=next(i for i in free if X[i]!=Y[i])
        arcs=[];adj=collections.defaultdict(list)
        for i in range(n):
            for a in sorted(X[i]-Y[i]):
                for b in sorted(Y[i]-X[i]):
                    if legal(i,(X[i]-{a})|{b}):
                        adj[a].append(len(arcs));arcs.append((a,b,i))
        best=None
        for j,(a,b,i) in enumerate(arcs):
            if i!=p:continue
            q=collections.deque([b]);prev={b:None}
            while q and a not in prev:
                u=q.popleft()
                for z in adj[u]:
                    v=arcs[z][1]
                    if v not in prev:prev[v]=z;q.append(v)
            if a not in prev:continue
            path=[];v=a
            while v!=b:
                z=prev[v];path.append(z);v=arcs[z][0]
            cand=[j]+path[::-1]
            if best is None or len(cand)<len(best):best=cand
        assert best is not None
        A=[arcs[j][0] for j in best];R=[arcs[j][2] for j in best];m=len(A)
        assert len(set(A))==m and R[0]==p and R.count(p)==1
        assert all(arcs[z][1]==A[(j+1)%m] for j,z in enumerate(best))
        # Diagnostic replay of triangular circuit implication on all subsets.
        for i in set(R):
            js=[j for j in range(m) if R[j]==i]
            max_visits=max(max_visits,len(js))
            if i==p:continue
            for u,v in itertools.combinations(js,2):
                assert not legal(i,(X[i]-{A[u]})|{A[(v+1)%m]})
            for z in range(1,len(js)+1):
                for I in itertools.combinations(js,z):
                    assert legal(i,(X[i]-{A[j] for j in I})|{A[(j+1)%m] for j in I})
        # At operation j, pivot sends A[j+1] and receives A[j].
        pre=[[] for _ in range(m)];deg=[0]*m
        for j in range(2,m):
            u,v=(j-1,j) if A[j] in X[p] else (j,j-1)
            pre[u].append(v);deg[v]+=1
        q=collections.deque(j for j in range(1,m) if not deg[j]);order=[]
        while q:
            j=q.popleft();order.append(j)
            for v in pre[j]:
                deg[v]-=1
                if not deg[v]:q.append(v)
        assert len(order)==m-1
        old=W()
        for j in order:
            i=R[j];a=A[j];b=A[(j+1)%m]
            assert a in X[i]-X[p] and b in X[p]-X[i]
            X[i]=(X[i]-{a})|{b};X[p]=(X[p]-{b})|{a}
            assert legal(i,X[i]) and legal(p,X[p])
            moves.append((i,a,p,b))
        assert W()==old-m
        cycles+=1
    assert len(moves)==W0-W()-cycles and cycles>=D
    if len(free)>=n-1:assert X==Y
    return X,moves,cycles,max_visits

def forced(m):
    # Unique directed cycle has m visits to one constrained partition basis.
    X=[set(range(m))]+[{m+i} for i in range(m)]
    Y=[set(range(m,2*m))]+[{(i+1)%m} for i in range(m)]
    def basis(b):return len(b)==m and len({x%m for x in b})==m
    out,moves,c,vis=route(X,Y,[basis]+[None]*m)
    assert out==Y and c==1 and vis==m and len(moves)==2*m-1

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--trials',type=int,default=3000);ap.add_argument('--seed',type=int,default=1431216)
    args=ap.parse_args();rng=random.Random(args.seed)
    for m in range(2,11):forced(m)
    stats=collections.Counter()
    for _ in range(args.trials):
        n=rng.randrange(2,12);E=list(range(rng.randrange(8,21)))
        oracles=[];X=[]
        for i in range(n):
            r=rng.randrange(1,min(6,len(E))+1)
            if i==0 or rng.random()<0.45:
                oracles.append(None);X.append(set(rng.sample(E,r)))
            else:
                colors=[e%r for e in E];rng.shuffle(colors)
                groups=[[e for e in E if colors[e]==c] for c in range(r)]
                X.append({rng.choice(g) for g in groups})
                oracles.append(lambda b,colors=colors,r=r:len(b)==r and len({colors[e] for e in b})==r)
        Y=[a.copy() for a in X]
        for _ in range(12*n):
            i,j=rng.sample(range(n),2)
            if not (Y[i]-Y[j] and Y[j]-Y[i]):continue
            a=rng.choice(sorted(Y[i]-Y[j]));b=rng.choice(sorted(Y[j]-Y[i]))
            A=(Y[i]-{a})|{b};B=(Y[j]-{b})|{a}
            if (oracles[i] is None or oracles[i](A)) and (oracles[j] is None or oracles[j](B)):
                Y[i]=A;Y[j]=B
        Z,moves,c,vis=route(X,Y,oracles)
        stats['cases']+=1;stats['cycles']+=c;stats['moves']+=len(moves)
        stats['complete']+=int(Z==Y);stats['max_visits']=max(stats['max_visits'],vis)
    print("PASS 9 forced multi-visit fixtures, maximum 10 visits;",dict(sorted(stats.items())))

if __name__=='__main__':main()
