import random
from dataclasses import dataclass
from collections import defaultdict, Counter
from itertools import combinations

@dataclass
class Node:
    children: tuple
    labels: dict
    edges: frozenset
    join: tuple | None = None
    parent: int | None = None

class Expr:
    def __init__(self):
        self.nodes=[]
        self.leaves={}
    def node(self,children,labels,edges,join=None):
        i=len(self.nodes)
        self.nodes.append(Node(tuple(children),labels,frozenset(edges),join))
        for c in children:
            assert self.nodes[c].parent is None
            self.nodes[c].parent=i
        return i
    def leaf(self,label):
        v=len(self.leaves)
        i=self.node((),{v:label},[])
        self.leaves[v]=i
        return i
    def union(self,a,b):
        x,y=self.nodes[a],self.nodes[b]
        return self.node((a,b),x.labels|y.labels,x.edges|y.edges)
    def relabel(self,a,i,j):
        x=self.nodes[a]
        return self.node((a,),{v:(j if l==i else l) for v,l in x.labels.items()},x.edges)
    def join(self,a,i,j):
        x=self.nodes[a]
        return self.node((a,),dict(x.labels),x.edges|{tuple(sorted((u,v))) for u,l in x.labels.items() if l==i for v,m in x.labels.items() if m==j},(i,j))
    def gen(self,n,rng):
        if n==1:return self.leaf(rng.randrange(3))
        k=rng.randrange(1,n)
        a=self.union(self.gen(k,rng),self.gen(n-k,rng))
        for _ in range(rng.randrange(7)):
            i,j=rng.sample(range(3),2)
            if rng.randrange(3):a=self.join(a,i,j)
            else:a=self.relabel(a,i,j)
        return a

def palette_paths(paths,batches,depth,anc,q):
    col={}; earlier=[[] for _ in range(q)]
    # Path lists contain nodes bottom-to-top; set intersection yields reach.
    for batch in sorted(batches,key=lambda C: min((depth[a] for a in paths[C[0]]),default=10**9)):
        used=Counter()
        for x in batch:
            P=paths[x]
            if not P:
                c=min(range(q),key=lambda c:used[c]);col[x]=c;used[c]+=1;continue
            top=min(P,key=lambda a:depth[a]); chain=anc[top]
            def key(c):
                reach=max((depth[a] for Y in earlier[c] for a in P&Y),default=-1)
                last=max((depth[a] for Y in earlier[c] for a in chain&Y),default=-1) if reach<0 else -1
                return (reach,last,used[c])
            c=min(range(q),key=key);col[x]=c;used[c]+=1;earlier[c].append(P)
        assert len({col[x] for x in batch})==min(q,len(batch))
    return col

def check(E,root,R,q):
    N=E.nodes; R=set(R);T=set(N[root].labels)-R
    assert not any(u in R and v in R for u,v in N[root].edges)
    # Resource and pure-target classes at each expression node.
    L=[{i:frozenset(v for v,l in n.labels.items() if l==i and v in R) for i in range(3)} for n in N]
    pure=[{v for v,l in n.labels.items() if v in T and not L[i][l]} for i,n in enumerate(N)]
    big=[any(len(a)>=q for a in l.values()) for l in L]
    big_used={};good=set();marked=[]
    for i,n in enumerate(N):
        if not n.join:continue
        a,b=n.join
        if L[i][b]: a,b=b,a
        if not L[i][a]:continue
        B={v for v,l in n.labels.items() if l==b}
        if not B:continue
        assert not L[i][b] and B<=pure[i]
        if len(L[i][a])>=q:
            big_used[L[i][a]]=i;good|=B
        elif big[i]:
            marked.append(i)
            assert set(pure[i])==B
            assert {v for v in n.labels if v in R and len(L[i][n.labels[v]])<q}==set(L[i][a])
    minimal=[A for A in big_used if not any(B<A for B in big_used)]
    assert all(not A&B for A,B in combinations(minimal,2))
    res={}
    for A in minimal:
        for c,x in enumerate(sorted(A)[:q]):res[x]=c
    # Build ancestor sets and expression depths; restricted to marked nodes.
    ancestor={};depth={root:0}
    def dfs(i,path):
        ancestor[i]=frozenset(path+[i])
        for j in N[i].children:
            depth[j]=depth[i]+1;dfs(j,path+[i])
    dfs(root,[])
    M=set(marked);anc={i:ancestor[i]&M for i in marked}
    blocks={}
    for v,leaf in E.leaves.items():
        a=leaf
        while N[a].parent is not None and not big[N[a].parent]:a=N[a].parent
        assert not big[a]
        blocks[v]=a
    paths={v:frozenset(i for i in ancestor[E.leaves[v]]&M if len(L[i][N[i].labels[v]])<q) for v in R}
    queries={v:frozenset(i for i in ancestor[E.leaves[v]]&M if v in pure[i]) for v in T}
    batches=defaultdict(list)
    for v in sorted(R-set(res)):
        b=blocks[v];batches[(b,N[b].labels[v])].append(v)
    for C in batches.values():assert all(paths[x]==paths[C[0]] for x in C)
    col=res|palette_paths(paths,list(batches.values()),depth,anc,q)
    # Check exact path intersection diversity for unreserved resources, and reserve bound.
    nei=defaultdict(set)
    for u,v in N[root].edges:nei[u].add(v);nei[v].add(u)
    nontrivial=0;worst=0
    for v in T:
        A=nei[v]&R
        r=len({col[x] for x in A})
        if v in good:
            assert r==q
            continue
        touched=[C for C in minimal if C&A]
        assert len(touched)<=2,(v,touched)
        late={x for x in R-set(res) if queries[v]&paths[x]}
        assert late<=A
        assert len({col[x] for x in late})==min(q,len(late))
        local={x for x in A if blocks[x]==blocks[v]}
        assert A<=late|local|set(res)
        if r<q:
            assert len(A)<=5*r,(len(A),r,v)
            if r:worst=max(worst,len(A)/r)
        if len(A)>=5*(q-1)+1:nontrivial+=1;assert r==q
    return len(minimal),len(marked),nontrivial,worst

if __name__=='__main__':
    rng=random.Random(920261203);stats=[0,0,0,0,0]
    for n in (5,10,20,40,80):
        for z in range(80):
            E=Expr();root=E.gen(n,rng);V=list(E.nodes[root].labels)
            nei=defaultdict(set)
            for u,v in E.nodes[root].edges:nei[u].add(v);nei[v].add(u)
            for rep in range(5):
                rng.shuffle(V);R=set()
                for v in V:
                    if not nei[v]&R and rng.random()<.85:R.add(v)
                for q in (2,3,4,5):
                    a,b,c,w=check(E,root,R,q);stats[0]+=1;stats[1]+=a;stats[2]+=b;stats[3]+=c;stats[4]=max(stats[4],w)
    # Long small-join path with a genuine used big class, and a residual
    # target intersecting two disjoint minimal reserves after it freezes.
    for q in range(2,10):
        E=Expr(); a=E.leaf(0); R={0}; t=E.leaf(2); a=E.union(a,t)
        for i in range(12*q):
            v=len(E.leaves); a=E.union(a,E.leaf(1)); R.add(v)
            a=E.relabel(E.join(a,1,2),1,0)
            if i==3*q:
                a=E.union(a,E.leaf(1)); a=E.relabel(E.join(a,0,1),1,0)
        for i in range(2*q):
            v=len(E.leaves); a=E.union(a,E.leaf(1)); R.add(v)
        a=E.relabel(a,2,0);a=E.union(a,E.leaf(2));a=E.join(a,1,2)
        z=check(E,a,R,q);stats[0]+=1;stats[1]+=z[0];stats[2]+=z[1];stats[3]+=z[2];stats[4]=max(stats[4],z[3])
        E=Expr(); a=E.leaf(2);R=set()
        for l in (0,1):
            v=len(E.leaves); a=E.union(a,E.leaf(l));R.add(v);a=E.join(a,l,2)
        for l in (0,1):
            for i in range(q):
                v=len(E.leaves);a=E.union(a,E.leaf(l));R.add(v)
        a=E.relabel(a,2,0);a=E.union(a,E.leaf(2));a=E.join(E.join(a,0,2),1,2)
        z=check(E,a,R,q);stats[0]+=1;stats[1]+=z[0];stats[2]+=z[1];stats[3]+=z[2];stats[4]=max(stats[4],z[3])
    print('PASS',stats)
