"""Literal graph constructions and independent total-domination tree DP."""
from collections import deque

class Tree:
    def __init__(self):self.adj=[]
    def vertex(self,p=None):
        i=len(self.adj);self.adj.append(set())
        if p is not None:self.adj[p].add(i);self.adj[i].add(p)
        return i
    def leaves(self,p,k=1):return [self.vertex(p) for _ in range(k)]
    def evaluate(self):
        G=self.adj;n=len(G);assert sum(map(len,G))==2*n-2
        def cc(S):
            S=set(S);c=0
            while S:
                c+=1;todo=[S.pop()]
                while todo:
                    v=todo.pop()
                    for u in G[v]&S:S.remove(u);todo.append(u)
            return c
        L={i for i in range(n) if len(G[i])==1};S=set().union(*(G[i] for i in L))
        D2={i for i in range(n) if len(G[i])==2};H=set().union(*(G[i] for i in D2))
        def depth(v):
            dist={v:0};q=deque([v])
            while q:
                u=q.popleft()
                for w in G[u]:
                    if w not in dist:dist[w]=dist[u]+1;q.append(w)
            assert len(dist)==n
            return max(dist,key=dist.get),max(dist.values())
        diameter=depth(depth(0)[0])[1]
        INF=n+1
        def dp(v,p):
            children=[dp(u,v) for u in G[v] if u!=p];out={}
            for parent in (0,1):
                for sel in (0,1):
                    f=[0,INF]
                    for child in children:
                        nxt=[INF,INF]
                        for has in (0,1):
                            for take in (0,1):nxt[has|take]=min(nxt[has|take],f[has]+child[sel,take])
                        f=nxt
                    out[parent,sel]=sel+(min(f) if parent else f[1])
            return out
        table=dp(0,-1);d=min(table[0,0],table[0,1]);return n,d,cc(S|L)+cc(D2|H),cc(H),diameter%2==1

def branch351(T,r):
    s=T.vertex(r);T.leaves(s);v=T.vertex(s);t=T.vertex(v)
    for _ in range(2):
        a=T.vertex(t);T.leaves(a);z=T.vertex(a)
        for _ in range(2):p=T.vertex(z);T.leaves(p)

def family351(m,j=0):
    assert m>=2;T=Tree();r=T.vertex()
    for _ in range(m):branch351(T,r)
    for _ in range(j+int(m==2)):T.leaves(T.vertex(r),2)
    return T

def branch354(T,r):
    t=T.vertex(r);ss=[]
    for _ in range(2):
        v=T.vertex(t);s=T.vertex(v);ss.append(s);T.leaves(s);p=T.vertex(s);T.leaves(p)
    return ss

def family354(m,j=0,bicentral=False):
    T=Tree();r=T.vertex();ss=[]
    if bicentral:
        assert m>=3;q=T.vertex(r);a=1 if m==3 else 2
        if m==3:T.leaves(r)
        for _ in range(a):ss+=branch354(T,r)
        for _ in range(m-a):ss+=branch354(T,q)
    else:
        assert m>=2
        for _ in range(m):ss+=branch354(T,r)
        y=T.vertex(r);T.leaves(y);p=T.vertex(y);T.leaves(p)
    for _ in range(j):T.leaves(T.vertex(ss[0]))
    return T

def low351(d):
    T=Tree()
    if d==2:
        r=T.vertex();T.leaves(r,2);return T
    r=T.vertex();T.leaves(T.vertex(r))
    for _ in range(d-2):T.leaves(T.vertex(r),2)
    return T

def low354(d):
    T=Tree();r=T.vertex();T.leaves(r,2)
    for _ in range(d-1):T.leaves(T.vertex(r))
    return T

def low_bicentral(d):
    T=Tree();r=T.vertex();q=T.vertex(r)
    if d==2:T.leaves(r,2);T.leaves(q);return T
    if 4<=d<=7:
        T.leaves(r);T.leaves(q);T.leaves(T.vertex(r))
        for _ in range(d-3):T.leaves(T.vertex(q))
    else:
        assert d>=8
        m=d//2
        for k,x in [(2,r),(m-2,q)]:
            for _ in range(k):
                s=T.vertex(x);T.leaves(s);T.leaves(T.vertex(s))
                if d%2 and x==r:T.leaves(T.vertex(s));d-=1
    return T

if __name__=='__main__':
    tests=0
    for m in range(2,31):
        for j in range(8 if m==2 else 9):
            n,d,K,c,bi=family351(m,j).evaluate();assert (n,d,K)==(18*m+1+3*(j+int(m==2)),9*m+1+j+int(m==2),10*m+j+int(m==2));tests+=1
        for j in range(4):
            n,d,K,c,bi=family354(m,j).evaluate();assert (n,d,c,bi)==(11*m+5+2*j,4*m+3+j,5*m+2+j,False);tests+=1
            if m>=3:
                n,d,K,c,bi=family354(m,j,True).evaluate();assert (n,d,c,bi)==(11*m+2+int(m==3)+2*j,4*m+2+j,5*m+j,True);tests+=1
    for d in range(2,20):
        n,dd,K,c,bi=low351(d).evaluate();assert d==dd==K;tests+=1
        n,dd,K,c,bi=low354(d).evaluate();assert d==dd==c;tests+=1
        if d!=3:
            n,dd,K,c,bi=low_bicentral(d).evaluate();assert dd==d and bi and c==d-int(4<=d<=7);tests+=1
    print('PASS',tests,'literal constructions, exact minimum total domination and component/center counts')
