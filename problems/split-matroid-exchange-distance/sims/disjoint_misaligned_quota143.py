#!/usr/bin/env python3
"""Sharp misaligned near-saturated elementary split quota, disjoint labels.
For q>=2 and t=r-q>=2. Lower/hyperplane caps have separate general theorems.
"""
import argparse,collections,random,itertools
from collections import defaultdict,deque,Counter
from triangular_free_pivot143 import route as triangular
from aligned_quota143 import instance

def eliminate(X,Y,F,v):
    X=[set(x) for x in X];Y=[set(y) for y in Y];k=len(X);r=len(X[0]);q=max(len(x&F) for x in X)
    i=next(i for i,x in enumerate(X) if len(x&F)==q-1);j=next(i for i,y in enumerate(Y) if len(y&F)==q-1);assert i!=j
    moves=[];st=Counter();T0=sum(len(x&y) for x,y in zip(X,Y))
    def graph(inF):
        arcs=[];adj=defaultdict(list)
        for u,(x,y) in enumerate(zip(X,Y)):
            D=(x-y)&F if inF else (x-y)-F;E=(y-x)&F if inF else (y-x)-F
            for a in sorted(D):
                for b in sorted(E):
                    if v(x-{a}|{b}):adj[a].append(len(arcs));arcs.append((a,b,u))
        return arcs,adj
    def cycle(inF):
        arcs,adj=graph(inF);best=None
        for z,(a,b,p) in enumerate(arcs):
            if p==i:continue
            qu=deque([b]);prev={b:None}
            while qu and a not in prev:
                c=qu.popleft()
                for u in adj[c]:
                    d=arcs[u][1]
                    if d not in prev:prev[d]=u;qu.append(d)
            if a in prev:
                P=[];w=a
                while w!=b:u=prev[w];P.append(u);w=arcs[u][0]
                C=[arcs[z]]+[arcs[u] for u in reversed(P)]
                if best is None or len(C)<len(best):best=C
        return best
    def rot(C):
        A=[a for a,b,u in C];R=[u for a,b,u in C];p=R[0];m=len(A)
        assert p!=i and R.count(p)==1 and len(set(A))==m
        pre=[[] for _ in range(m)];deg=[0]*m
        for u in range(2,m):
            a,b=(u-1,u) if A[u] in X[p] else (u,u-1)
            pre[a].append(b);deg[b]+=1
        qu=deque(u for u in range(1,m) if not deg[u]);order=[]
        while qu:
            u=qu.popleft();order.append(u)
            for w in pre[u]:
                deg[w]-=1
                if not deg[w]:qu.append(w)
        assert len(order)==m-1
        for u in order:
            p0=R[u];a=A[u];b=A[(u+1)%m];assert a in X[p0]-X[p] and b in X[p]-X[p0]
            X[p0]=X[p0]-{a}|{b};X[p]=X[p]-{b}|{a};assert v(X[p0]) and v(X[p])
            moves.append((p0,a,p,b))
    while True:
        CF=cycle(True);CO=cycle(False)
        if CF is None and CO is None:break
        inF=CO is None or (CF is not None and len(CF)<=len(CO));C=CF if inF else CO
        old=sum(len(x-y) for x,y in zip(X,Y));rot(C)
        assert sum(len(x-y) for x,y in zip(X,Y))==old-len(C)
        st['Fcycles' if inF else 'Ocycles']+=1
        if not any(row==j for a,b,row in C):st['avoids_j']+=1
    assert len(X[j]-Y[j])==len(Y[j]-X[j])==1
    assert len((X[j]-Y[j])&F)==1 and len((Y[j]-X[j])-F)==1
    for u in range(k):
        if u not in (i,j):
            assert len((X[u]-Y[u])&F)<=1 and len((X[u]-Y[u])-F)<=1
    assert len((X[i]-Y[i])-F)<=2
    W=sum(len(x-y) for x,y in zip(X,Y));c=st['Fcycles']+st['Ocycles'];assert T0+c>=r-1
    assert len(moves)==r*k-T0-W-c
    return X,moves,st,(T0+c-(r-1),W)

def route(X,Y,F,v):
    X=[set(x) for x in X];Y=[set(y) for y in Y];k=len(X);r=len(X[0]);q=max(len(x&F) for x in X);t=r-q
    assert q>=2 and t>=2 and len(set().union(*X))==r*k
    i=next(i for i,x in enumerate(X) if len(x&F)==q-1);j=next(i for i,y in enumerate(Y) if len(y&F)==q-1);assert i!=j
    X,moves,stats,(credit,W)=eliminate(X,Y,F,v)
    h=next(iter(X[j]-Y[j]));b=next(iter(Y[j]-X[j]));assert h in F and b not in F
    C=Y[j]&F;Z=X[j]-F
    WF=sum(len((x-y)&F) for x,y in zip(X,Y));WO=W-WF;L0=len(moves)
    def swap(u,a,w,b):
        assert u!=w and a in X[u]-X[w] and b in X[w]-X[u]
        X[u]=X[u]-{a}|{b};X[w]=X[w]-{b}|{a};assert v(X[u]) and v(X[w])
        moves.append((u,a,w,b))
    def sortlayer(inF):
        A=[x&F if inF else x-F for x in X];B=[y&F if inF else y-F for y in Y]
        fixed=X[j]-F if inF else X[j]&F
        oracles=[None]*k;oracles[j]=lambda a:v(a|fixed)
        _,ms,_,_=triangular(A,B,oracles)
        for u,a,w,b in ms:swap(u,a,w,b)
    def pathF():
        edges={}
        for u in range(k):
            if u in (i,j):continue
            A=(X[u]-Y[u])&F;B=(Y[u]-X[u])&F
            assert len(A)==len(B)<=1
            if A:edges[next(iter(A))]=next(iter(B))
        A=(X[i]-Y[i])&F;B=(Y[i]-X[i])&F
        assert len(B)==len(A)+1
        matching={}
        def dfs(a,seen):
            for b0 in sorted(B):
                if b0 not in seen and v(X[i]-{a}|{b0}):
                    seen.add(b0)
                    if b0 not in matching or dfs(matching[b0],seen):matching[b0]=a;return True
            return False
        for a in sorted(A):assert dfs(a,set())
        for b0,a in matching.items():edges[a]=b0
        g0=next(iter(B-set(matching)))
        # Every matched edge lies on the sole open path.
        path=[g0]
        while path[-1]!=h:path.append(edges[path[-1]])
        assert len(set(path))==len(path)==len(edges)+1
        assert len(edges)+1==WF
        return edges,g0
    def slotsort(desired,loc,virtualswaps=()):
        """Disjoint labels: sort a slot permutation by actual swaps or
        zero-cost same-row slot changes. None is the dummy vacancy.
        loc is the initial slot's physical row."""
        token={a:a for a in desired};where={a:a for a in desired}
        def change(a,b):
            sa,sb=where[a],where[b]
            token[sa],token[sb]=b,a;where[a],where[b]=sb,sa
        for a,b0 in virtualswaps:change(a,b0)
        for s in desired:
            while token[s]!=desired[s]:
                a=token[s];b0=desired[s];w=where[b0]
                u0,w0=loc[s],loc[w]
                assert a is not None and b0 is not None and u0!=j and w0!=j
                if u0!=w0:swap(u0,a,w0,b0)
                change(a,b0)
        assert all(token[s]==desired[s] for s in desired)
    if b in X[i]:
        swap(i,b,j,h);sortlayer(True);sortlayer(False)
        stats['direct_exact']+=1
        assert len(moves)-L0<=W-1
    elif credit>=1:
        p=next(u for u in range(k) if b in X[u]);assert p not in (i,j)
        a=min((X[i]-Y[i])-F)
        if not v(C|Z|{a}):
            y=next(y for y in sorted(Z) if v(C|(Z-{y})|{a,b}))
            swap(p,b,j,y);stats['paid_preexchange']+=1
        swap(i,a,j,h);sortlayer(True);sortlayer(False)
        assert len(moves)-L0<=W
    else:
        p=next(u for u in range(k) if b in X[u]);assert p not in (i,j)
        f=next(iter((X[p]-Y[p])&F))
        edges,g0=pathF();assert f in edges
        A=X[i]&F;B=X[i]-F;K=X[p]&F;U=X[p]-F
        loc={a:u for u,row in enumerate(X) for a in row&F}
        poss=[a for a in sorted(B) if v((K-{f})|U|{a})]
        if poss:
            a=poss[0];desired=dict(edges);desired[None]=g0;desired[h]=None
            loc[None]=i
            swap(i,a,p,f);swap(p,b,j,h)
            slotsort(desired,loc,((None,f),(None,h)))
            stats['split_dummy_cycle']+=1
            assert len(moves)-L0<=WF
        else:
            a=min(B-Y[i]);g=next(g for g in sorted(K-{f}) if v((K-{g})|U|{a}))
            w=edges[f]
            swap(i,a,p,g);swap(p,b,j,h)
            desired=dict(edges);desired[f]=g;desired[g]=g0
            if h!=w:desired[h]=w
            loc={a:u for u,row in enumerate(X) for a in row&F}
            slotsort(desired,loc)
            stats['blocked_wrong_F']+=1
            assert len(moves)-L0<=WF+1
        sortlayer(False)
        assert len(moves)-L0<=W-1
    assert X==Y and len(moves)<=r*(k-1)
    stats['credit0']+=int(credit==0)
    return moves,stats

def randcase(rng,r,q,k,full=False,shift=False):
    z=instance(rng,r,q,k,False,True)
    if z is None:return
    X,Y,F,v,G=z
    if shift:
        d=rng.randrange(1,k);return X,X[d:]+X[:d],F,v
    if full:
        fs=[e for x in X for e in x&F];os=[e for x in X for e in x-F]
        j=rng.randrange(1,k)
        for _ in range(100):
            rng.shuffle(fs);rng.shuffle(os);Y=[];i0=j0=0
            for i in range(k):
                a=q-(i==j);b=r-q+(i==j);B=set(fs[i0:i0+a]+os[j0:j0+b]);i0+=a;j0+=b
                if X[i]&B or not v(B):break
                Y.append(B)
            if len(Y)==k:return X,Y,F,v
        return
    Y=[x.copy() for x in X]
    for _ in range(20*k):
        i,j=rng.sample(range(k),2);aa=sorted(Y[i]-Y[j]);bb=sorted(Y[j]-Y[i])
        if not aa or not bb:continue
        a=rng.choice(aa);b=rng.choice(bb);U=Y[i]-{a}|{b};V=Y[j]-{b}|{a}
        if v(U) and v(V):Y[i]=U;Y[j]=V
    if len(Y[0]&F)==q-1:return
    return X,Y,F,v

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=6000);ap.add_argument('--seed',type=int,default=1431221)
    args=ap.parse_args();rng=random.Random(args.seed);stats=Counter()
    for _ in range(args.trials):
        r=rng.randint(4,10);q=rng.randint(2,r-2);k=rng.randint(2,12);full=rng.random()<.5;shift=rng.random()<.2
        z=randcase(rng,r,q,k,full,shift)
        if z is None:continue
        X,Y,F,v=z;m,s=route(X,Y,F,v);stats['cases']+=1;stats['fully_wrong']+=int(full or shift);stats['cyclic_shift']+=int(shift);stats.update(s)
    print("PASS",dict(sorted(stats.items())))

if __name__=='__main__':main()
