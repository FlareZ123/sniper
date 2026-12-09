"""Independent exact linear ternary menu and tree optimization replay."""
from itertools import product
from random import Random
import networkx as nx
LABELS=(-1,0,1)
def select(a,k):
    if len(a)<=5:return sorted(a)[k]
    med=[sorted(a[i:i+5])[len(a[i:i+5])//2] for i in range(0,len(a),5)]
    p=select(med,len(med)//2)
    lo=[x for x in a if x<p];hi=[x for x in a if x>p]
    if k<len(lo):return select(lo,k)
    if k>=len(a)-len(hi):return select(hi,k-(len(a)-len(hi)))
    return p
def choose(keys,target):
    y=[x[0] for x in keys];q=target-sum(y)
    two=[i for i,x in enumerate(keys) if x==[-1,1]]
    unit=[i for i,x in enumerate(keys) if len(x)>1 and x!=[-1,1]]
    a=sum(keys[i][-1]-keys[i][0] for i in unit);b=len(two)
    if q<0 or q>a+2*b or (a==0 and q%2):return None
    k=min(b,q//2)
    for i in two[:k]:y[i]+=2
    q-=2*k
    for i in unit:
        t=min(q,keys[i][-1]-keys[i][0]);y[i]+=t;q-=t
    assert q==0 and sum(y)==target
    return y
def combine(items,t):
    if any(not x for x in items):return None
    keys=[sorted(x) for x in items];q=t-sum(x[0] for x in keys)
    cap=sum(x[-1]-x[0] for x in keys)
    if q<0 or q>cap:return None
    if q==0:return sum(x[y[0]] for x,y in zip(items,keys))
    if q==cap:return sum(x[y[-1]] for x,y in zip(items,keys))
    slopes=[]
    for x,k in zip(items,keys):
        if len(k)==1:continue
        a,b=k[0],k[-1]
        if len(k)==3 and 2*x[0]>=x[-1]+x[1]:
            slopes.extend((2*(x[0]-x[-1]),2*(x[1]-x[0])))
        else:slopes.extend([2*(x[b]-x[a])//(b-a)]*(b-a))
    lam=select(slopes,cap-q)
    best=[]
    for x in items:
        v=max(2*w-lam*y for y,w in x.items())
        best.append(sorted(y for y,w in x.items() if 2*w-lam*y==v))
    y=choose(best,t)
    if y is not None:return sum(x[v] for x,v in zip(items,y))
    assert all(len(k)==1 or k==[-1,1] for k in best)
    y=choose(best,t-1);assert y is not None
    j=next(i for i,k in enumerate(best) if k==[-1,1] and y[i]==-1)
    w=sum(x[v] for x,v in zip(items,y));loss=None
    for i,x in enumerate(items):
        for z,s in x.items():
            if abs(z-y[i])!=1:continue
            c=2*(x[y[i]]-s)+lam*(z-y[i])
            assert c>=0 and not (i==j and z<y[i])
            if loss is None or c<loss:loss=c
    if loss is None:return None
    assert (lam-loss)%2==0
    return w+(lam-loss)//2
def quadratic(items,t):
    dp={0:0}
    for x in items:
        nd={}
        for y,w in x.items():
            for k,v in dp.items():
                if k+y not in nd or v+w>nd[k+y]:nd[k+y]=v+w
        dp=nd
    return dp.get(t)
def gamma(g,combinefn=combine):
    r=next(iter(g));parent={r:None};order=[r]
    for v in order:
        for u in g[v]:
            if u!=parent[v]:parent[u]=v;order.append(u)
    dp={}
    for v in reversed(order):
        children=[u for u in g[v] if parent[u]==v];tab={}
        for x in LABELS:
            items=[{y:dp[u][x,y] for y in LABELS if dp[u][x,y] is not None} for u in children]
            for p in LABELS:
                w=combinefn(items,-p-x);tab[p,x]=None if w is None else x+w
        dp[v]=tab
    return max(w for x in LABELS if (w:=dp[r][0,x]) is not None)
def check():
    rng=Random(23028802);trials=0
    opts=[{y:w for y,w in zip(LABELS,x) if w is not None} for x in product((None,-1,0,1),repeat=3)]
    for a,b in product(opts,repeat=2):
        for t in range(-2,3):
            assert combine([a,b],t)==quadratic([a,b],t);trials+=1
    for _ in range(40000):
        d=rng.randrange(31);items=[{y:rng.randrange(-100,101) for y in LABELS if rng.randrange(4)} for i in range(d)]
        t=rng.randrange(-d-1,d+2)
        assert combine(items,t)==quadratic(items,t);trials+=1
    print('local optimization cases:',trials)
    trees=0
    for n in range(1,13):
        for g in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
            assert gamma(g)==gamma(g,quadratic);trees+=1
    print('unlabeled trees:',trees)
    for n in (100,500,2000):
        for _ in range(5):
            g=nx.random_labeled_tree(n,seed=rng.randrange(1<<32))
            assert gamma(g)==gamma(g,quadratic)
        g=nx.star_graph(n-1);assert gamma(g)==gamma(g,quadratic)==0
    assert combine([{-1:5,0:-100,1:7},{-1:0,1:1}],-1)==-100
    assert combine([{-1:0,0:-3,1:0}]*100001,0)==-3
    print('18 larger trees; parity stress pass')
if __name__=='__main__':check()
