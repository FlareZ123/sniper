"""Exact gonality of banana trees; rank-r fixed-r DP and O(n^2) rank-one DP."""
from itertools import product, combinations_with_replacement
from collections import defaultdict

def order_tree(n, edges):
    g=[[] for _ in range(n)]
    for u,v,a in edges:
        assert a>=1
        g[u].append((v,a)); g[v].append((u,a))
    assert len(edges)==n-1
    order=[0]; parent=[-2]*n; parent[0]=-1; weight=[1]*n; ch=[[] for _ in range(n)]
    for v in order:
        for w,a in g[v]:
            if w==parent[v]:continue
            assert parent[w]==-2
            parent[w]=v;weight[w]=a;ch[v].append(w);order.append(w)
    assert len(order)==n
    return order, parent, weight,ch

def gon1(n,edges):
    order, parent, weight,ch=order_tree(n,edges); INF=n+1
    F=[None]*n
    for v in reversed(order):
        f=[INF]+[0]*n
        for w in ch[v]:
            a=weight[w]; z={}
            for u in range(1,n+1):
                k,r=divmod(u,a); z[k]=min(z.get(k,INF), r+F[w][u])
            for t in range(1,n+1):f[t]=min(INF,f[t]+z.get(t//a,INF))
        F[v]=f
    return min(t+F[0][t] for t in range(1,n+1))

def conv(x,y,B):
    return tuple(min(B,max(x[i]+y[t-i] for i in range(t+1))) for t in range(len(x)))

def gonr(n,edges,r, upper=None):
    # State L(0),...,L(r) stores net demand including all subtree residues.
    D=n*r if upper is None else upper;B=D+1
    order,parent,weight,ch=order_tree(n,edges); states=[None]*n
    for v in reversed(order):
        S={tuple(range(r+1))}
        for w in ch[v]:
            S={z for x in S for y in states[w] if (z:=conv(x,y,B))[-1]<=D}
        if v==0:return min((x[-1] for x in S),default=B)
        a=weight[v]; out=set()
        for x in S:
            for rv in range(min(a-1,D-x[0])+1):
                C=x[0]+rv
                L=tuple(C+a*((y-C+a-1)//a) for y in x)
                if L[-1]<=D:out.add(L)
        states[v]=out
    raise AssertionError

def brute(n,edges,r):
    order,parent,weight,ch=order_tree(n,edges)
    E=[]
    for s in combinations_with_replacement(range(n),r): E.append([s.count(v) for v in range(n)])
    for d in range(r,n*r+1):
        for res in product(*(range(min(d+1,weight[v])) for v in order[1:])):
            D=[0]*n
            for v,s in zip(order[1:],res):D[v]=s
            D[0]=d-sum(res)
            if D[0]<0:continue
            ok=True
            for e in E:
                x=[u-v for u,v in zip(D,e)]
                for v in reversed(order[1:]):
                    q,x[v]=divmod(x[v],weight[v]);x[parent[v]]+=q*weight[v]
                if x[0]<0:ok=False;break
            if ok:return d
    raise AssertionError

if __name__=='__main__':
    import random,time
    rng=random.Random(46)
    t=time.time()
    for i in range(120):
        n=rng.randrange(1,7);edges=[(rng.randrange(v),v,rng.randrange(1,7)) for v in range(1,n)]
        for r in (1,2,3):
            a=gonr(n,edges,r);b=brute(n,edges,r)
            assert a==b,(n,edges,r,a,b)
            if r==1:assert a==gon1(n,edges)
    print('120 random small trees, ranks 1,2,3, agree with brute force:',time.time()-t)
