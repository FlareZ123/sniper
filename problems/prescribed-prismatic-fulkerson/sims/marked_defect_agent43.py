"""Exact marked-mod-four diagnostic; Python 3, no dependencies."""
from itertools import product, permutations, combinations
from functools import lru_cache

def signed_graph(blue,a=0):
    n=len(blue); singles={}; D=[]; twist=[]
    for layer,cyc in enumerate((list(range(n)),list(blue))):
        i=cyc.index(a); q=cyc[i+1:]+cyc[:i]
        for j in range(0,n-1,2):
            x,y=layer*n+q[j],layer*n+q[j+1]; singles[x]=y; singles[y]=x
        for j in range(1,n-2,2):D.append((layer*n+q[j],layer*n+q[j+1]))
        twist.append(len(D));D.append((layer*n+q[0],layer*n+q[-1]))
    cycles=[]; seen=set()
    for v in singles:
        if v in seen:continue
        q=[];u=v;typ=0
        while u not in seen:
            seen.add(u);q.append(u);u=singles[u] if typ==0 else (u+n)%(2*n);typ^=1
        assert u==v and typ==0;cycles.append(q)
    if len(cycles)!=1:return None
    p={v:i for i,v in enumerate(cycles[0])};ch=[sorted((p[u],p[v])) for u,v in D];adj=[0]*len(D)
    for i,(a,b) in enumerate(ch):
        for j,(c,d) in enumerate(ch[:i]):
            if a<c<b<d or c<a<d<b:adj[i]|=1<<j;adj[j]|=1<<i
    return adj,*twist

def graph_info(n,E):
    adj=[set() for _ in range(n)]
    for u,v in E:adj[u].add(v);adj[v].add(u)
    comps=[];side={}
    for u in range(n):
        if u in side:continue
        Q=[u];side[u]=0
        for x in Q:
            for y in adj[x]:
                if y not in side:side[y]=side[x]^1;Q.append(y)
                elif side[y]==side[x]:return None
        comps.append(set(Q))
    return adj,comps,side

def tails_info(n,E,p,q):
    info=graph_info(n,E)
    if info is None:return None
    adj,comps,side=info;k=len(E)
    if k-n+len(comps)!=1:return None
    C=next(c for c in comps if p in c)
    if q not in C or sum(len(adj[v]) for v in C)!=2*k:return None
    active=set(C);Q=[v for v in C if len(adj[v])==1]
    for v in Q:
        if v not in active:continue
        active.remove(v)
        for w in adj[v]&active:
            if len(adj[w]&active)==1:Q.append(w)
    cyc=active
    def proj(v):
        W=[(v,)];seen={v}
        for P in W:
            if P[-1] in cyc:return P
            for u in adj[P[-1]]-seen:seen.add(u);W.append(P+(u,))
        raise AssertionError('missing cycle')
    A,B=proj(p),proj(q)
    t=len(A)+len(B)-2
    if A[-1]==B[-1] or set(A[:-1])&set(B[:-1]) or k!=t+len(cyc):return None
    return t

def direct(n,E,p,q):
    z=[0,0]
    for c in product(range(3),repeat=n):
        if c[p]!=0:continue
        d=0
        for u,v in E:
            if c[u]!=c[v]:d^=1<<u|1<<v
        if d==(1<<p|1<<q):
            if c[q]==0:z[0]+=1
            elif c[q]==1:z[1]+=1
    assert z[0]%2==0
    return z[0]//2,z[1]

def formula(n,E,p,q):
    adj=[set() for _ in range(n)]
    for u,v in E:adj[u].add(v);adj[v].add(u)
    S=D=0;counts=[0]*n;extras=[0]*n;tails=[0]*n
    def b(l):return (2**l-(-1)**l)//3
    def walk(P):
        nonlocal S,D
        if P[-1]==q:
            l=len(P)-1;W=set(P);e=sum(not(u in W and v in W) for u,v in E)
            counts[l]+=1;extras[l]+=e
            D+=3**(n-l-1)*b(l)+2*e
            if l>=2:S+=3**(n-l-1)*b(l-1)+2*e
            return
        for v in adj[P[-1]]-set(P):walk(P+(v,))
    walk((p,));forest=S%4,D%4
    for mask in range(1<<len(E)):
        F=[e for i,e in enumerate(E) if mask>>i&1]
        t=tails_info(n,F,p,q)
        if t is not None:tails[t]+=1;D+=2;S+=2*(t>0)
    return (S%4,D%4),forest,counts,extras,tails

if __name__=='__main__':
    checks=0
    for n in range(2,6):
        edges=list(combinations(range(n),2))
        for mask in range(1<<len(edges)):
            E=[e for i,e in enumerate(edges) if mask>>i&1]
            # Relabeling every ordered marked pair to (0,1) is exact.
            p,q=0,1
            res=formula(n,E,p,q)[0];z=direct(n,E,p,q)
            assert res==tuple(x%4 for x in z),(n,E,z,res);checks+=1
    print('PASS',checks,'all-labelled-graph fixed-pair comparisons through n=5')
    for blue in [(0,2,3,6,1,5,4),(0,1,3,5,2,6,4),(0,1,3,7,2,4,5,8,6)]:
        adj,p,q=signed_graph(blue);n=len(adj);E=[(u,v) for u in range(n) for v in range(u) if adj[u]>>v&1]
        z=direct(n,E,p,q);res,forest,paths,extras,tails=formula(n,E,p,q)
        assert res==tuple(x%4 for x in z)
        print(blue,'adj',adj,'marks',p,q,'counts',z,'residues',res,'forest',forest,'paths',paths,'extras',extras,'tails',tails)
