"""Polynomial exact skew propagation-time spectrum on trees (NetworkX)."""
import itertools
import networkx as nx
INF=10**12
BAD=(INF,INF)
ZERO=(0,INF)

def best(*xs):
    return (min(x[0] for x in xs),min(x[1] for x in xs)) if xs else BAD

def join(x,y):
    a,b=x;c,d=y
    return (min(INF,a+c),min(INF,b+c,a+d,b+d))

def pref(A):
    out=[BAD]
    for x in A:out.append(best(out[-1],x))
    return out

def suff(A):
    out=[BAD]*(len(A)+1)
    for i in range(len(A)-1,-1,-1):out[i]=best(out[i+1],A[i])
    return out

def column(children,p):
    # D[c][t]: parent row certifies c, time t, flag (max p occurs in subtree)
    D=[[BAD]*(p+1) for _ in range(2)]
    for t in range(p+1):
        z=1 if t==0 else 0
        f=(INF,z) if t==p else (z,INF)
        s=[f,BAD]
        for R in children:
            s=[join(s[0],R[0][t]),best(join(s[1],R[0][t]),join(s[0],R[1][t]),join(s[1],R[1][t]))]
        if t==0:D[0][t]=s[0]
        else:D[0][t]=s[1];D[1][t]=best(*s)
    return D

def row(children,p):
    # R[e][t]: parent column label t, row certifies e; subtree flag excludes parent.
    pref0=[pref(D[0]) for D in children]
    allzero=ZERO
    for D in children:allzero=join(allzero,D[0][0])
    A1=[BAD]*(p+2);A2=A1[:];P=A1[:];C0=A1[:];C1=A1[:]
    for M in range(1,p+1):
        # Repeated maximum: number of child maxima (truncated at two).
        s=[ZERO,BAD,BAD]
        # Unique maximum: number of child winners (0/1), runner-up present (0/1).
        u=[[ZERO,BAD],[BAD,BAD]]
        for D,pr in zip(children,pref0):
            low,eq=pr[M],D[0][M]
            s=[join(s[0],low),best(join(s[1],low),join(s[0],eq)),best(join(s[2],low),join(s[1],eq),join(s[2],eq))]
            v=[[BAD,BAD],[BAD,BAD]]
            options=[(0,0,pr[M-1]),(0,1,D[0][M-1]),(1,0,D[1][M])]
            for w in range(2):
                for r in range(2):
                    for dw,dr,cost in options:
                        if w+dw<=1:v[w+dw][r|dr]=best(v[w+dw][r|dr],join(u[w][r],cost))
            u=v
        A1[M]=best(s[1],s[2]);A2[M]=s[2]
        P[M]=best(*u[0]) if M==1 else u[0][1]
        C0[M]=best(*u[1]);C1[M]=u[1][1]
    SA=suff(A2);SC=suff(C1)
    R=[[BAD]*(p+1) for _ in range(2)]
    for t in range(p+1):
        R[0][t]=best(A1[t],SA[t+1],C0[t+1],SC[t+2],allzero if t==0 else BAD)
        R[1][t]=P[t]
    return R

def side_cost(G,X,p):
    """Return (min seed count with exact max<p, min count with max=p)."""
    if not X:return (INF,0) if p==0 else ZERO
    root=next(iter(X));parent={root:None};order=[root]
    for v in order:
        for u in G[v]:
            if u!=parent[v]:parent[u]=v;order.append(u)
    tab={}
    for v in reversed(order):
        children=[tab.pop(u) for u in G[v] if parent.get(u)==v]
        tab[v]=column(children,p) if v in X else row(children,p)
    return best(*tab[root][0])

def spectrum(G):
    assert nx.is_tree(G)
    X,Y=map(set,nx.bipartite.sets(G))
    sides=[]
    for C in (X,Y):
        vals=[side_cost(G,C,p)[1] for p in range(len(C)+1)]
        z=min(vals);sides.append((z,{p for p,v in enumerate(vals) if v==z}))
    (a,A),(b,B)=sides
    return a+b,{p for p in A if p>=min(B)}|{p for p in B if p>=min(A)}

def brute_side(G,X):
    X=list(X);R=[set(G[v]) for v in G if v not in X];ans={}
    for k in range(len(X)+1):
        for B in itertools.combinations(X,k):
            W=set(X)-set(B);t=0
            while W:
                hit=set()
                for N in R:
                    x=N&W
                    if len(x)==1:hit.update(x)
                if not hit:break
                W-=hit;t+=1
            if not W:ans[t]=min(ans.get(t,INF),k)
    return ans

def regression(nmax=11):
    tests=0;trees=0
    for n in range(1,nmax+1):
        for G in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
            X,Y=map(set,nx.bipartite.sets(G));trees+=1
            for C in (X,Y):
                ans=brute_side(G,C)
                for p in range(len(C)+1):
                    got=side_cost(G,C,p)
                    want=(min((z for t,z in ans.items() if t<p),default=INF),ans.get(p,INF))
                    assert got==want,(G.edges(),C,p,got,want)
                    tests+=1
        print('through n',n,'trees',trees,'threshold-side checks',tests,flush=True)
    print('PASS')
if __name__=='__main__':regression()
