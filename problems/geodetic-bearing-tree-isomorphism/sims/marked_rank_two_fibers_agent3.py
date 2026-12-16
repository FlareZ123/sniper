from itertools import combinations, combinations_with_replacement
from collections import defaultdict, Counter, deque
from functools import lru_cache
import random, time

@lru_cache(None)
def shapes(n,root=False):
    max_children=3 if root else 2
    if n==1: return ((),)
    out=set()
    for i in range(1,n):
        if i==n-1:
            out.update((a,) for a in shapes(i))
        for j in range(i,n):
            if i+j==n-1:
                for a in shapes(i):
                    for b in shapes(j):out.add(tuple(sorted((a,b))))
            if max_children==3:
                k=n-1-i-j
                if k<j: continue
                for a in shapes(i):
                    for b in shapes(j):
                        for c in shapes(k):out.add(tuple(sorted((a,b,c))))
    return tuple(sorted(out))

def graph_from_shape(shape):
    adj=[];parent=[];dep=[]
    def go(sh,p,d):
        v=len(adj);adj.append([]);parent.append(p);dep.append(d)
        if p>=0: adj[p].append(v);adj[v].append(p)
        for a in sh:go(a,v,d+1)
    go(shape,-1,0)
    return adj,parent,dep

def lca(x,y,par,dep):
    while dep[x]>dep[y]:x=par[x]
    while dep[y]>dep[x]:y=par[y]
    while x!=y:x,y=par[x],par[y]
    return x

def ancestors(x,p):
    out=set()
    while x>=0:out.add(x);x=p[x]
    return out

def chords(adj,par,dep):
    n=len(adj);anc=[ancestors(v,par) for v in range(n)]
    out=[]
    for x,y in combinations(range(1,n),2):
        if dep[x]!=dep[y] or max(len(adj[x]),len(adj[y]))>2:continue
        q=lca(x,y,par,dep)
        if q==0:continue
        path=(anc[x]^anc[y])|{q}
        out.append((x,y,q,path))
    return out

def code(adj,marks=None,root=0):
    marks={} if marks is None else marks
    def go(v,p):
        return (marks.get(v,0),tuple(sorted(go(w,v) for w in adj[v] if w!=p)))
    return go(root,-1)

def p_card(adj,r):
    n=len(adj);par=[-2]*n;par[r]=-1; todo=[r]; tree=[[] for _ in adj]
    for v in todo:
        for w in adj[v]:
            if par[w]==-2:
                par[w]=v;todo.append(w);tree[v].append(w);tree[w].append(v)
    dist=[-1]*n;dist[0]=0;todo=[0]
    for v in todo:
        for w in tree[v]:
            if dist[w]<0:dist[w]=dist[v]+1;todo.append(w)
    return code(tree,{r:1}),tuple(dist),tree

def deck(adj):
    return tuple(sorted(p_card(adj,r)[0] for r in range(len(adj))))

def add(adj,e,f=None):
    a=[z.copy() for z in adj]
    for c in [e] if f is None else [e,f]:
        x,y=c[:2];a[x].append(y);a[y].append(x)
    return a

def sig(adj,e):return code(adj,{e[0]:1,e[1]:1})

def paircode(adj,e,f):
    return min(code(adj,{e[0]:1,e[1]:1,f[0]:2,f[1]:2}),code(adj,{e[0]:2,e[1]:2,f[0]:1,f[1]:1}))

def exercise(adj,par,dep,check_single=True):
    # The p-rooted H is fixed. Chords in distinct cycle paths guarantee odd cactus.
    es=chords(adj,par,dep);n=len(adj); anc=[ancestors(v,par) for v in range(n)];
    ss=[sig(adj,e) for e in es]; single_cache={}
    expect_to_deck={}; deck_to_expect={}; fiber=defaultdict(set); depths=defaultdict(set)
    number=0; extraction=0
    for i,j in combinations(range(len(es)),2):
        e,f=es[i],es[j];q,t=e[2],f[2]
        if e[3]&f[3]:continue
        pc=paircode(adj,e,f)
        serial=q in anc[t] or t in anc[q]
        expected=('serial',pc) if serial else ('parallel',tuple(sorted([ss[i],ss[j]])))
        g=add(adj,e,f);cards=[p_card(g,r) for r in range(n)];d=tuple(sorted(a[0] for a in cards))
        if expected in expect_to_deck: assert expect_to_deck[expected]==d
        if d in deck_to_expect: assert deck_to_expect[d]==expected
        expect_to_deck[expected]=d;deck_to_expect[d]=expected
        fiber[d].add(pc)
        if not serial:depths[d].add(dep[lca(q,t,par,dep)])
        # Verify the canonical extraction and active count from literal cards.
        first=[];active=0
        for r,(c,ds,tr) in enumerate(cards):
            if tuple(dep)==ds:continue
            active+=1
            assert all(a<=b for a,b in zip(dep,ds))
            ell=min(a for a,b in zip(dep,ds) if a<b)
            first.append((ell,ds[r],r))
        assert active>0
        ell,rd,r=min(first)
        md=min(dep[q],dep[t]); assert ell==md+1
        expected_half=min(dep[z[0]]-dep[z[2]] for z in (e,f) if dep[z[2]]==md)
        assert rd==md+expected_half
        assert any(z[2] in anc[r] and dep[z[2]]==md and dep[z[0]]-md==expected_half and r in z[3] for z in (e,f))
        nearest=[z for z in (e,f) if z[2] in anc[r] and dep[z[2]]==md and r in z[3]][0]
        assert r in nearest[:2] # opposite root is an endpoint of omitted chord
        cnt=sum(nearest[2] in a for a in anc)-1
        assert (active==cnt)==serial
        if check_single:
            # Selected card equals exactly its single-cycle card.
            if nearest[:2] not in single_cache:single_cache[nearest[:2]]=add(adj,nearest)
            assert cards[r][0]==p_card(single_cache[nearest[:2]],r)[0]
        number+=1;extraction+=1
    mx=max(map(len,fiber.values()),default=0)
    for d,cs in fiber.items():
        if deck_to_expect[d][0]=='parallel':assert len(cs)==len(depths[d])
        else:assert len(cs)==1
        if len(cs)>1:assert n+1>=4*(2**len(cs))
    return number,len(fiber),mx,extraction

def balanced(level):
    if level==0:return ((),())
    x=balanced(level-1);return (x,x)

def explicit(level):
    adj,p,d=graph_from_shape(balanced(level));sites=[v for v in range(len(adj)) if d[v]==level]
    es=[(adj[v][1],adj[v][2],v, {v,adj[v][1],adj[v][2]}) for v in sites]
    # one representative per LCA depth: first site and the first site in opposite branch at each depth
    reps={}
    for f in es[1:]: reps.setdefault(d[lca(es[0][2],f[2],p,d)],f)
    ds={deck(add(adj,es[0],f)) for f in reps.values()};assert len(ds)==1 and len(reps)==level
    return len(adj),len(reps)

def random_shape(n,rng):
    adj=[[] for _ in range(n)];p=[-1]+[-2]*(n-1);d=[0]*n
    free=[0]
    for v in range(1,n):
        w=rng.choice(free);p[v]=w;d[v]=d[w]+1;adj[v].append(w);adj[w].append(v)
        if len(adj[w])==3:free.remove(w)
        free.append(v)
    return adj,p,d

if __name__=='__main__':
    import sys
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 12
    ts=time.monotonic();total=Counter()
    for n in range(6,lim+1):
        counts=Counter();mx=0
        for sh in shapes(n,True):
            a,p,d=graph_from_shape(sh);v,f,m,x=exercise(a,p,d)
            counts.update(trees=1,pairs=v,fibers=f,extractions=x);mx=max(mx,m)
        total.update(counts);print(n,dict(counts),'maximum',mx,round(time.monotonic()-ts,2),flush=True)
    print('TOTAL',dict(total),flush=True)
    for lev in range(1,5):print('sharp',explicit(lev),flush=True)
    rng=random.Random(301207);s=Counter()
    for _ in range(250):
        n=rng.randrange(12,28);a,p,d=random_shape(n,rng);v,f,m,x=exercise(a,p,d);s.update(trees=1,pairs=v,fibers=f,extractions=x)
    print('RANDOM',dict(s),flush=True)
