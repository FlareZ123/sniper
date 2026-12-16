"""Exact stackability on cacti, FPT in the number of odd cycle blocks."""
from itertools import product
from exact_cycle_stackability import f, fixed_case

def blocks(adj):
    n=len(adj);disc=[-1]*n;low=[0]*n;clock=0;edges=[];out=[]
    def dfs(v,p):
        nonlocal clock
        disc[v]=low[v]=clock;clock+=1
        for w in adj[v]:
            if w==p:continue
            if disc[w]<0:
                edges.append((v,w));dfs(w,v);low[v]=min(low[v],low[w])
                if low[w]>=disc[v]:
                    block=[]
                    while True:
                        e=edges.pop();block.append(e)
                        if e==(v,w):break
                    out.append(block)
            elif disc[w]<disc[v]:
                edges.append((v,w));low[v]=min(low[v],disc[w])
    dfs(0,-1)
    if clock!=n:raise ValueError('connected graph required')
    B=[]
    for es in out:
        if len(es)==1:B.append(es[0]);continue
        g={}
        for v,w in es:g.setdefault(v,[]).append(w);g.setdefault(w,[]).append(v)
        if len(g)!=len(es) or any(len(a)!=2 for a in g.values()):raise ValueError('not a cactus')
        v=min(g);a=[v];prev=-1
        while True:
            w=next(w for w in g[v] if w!=prev)
            if w==a[0]:break
            a.append(w);prev,v=v,w
        assert len(a)==len(g);B.append(tuple(a))
    return B

def path_score(a,forced,j):
    def arm(idx):
        z=0;active=False
        for i in idx:
            active|=forced[i]
            z=f(a[i]+z) if active else 0
        return z
    return a[j]+arm(range(j))+arm(range(len(a)-1,j,-1))

def cycle_messages(a,forced,r,M):
    n=len(a);best=[None]*3
    def record(z):
        k=z%3
        if best[k] is None or z>best[k]:best[k]=z
    for i in range(n):
        order=list(range(i,n))+list(range(i));j=order.index(r)
        record(path_score([a[x] for x in order],[forced[x] for x in order],j))
        for order in [order,order[::-1]]:
            d=[a[x] for x in order];j=order.index(r)
            for y,rho in product(range(3),repeat=2):
                if y>=M:continue
                z=fixed_case(d,j,y,rho,M)
                if z is not None:record(z[0])
    return best

def best_cactus(adj,c):
    """Return [root][final residue] maximum positive final pile, or -1."""
    n=len(adj);assert len(c)==n and all(isinstance(x,int) and x>=0 for x in c)
    B=blocks(adj);at=[[] for _ in c]
    for j,b in enumerate(B):
        for v in b:at[v].append(j)
    odd=[j for j,b in enumerate(B) if len(b)%2]
    M=sum(c);ans=[[-1]*3 for _ in c]
    if not M:return ans
    for root in range(n):
        for targets in product(range(3),repeat=len(odd)):
            target=dict(zip(odd,targets))
            def vertex(v,p):
                z=c[v];active=c[v]>0
                for b in at[v]:
                    if b==p:continue
                    w=block(b,v)
                    if w is None:return None
                    t,on=w;z+=t;active|=on
                return z,active
            def block(j,r):
                b=B[j];vals=[];force=[];ri=b.index(r)
                for v in b:
                    if v==r:vals.append(0);force.append(False);continue
                    w=vertex(v,j)
                    if w is None:return None
                    z,on=w;vals.append(z);force.append(on)
                if len(b)==2:
                    z=f(vals[1-ri]) if force[1-ri] else 0
                else:
                    cand=cycle_messages(vals,force,ri,M)
                    if j in target:z=cand[target[j]]
                    else:
                        available=[w for w in cand if w is not None]
                        assert len(available)==1, (b,vals,cand)
                        z=available[0]
                    if z is None:return None
                return z,any(force) or z!=0
            s=vertex(root,-1)
            if s is not None:
                z=s[0]
                if z>0:ans[root][z%3]=max(ans[root][z%3],z)
    return ans

if __name__=='__main__':
    import networkx as nx,random
    from exact_cycle_stackability import gen_comp
    from functools import lru_cache
    def lit(adj):
        @lru_cache(None)
        def solve(c):
            a=[[-1]*3 for _ in c]
            if sum(x>0 for x in c)==1:
                i=next(i for i,x in enumerate(c) if x);a[i][c[i]%3]=c[i]
            for i,x in enumerate(c):
                if x>=2:
                    for j in adj[i]:
                        d=list(c);d[i]-=2;d[j]+=1
                        g=solve(tuple(d));a=[[max(x,y) for x,y in zip(p,q)] for p,q in zip(a,g)]
            return tuple(tuple(x) for x in a)
        return solve
    count=0;gs=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or n>6 or not nx.is_connected(G):continue
        adj=[list(G[v]) for v in range(n)]
        try:blocks(adj)
        except ValueError:continue
        gs+=1;solve=lit(adj)
        for m in range(1,5):
            for c in gen_comp(m,n):
                a=solve(c);b=best_cactus(adj,c)
                assert tuple(map(tuple,b))==a,(G.edges,c,a,b)
                count+=1
    print('PASS',gs,'cacti,',count,'literal configurations',flush=True)
    random.seed(2212);count=0
    for _ in range(60):
        n=1;ed=[]
        while n<9:
            v=random.randrange(n);k=random.randrange(1,min(4,9-n)+1)
            ed.append((v,n))
            for j in range(n,n+k-1):ed.append((j,j+1))
            if k>1:ed.append((n+k-1,v))
            n+=k
        adj=[[] for _ in range(n)]
        for v,w in ed:adj[v].append(w);adj[w].append(v)
        solve=lit(adj)
        for _ in range(20):
            c=[0]*n
            for _ in range(random.randrange(1,9)):c[random.randrange(n)]+=1
            c=tuple(c);a=solve(c);b=best_cactus(adj,c)
            assert tuple(map(tuple,b))==a,(ed,c,a,b)
            count+=1
    print('PASS',count,'random multiblock literal configurations',flush=True)
