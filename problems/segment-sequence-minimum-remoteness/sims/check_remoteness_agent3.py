from collections import deque
from itertools import product

def tree(edges):
    n = 1 + max(max(a,b) for a,b,l in edges)
    adj=[[] for _ in range(n)]
    for a,b,l in edges:
        assert l>=1
        for _ in range(l-1):
            t=len(adj);adj.append([])
            adj[a].append(t);adj[t].append(a);a=t
        adj[a].append(b);adj[b].append(a)
    return adj

def maximum(adj):
    n=len(adj);best=-1
    for root in range(n):
        d=[-1]*n;d[root]=0;q=deque([root])
        while q:
            v=q.popleft()
            for u in adj[v]:
                if d[u]<0:d[u]=d[v]+1;q.append(u)
        assert min(d)>=0
        best=max(best,sum(d))
    return best

def skeleton(M,d,A,V,C):
    es=[(0,1,M),(1,2,d)];nextv=3
    for u,group in enumerate([A,V,C]):
        for t in group:
            es.append((u,nextv,t));nextv+=1
    return tree(es)

def double(c,A,B):
    es=[(0,1,c)];nextv=2
    for u,group in enumerate([A,B]):
        for t in group:
            es.append((u,nextv,t));nextv+=1
    return tree(es)

def solve(M,d,A,V,C,expected,expected_double):
    ls=[M,d]+A+V+C;L=sum(ls);base=sum(t*(t+1)//2 for t in ls)
    w=lambda t:t*(L-t)
    a,b,c=map(sum,[A,V,C]);x,y,z=map(max,[A,V,C])
    scores=[w(x)+M*(b+d+c)+d*c,w(y)+M*a+d*c,w(z)+d*(a+M+b)+M*a]
    assert max(scores)==expected
    g=skeleton(M,d,A,V,C)
    assert len(g)==L+1 and maximum(g)==base+expected
    best=10**100;arg=None;cases=0
    for i,connector in enumerate(ls):
        rest=ls[:i]+ls[i+1:]
        for mask in range(1<<len(rest)):
            AA=[t for j,t in enumerate(rest) if mask>>j&1]
            BB=[t for j,t in enumerate(rest) if not(mask>>j&1)]
            if min(len(AA),len(BB))<2:continue
            val=max(w(max(AA))+connector*sum(BB),w(max(BB))+connector*sum(AA))
            cases+=1
            if val<best:best=val;arg=(connector,AA,BB)
    assert best==expected_double and best>expected and w(max(ls))>expected
    assert maximum(double(*arg))==base+best
    print('order',L+1,'segments',len(ls),'branch scores',scores,'star',w(max(ls)),'best double',best,'splits',cases,'BFS PASS')
solve(118,29,[29,29],[19],[1]*8,12730,12731)
solve(336,193,[10,10],[27],[1]*3,81217,81218)
checks=0
for M,d,p,q,b,a1,a2 in product(range(1,6),repeat=7):
    if M<d:continue
    z=max(p,q);L=M+d+p+q+b+a1+a2
    assert z*(L-z)>d*(p+q)
    checks+=1
print('seven-segment exclusion regression',checks,'PASS')
