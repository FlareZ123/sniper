from itertools import product
import random


def distances(adj,w):
    n=len(w)
    d=[[0 if u==v else w[u] if v in adj[u] else 10**12 for v in range(n)] for u in range(n)]
    for k in range(n):
        for i in range(n):
            for j in range(n):
                d[i][j]=min(d[i][j],d[i][k]+d[k][j])
    return d


def optimum(adj,w):
    n=len(w); d=distances(adj,w); full=(1<<n)-1
    states={0:()}
    for r in range(n):
        balls=[sum(1<<v for v in range(n) if d[u][v]<=r) for u in range(n)]
        nxt={}
        for mask,sched in states.items():
            for u,ball in enumerate(balls):
                nxt[mask|ball]=sched+(u,)
        if full in nxt:return nxt[full]
        states=nxt
    raise AssertionError('no cover')


def repair(adj,w,W,src):
    n=len(w); T=len(src); wc=[min(x,W) for x in w]; heavy={i for i in range(n) if w[i]>W}
    d=distances(adj,wc)
    # src indexed by radius, so time is T-r, starting at 1.
    t=[min(T-r+d[s][v] for r,s in enumerate(src)) for v in range(n)]
    assert max(t)<=T
    roots={v:next((r for r,s in enumerate(src) if s==v and T-r==t[v]),None) for v in range(n)}
    pred=[None if roots[v] is not None else next(u for u in adj[v] if t[u]+wc[u]==t[v]) for v in range(n)]
    new=list(src); extra=[]; moved=0; used=0
    for v in sorted(heavy,key=t.__getitem__):
        left=[x for x in adj[v] if x<v and x not in heavy]
        right=[x for x in adj[v] if x>v and x not in heavy]
        u=pred[v]; timely=t[v]+W<=T
        if u is None:
            if timely and (left or right):
                a=(left or right)[0]; new[roots[v]]=a; moved+=1
                if left and right:extra.append(right[0])
        else:
            other=right if u<v else left
            if timely and other:extra.append(other[0]);used+=1
            elif u in heavy:extra.append(v)
    assert len(extra)<=len(heavy)
    new+=extra
    d=distances(adj,w)
    tnew=[min(len(new)-r+d[s][v] for r,s in enumerate(new)) for v in range(n)]
    assert max(tnew)<=len(new),(adj,w,W,src,new,t,tnew,pred)
    # Stronger time invariants in proof.
    for v in range(n):
        if v not in heavy or pred[v] is not None:
            assert tnew[v]<=len(extra)+t[v]
        if v in heavy and t[v]+W<=T:
            for x in adj[v]:
                if x not in heavy:assert tnew[x]<=len(extra)+t[v]+W
    return len(extra),moved,used


def umbrella_graphs(n):
    # rightmost closed neighbor, weakly increasing and at least own index.
    def go(a):
        i=len(a)
        if i==n:
            adj=[set() for _ in a]
            for u,r in enumerate(a):
                for v in range(u+1,r+1):adj[u].add(v);adj[v].add(u)
            yield adj;return
        for r in range(max(i,a[-1] if a else 0),n):yield from go(a+[r])
    yield from go([])


def path(n):return [{x for x in (v-1,v+1) if 0<=x<n} for v in range(n)]

def main():
    total=improved=0;gapmax={};connmax={};examples={};move=uses=0
    for n in range(1,6):
        for adj in umbrella_graphs(n):
            for w in product((1,2,7),repeat=n):
                true=len(optimum(adj,w))
                for W in (1,2,7):
                    src=optimum(adj,[min(x,W) for x in w]);h=sum(x>W for x in w)
                    q,m,u=repair(adj,w,W,src);gap=true-len(src)
                    assert 0<=gap<=q<=h
                    move+=m;uses+=u;total+=1;improved+=q<h
                    if gap>gapmax.get(h,-1):gapmax[h]=gap;examples[h]=(adj,w,W)
                    if all(i+1 in adj[i] for i in range(n-1)):connmax[h]=max(connmax.get(h,0),gap)
    rng=random.Random(826412)
    for trial in range(500):
        n=rng.randrange(3,10);a=[]
        for i in range(n):a.append(rng.randrange(max(i,a[-1] if a else 0),n))
        adj=[set() for _ in a]
        for u,r in enumerate(a):
            for v in range(u+1,r+1):adj[u].add(v);adj[v].add(u)
        w=[rng.randrange(1,15) for _ in a];W=rng.randrange(1,10)
        src=optimum(adj,[min(x,W) for x in w]);q,m,u=repair(adj,w,W,src)
        assert len(optimum(adj,w))-len(src)<=q
        total+=1;move+=m;uses+=u;improved+=q<sum(x>W for x in w)
    print('PASS',total,'repairs; q<h',improved,'moved heavy roots',move,'nonroot opposite sources',uses,'exact max gap',gapmax,'connected exact max',connmax)
    for h in range(1,4):
        # h disjoint P3 plus one isolated vertex; heavy centres, no departures.
        n=3*h+1;adj=[set() for _ in range(n)]
        for i in range(h):
            for u,v in [(3*i,3*i+1),(3*i+1,3*i+2)]:adj[u].add(v);adj[v].add(u)
        w=[n+1 if i%3==1 else 1 for i in range(n)]
        a=optimum(adj,[1]*n);b=optimum(adj,w);repair(adj,w,1,a)
        assert len(a)==h+1 and len(b)==2*h+1
    print('PASS sharp disconnected examples h=1,2,3')

if __name__=='__main__':main()
