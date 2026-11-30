from itertools import product
from random import Random
import networkx as nx

LABELS = (-1, 0, 1)

def two_weights(opts, target):
    """Up to two distinct attainable total scores; O(number of options)."""
    if any(not x for x in opts): return ()
    keys = [sorted(x) for x in opts]
    y = [x[0] for x in keys]
    q = target - sum(y)
    twos = [i for i,x in enumerate(keys) if x == [-1,1]]
    units = [i for i,x in enumerate(keys) if len(x)>1 and x != [-1,1]]
    a = sum(keys[i][-1]-keys[i][0] for i in units)
    b = len(twos)
    if q < 0 or q > a+2*b or (a==0 and q%2): return ()
    k = min(b,q//2)
    for i in twos[:k]: y[i] += 2
    q -= 2*k
    for i in units:
        t=min(q,keys[i][-1]-keys[i][0]); y[i]+=t; q-=t
    assert q==0 and sum(y)==target
    base = [opts[i][v][0] for i,v in enumerate(y)]
    total = sum(base)
    for i,v in enumerate(y):
        if len(opts[i][v])>1: return (total,total+opts[i][v][1]-base[i])
    best={s:[] for s in (-2,-1,1,2)}
    worst={s:[] for s in best}
    def add(lst,g,i,reverse):
        prev=[v for v,j in lst if j==i]
        if prev: g=(max if reverse else min)(g,prev[0])
        lst[:]=sorted([(v,j) for v,j in lst if j!=i]+[(g,i)],reverse=reverse)[:3]
    for i,v in enumerate(y):
        for w,weights in opts[i].items():
            if w==v: continue
            for u in weights:
                g=u-base[i]; s=w-v
                add(best[s],g,i,True); add(worst[s],g,i,False)
    for extremes in (best,worst):
        for sizes in ((-1,1),(-2,2),(-2,1,1),(2,-1,-1)):
            for group in product(*(extremes[s] for s in sizes)):
                if len({i for g,i in group}) != len(group): continue
                gain=sum(g for g,i in group)
                if gain: return (total,total+gain)
    return (total,)

def brute_opts(opts,target):
    states={0:{0}}
    for x in opts:
        new={}
        for s,ws in states.items():
            for y,vals in x.items():
                new.setdefault(s+y,set()).update(w+v for w in ws for v in vals)
        states=new
    return states.get(target,set())

def tree_samples(g):
    root=next(iter(g)); parent={root:None}; order=[root]
    for v in order:
        for u in g[v]:
            if u!=parent[v]: parent[u]=v; order.append(u)
    dp={}
    for v in reversed(order):
        children=[u for u in g[v] if parent[u]==v]
        tab={}
        for x in LABELS:
            opts=[{y:dp[u][x,y] for y in LABELS if dp[u][x,y]} for u in children]
            for p in LABELS:
                tab[p,x]=tuple(x+w for w in two_weights(opts,-p-x))
        dp[v]=tab
    return {w for x in LABELS for w in dp[root][0,x]}

def atom(g,s):
    if not s: return False
    h=nx.Graph(); h.add_nodes_from(s)
    h.add_edges_from((u,v) for u,v in g.edges if u in s and v in s)
    for z in g:
        if z in s: continue
        nb=[v for v in g[z] if v in s]
        if len(nb) not in (0,2): return False
        if nb: h.add_edge(*nb)
    return nx.is_connected(h)

def check_trees(nmax=9):
    trees=labels=minima=0
    for n in range(1,nmax+1):
        for g in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
            trees+=1; vs=list(g); ns=[[vs.index(u) for u in g[v]] for v in vs]
            fs=[]
            for x in product(LABELS,repeat=n):
                if all(x[i]+sum(x[j] for j in ns[i])==0 for i in range(n)):
                    fs.append(x); labels+=1
            ss={frozenset(v for v,x in zip(vs,f) if x) for f in fs}; ss.discard(frozenset())
            circ={s for s in ss if not any(t<s for t in ss)}
            assert circ=={s for s in ss if atom(g,s)}, (g.edges,ss,circ)
            minima+=len(circ)
            for s in circ:
                assert sum(frozenset(v for v,x in zip(vs,f) if x)==s for f in fs)==2
                for subset in range(1,1<<len(s)):
                    if subset==(1<<len(s))-1: continue
                    t={v for i,v in enumerate(s) if (subset>>i)&1}
                    assert any((int(v in t)+sum(u in t for u in g[v]))%2 for v in g)
            actual={sum(f) for f in fs}; got=tree_samples(g)
            assert got<=actual and (actual=={0})==(got=={0}), (g.edges,actual,got)
    return trees,labels,minima

def check_random(count=20000):
    rng=Random(230288)
    for j in range(count):
        d=rng.randrange(11)
        opts=[]
        for i in range(d):
            item={}
            for y in LABELS:
                if rng.randrange(3): item[y]=tuple(dict.fromkeys(rng.randrange(-8,9) for _ in range(rng.randrange(1,3))))
            opts.append(item)
        target=rng.randrange(-d-1,d+2)
        want=brute_opts(opts,target); got=two_weights(opts,target)
        assert set(got)<=want and len(set(got))==min(2,len(want)),(opts,target,got,want)
    return count

def check_words(mmax=10):
    words=0; cells=0
    for m in range(2,mmax+1):
        for canon in (False,True):
            maxima={}
            for xmid in product(LABELS,repeat=m-1):
                x=(0,1)+xmid+(0,)
                if x[-2]==0: continue
                if any(x[i]==0 and x[i-1]+x[i+1]!=0 for i in range(1,m+1)): continue
                l=[1+x[i]*(x[i-1]+x[i+1]) for i in range(1,m+1)]
                if min(l)<0 or (canon and (l[0]==0 or l[-1]==0)): continue
                if any(x[i]==x[i+1]==0 for i in range(1,m)):continue
                w=abs(sum((1-li)*xi for li,xi in zip(l,x[1:-1])))
                k=(3*m-2-sum(l))//4
                assert 3*m-2-sum(l)==4*k
                maxima[k]=max(maxima.get(k,-1),w);words+=1
            for k in range(m):
                R=m-1-k
                if k==0: expected=2*(m-1)
                elif canon: expected=2*(R-(k+1)//2) if R>=k//2+1 else -1
                else: expected=2*(R-(k-1)//2) if R>=k//2 else -1
                assert maxima.get(k,-1)==expected,(m,canon,k,maxima,expected); cells+=1
    return words,cells

if __name__=='__main__':
    print('random child-score instances:',check_random())
    print('trees, feasible BDFs, minimal supports:',check_trees())
    print('MBDF sign words, parameter cells:',check_words())
