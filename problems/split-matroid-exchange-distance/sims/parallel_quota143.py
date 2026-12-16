#!/usr/bin/env python3
"""Sharp misaligned one-hole parallel-block routing, arbitrary rank.
Uses one or two vacancy moves within the rank-one permutation budget.
"""
import argparse,collections,random,itertools
from triangular_free_pivot143 import route as triangular

def route(X,Y,P,valid):
    X=[set(x) for x in X];Y=[set(y) for y in Y];P=set(P)
    k=len(X);r=len(X[0]);t=r-1
    assert all(valid(x) for x in X+Y)
    assert collections.Counter(e for x in X for e in x)==collections.Counter(e for y in Y for e in y)
    i=next(i for i,x in enumerate(X) if not x&P)
    j=next(i for i,y in enumerate(Y) if not y&P)
    assert sum(not x&P for x in X)==sum(not y&P for y in Y)==1
    moves=[];stats=collections.Counter()
    def sym(i,X):return next(iter(X[i]&P),None)
    def swap(i,a,j,b):
        assert a in X[i]-X[j] and b in X[j]-X[i] and i!=j
        X[i]=X[i]-{a}|{b};X[j]=X[j]-{b}|{a}
        assert valid(X[i]) and valid(X[j])
        moves.append((i,a,j,b))
    def vacancy(i,j,b=None):
        assert sym(i,X) is None and sym(j,X) is not None
        h=sym(j,X)
        if b is None:
            b=next(a for a in sorted(X[i]-X[j]) if valid(X[j]-{h}|{a}))
        swap(i,b,j,h)
    # Choose any bijection of equal actual P labels and the vacancy.
    buckets=collections.defaultdict(list)
    for u in range(k):buckets[sym(u,Y)].append(u)
    perm=[buckets[sym(u,X)].pop() for u in range(k)]
    def cycles(p):
        seen=set();c=0
        for u in range(k):
            if u in seen:continue
            c+=1
            while u not in seen:seen.add(u);u=p[u]
        return c
    ncyc=cycles(perm);Pbudget=k-ncyc
    def movevac(i,j,b=None):
        old=cycles(perm);vacancy(i,j,b);perm[i],perm[j]=perm[j],perm[i]
        assert cycles(perm)==old+1
    def finishP():
        assert sym(j,X) is None
        for u in range(k):
            while perm[u]!=u:
                w=perm[u];a,b=sym(u,X),sym(w,X)
                assert a is not None and b is not None
                if a!=b:swap(u,a,w,b)
                perm[u],perm[w]=perm[w],perm[u]
        assert all(sym(u,X)==sym(u,Y) for u in range(k))
    def outside():return [x-P for x in X]
    OY=[y-P for y in Y]
    def W():return sum(len(a-b) for a,b in zip(outside(),OY))
    def finishO():
        assert sym(j,X) is None
        oracles=[None]*k;oracles[j]=valid
        _,ms,_,_=triangular(outside(),OY,oracles)
        for u,a,w,b in ms:swap(u,a,w,b)
    if i==j:
        finishP();finishO()
    elif ncyc>=2:
        movevac(i,j);finishP();finishO()
        stats['easy_permutation']+=1
    else:
        stats['single_cycle']+=1
        # The target vacancy row is still free. Correct its t outsiders
        # via shortest legal cycles through it, allowing other row sizes
        # to differ at the two vacancy indices.
        O0=W();T0=t*k+1-O0;g0=len((X[j]-P)&OY[j]);c=0
        while (X[j]-P)-OY[j]:
            A=outside();arcs=[];adj=collections.defaultdict(list)
            for u in range(k):
                for a in sorted(A[u]-OY[u]):
                    for b in sorted(OY[u]-A[u]):
                        if u!=i or valid(A[u]-{a}|{b}):
                            adj[a].append(len(arcs));arcs.append((a,b,u))
            best=None
            for z,(a,b,u) in enumerate(arcs):
                if u!=j:continue
                qu=collections.deque([b]);prev={b:None}
                while qu and a not in prev:
                    x=qu.popleft()
                    for w in adj[x]:
                        y=arcs[w][1]
                        if y not in prev:prev[y]=w;qu.append(y)
                if a in prev:
                    path=[];x=a
                    while x!=b:w=prev[x];path.append(w);x=arcs[w][0]
                    C=[arcs[z]]+[arcs[w] for w in reversed(path)]
                    if best is None or len(C)<len(best):best=C
            assert best is not None
            L=[a for a,b,u in best];R=[u for a,b,u in best];m=len(L)
            assert R[0]==j and R.count(j)==1 and len(set(L))==m
            pre=[[] for _ in range(m)];deg=[0]*m
            for z in range(2,m):
                a,b=(z-1,z) if L[z] in X[j] else (z,z-1)
                pre[a].append(b);deg[b]+=1
            qu=collections.deque(z for z in range(1,m) if not deg[z]);order=[]
            while qu:
                z=qu.popleft();order.append(z)
                for w in pre[z]:
                    deg[w]-=1
                    if not deg[w]:qu.append(w)
            assert len(order)==m-1
            old=W()
            for z in order:swap(R[z],L[z],j,L[(z+1)%m])
            assert W()==old-m
            c+=1
        assert c==t-g0 and T0+c>=t
        Wrem=W();Z=X[j]-P;assert Z<OY[j]
        b=next(iter(OY[j]-Z))
        before=len(moves)
        if b in X[i]:
            movevac(i,j,b);stats['direct']+=1
        else:
            p=next(u for u in range(k) if b in X[u]-OY[u])
            assert p not in (i,j)
            movevac(i,p);movevac(p,j,b);stats['two_moves']+=1
        used=len(moves)-before
        assert (X[j]-P)==OY[j] and W()<=Wrem
        before=len(moves);finishP()
        assert len(moves)-before+used<=Pbudget
        before=len(moves);finishO()
        assert len(moves)-before<=max(0,Wrem-1)
        stats['settling_cycles']+=c
    assert X==Y and len(moves)<=r*(k-1)
    return moves,stats

def instance(rng,r,k,full=False,distinct=False):
    P=set(range(k-1 if distinct else rng.randint(1,k-1)))
    no=(r-1)*k+1 if full else rng.randint(r+1,r+6)
    O=set(range(len(P),len(P)+no))
    lines=[]
    for _ in range(rng.randrange(1,16)):
        H=set(rng.sample(sorted(O),rng.randint(r,min(no,r+3))))
        if all(len(H&J)<=r-2 for J in lines):lines.append(H)
    def valid(B):
        return len(B)==r and len(B&P)<=1 and (bool(B&P) or not any(B<=H for H in lines))
    if full:
        oo=rng.sample(sorted(O),no);pp=[rng.choice(sorted(P)) for _ in range(k-1)] if not distinct else sorted(P)
        X=[set(oo[:r])];z=r
        for h in pp:X.append({h}|set(oo[z:z+r-1]));z+=r-1
        if not valid(X[0]):return
        j=rng.randrange(1,k)
        for _ in range(100):
            rng.shuffle(oo);rng.shuffle(pp);Y=[];z=w=0
            for i in range(k):
                if i==j:B=set(oo[z:z+r]);z+=r
                else:B={pp[w]}|set(oo[z:z+r-1]);z+=r-1;w+=1
                if not valid(B) or B&X[i]:break
                Y.append(B)
            if len(Y)==k:return X,Y,P,valid
        return
    for _ in range(100):
        B=set(rng.sample(sorted(O),r))
        if valid(B):break
    else:return
    X=[B]+[{rng.choice(sorted(P))}|set(rng.sample(sorted(O),r-1)) for _ in range(k-1)]
    Y=[x.copy() for x in X]
    for _ in range(20*k):
        i,j=rng.sample(range(k),2);a=Y[i]-Y[j];b=Y[j]-Y[i]
        if not a or not b:continue
        x=rng.choice(sorted(a));y=rng.choice(sorted(b));U=Y[i]-{x}|{y};V=Y[j]-{y}|{x}
        if valid(U) and valid(V):Y[i]=U;Y[j]=V
    return X,Y,P,valid

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=6000);ap.add_argument('--seed',type=int,default=1431220)
    args=ap.parse_args();rng=random.Random(args.seed);stats=collections.Counter()
    for _ in range(args.trials):
        r=rng.randint(3,10);k=rng.randint(2,12);full=rng.random()<.5;distinct=rng.random()<.8
        z=instance(rng,r,k,full,distinct)
        if z is None:continue
        X,Y,P,v=z;m,s=route(X,Y,P,v);stats['cases']+=1;stats['fully_wrong']+=int(full);stats.update(s)
    print("PASS",dict(sorted(stats.items())))

if __name__=='__main__':main()
