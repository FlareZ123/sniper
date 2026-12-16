from itertools import product,combinations
from collections import Counter

def graph(rs):
    n=4+sum(rs)
    adj=[set() for _ in range(n)]
    def edge(u,v): adj[u].add(v); adj[v].add(u)
    cliques=[]; off=4
    for i,r in enumerate(rs):
        Q=[i,(i+1)%4]+list(range(off,off+r)); off+=r
        cliques.append(Q)
        for a,b in combinations(Q,2): edge(a,b)
    return adj,cliques

def add(adj,Q):
    a=[s.copy() for s in adj]; n=len(a); a.append(set(Q))
    for q in Q: a[q].add(n)
    return a

def distances(adj):
    n=len(adj); D=[]
    for v in range(n):
        d=[n]*n; d[v]=0; q=[v]
        for x in q:
            for y in adj[x]:
                if d[y]==n: d[y]=d[x]+1; q.append(y)
        assert len(q)==n; D.append(d)
    return D

def gap(adj,root=None):
    D=distances(adj); n=len(adj); edges=[(a,b) for a in range(n) for b in adj[a] if a<b]
    pairs=combinations(range(n),2) if root is None else ((root,b) for b in range(n) if b!=root)
    return sum(sum((D[a][i]-D[a][j])*(D[b][i]-D[b][j])<0 for i,j in edges)-D[a][b] for a,b in pairs)

def check():
    k=0
    for rs in product(range(4),repeat=4):
        adj,cs=graph(rs)
        for i,Q in enumerate(cs):
            c=gap(add(adj,Q),len(adj))
            assert c==2+3*rs[(i+2)%4],(rs,i,c)
            k+=1
    print('full clique gain formula',k,'PASS')
    k=0; four=Counter(); lo=Counter()
    for r,s in product(range(8),repeat=2):
        if r+s<1: continue
        adj,cs=graph([r,s,0,0]); assert gap(adj)==2*len(adj)
        for i,M in enumerate(cs):
            for q in range(2,len(M)+1):
                for Q in combinations(M,q):
                    c=gap(add(adj,Q),len(adj)); k+=1
                    assert c!=3,(r,s,i,Q,c)
                    if c==4:
                        assert len(M)==3 and set(Q)=={i,(i+1)%4},(r,s,i,Q)
                        four[(r,s,i)]+=1
    print('simplicial extension gain 3 exclusion and gain4 classification',k,'PASS')
    for n in range(6,23):
        adj,cs=graph([n-6,0,0,0]); u=add(adj,[1,2]); g=add(u,[1,2]); assert gap(g)==2*n+2,(n,gap(g))
    print('second minimum witnesses 6..22 PASS')
    # sharp n=11 example: K9 + two-vertex attached triangle chain
    h=[set(range(9))-{i} for i in range(9)]; h=add(h,[0,1]); h=add(h,[0,9]); assert gap(h)==23
    print('sharp n=11 witness PASS')
if __name__=='__main__': check()

def connected_graphs(n):
    edges=list(combinations(range(n),2))
    for mask in range(1<<len(edges)):
        adj=[set() for _ in range(n)]
        for i,(a,b) in enumerate(edges):
            if mask>>i&1: adj[a].add(b); adj[b].add(a)
        seen={0}; stack=[0]
        for v in stack:
            for w in adj[v]-seen: seen.add(w); stack.append(w)
        if len(seen)==n: yield adj

def side_terms(X):
    A=len(X); N=X[0]; O=set(range(1,A))-N
    edges=[(z,w) for z in N for w in X[z]&O]
    E=len(edges); T=sum(1+len(X[w]-(X[z]|{z})) for z,w in edges)
    return len(N),len(O),E,T,gap(add(X,range(A)))

def two_sides(X,Y):
    A,B=len(X),len(Y)
    # p=0,q=1; X in 2..A+1; Y in A+2..A+B+1; crossing roots first
    G=[{1}|set(range(2,A+2)),{0}|set(range(A+2,A+B+2))]
    G += [{0}|{x+2 for x in N} for N in X]
    G += [{1}|{y+A+2 for y in N} for N in Y]
    G[2].add(A+2);G[A+2].add(2)
    return G

def check_sides():
    gs=[G for n in range(1,5) for G in connected_graphs(n)]
    k=0
    for X,Y in product(gs,repeat=2):
        A,B=len(X),len(Y)
        i,hX,E,T,eX=side_terms(X); j,hY,F,U,eY=side_terms(Y)
        eta=gap(two_sides(X,Y));slack=eta-2*(A+B+2)
        formula=(A-1)*(B-1)+eX+eY+2*i*j+2*(hX+hY)+(1+j)*E+(1+i)*F+T+U
        assert slack==formula,(X,Y,slack,formula)
        assert slack!=1
        if slack==2:
            assert (A==1 and B==3 and j==2 and eY==2) or (B==1 and A==3 and i==2 and eX==2)
        k+=1
    print('two-side exact slack identity',k,'PASS')

if __name__=='__main__': check_sides()
