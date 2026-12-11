"""Finite diagnostics of component parity compression and common witnesses."""
import random,itertools

def forest_components(n,edges):
    p=list(range(n));F=[]
    def root(a):
        while p[a]!=a:a=p[a]
        return a
    for w,s in sorted(edges):
        a,b=[i for i in range(n) if s>>i&1]
        a,b=root(a),root(b)
        if a!=b:p[a]=b;F.append((w,s))
    ids={a:i for i,a in enumerate(sorted(set(root(i) for i in range(n))))}
    return [ids[root(i)] for i in range(n)],F

def compression(n,comp,high):
    H={}
    for w,s in high:
        C=[comp[i] for i in range(n) if s>>i&1]
        if len(set(C))!=len(C):continue
        h=sum(1<<i for i in C)
        H[h]=min(H.get(h,(10**9,0)),(w,s))
    return H

def opts(c,H):
    hs=list(H);best=[(1000,1000,1000,0)]*(1<<c)
    for m in range(1<<len(hs)):
        p=C=L=0
        for i,h in enumerate(hs):
            if m>>i&1:p^=h;C+=h.bit_count()-2;L+=H[h][0]
        for U in range(1<<c):
            a=(C+(U^p).bit_count(),C+L,m.bit_count(),m)
            if a<best[U]:best[U]=a
    return hs,best

def forest(c,hs,m):
    p=list(range(c));seen=set()
    def root(a):
        while p[a]!=a:a=p[a]
        return a
    for i,h in enumerate(hs):
        if not m>>i&1:continue
        vs=[j for j in range(c) if h>>j&1]
        rs=[root(j) for j in vs]
        if len(set(rs))!=len(rs):return False
        for r in rs[1:]:p[r]=rs[0]
    return True

def ord_literal(e,supports):
    # Repeated high factors can be replaced by two squares, so enumerating
    # subsets is exact. Each selected support is allowed at most once.
    a=0;n=len(e)
    def go(j,u,k):
        nonlocal a
        if j==len(supports):a=max(a,k+sum(x//2 for x in u));return
        go(j+1,u,k)
        s=supports[j];V=[i for i in range(n) if s>>i&1]
        if all(u[i] for i in V):
            v=u[:]
            for i in V:v[i]-=1
            go(j+1,v,k+1)
    go(0,e[:],0);return a

def one(n,edges,high):
    comp,F=forest_components(n,edges);c=max(comp)+1
    H=compression(n,comp,high);hs,best=opts(c,H)
    for _,_,_,m in best:assert forest(c,hs,m)
    D=max(a[0] for a in best);U=next(i for i,a in enumerate(best) if a[0]==D)
    Q=0
    for i in range(c):
        a=best[U^(1<<i)];assert a[0]+1==D;Q|=a[3]
    use=[s for _,s in F]+[H[h][1] for i,h in enumerate(hs) if Q>>i&1]
    cap=[1+sum(s>>v&1 for s in use) for v in range(n)]
    for j in range(c):
        vs=[v for v in range(n) if comp[v]==j]
        if sum(cap[v] for v in vs)%2!=(U>>j&1):cap[vs[0]]+=1
    k=(sum(cap)-D)//2+1
    assert ord_literal(cap,[s for _,s in edges+high])<k
    for v in range(n):
        e=cap[:];e[v]+=1
        assert ord_literal(e,use)>=k
    if forest(c,hs,(1<<len(hs))-1):
        p=C=0
        for h in hs:p^=h;C+=h.bit_count()-2
        assert best[p][0]==C and best[p][3]==(1<<len(hs))-1
        return True
    return False

if __name__=='__main__':
    rng=random.Random(5215);f=0
    for _ in range(350):
        n=rng.randrange(2,7)
        es=[s for s in range(1<<n) if s.bit_count()==2]
        hs=[s for s in range(1<<n) if s.bit_count()>=3]
        edges=[(rng.randrange(1,8),s) for s in rng.sample(es,rng.randrange(min(5,len(es))+1))]
        high=[(rng.randrange(8),s) for s in rng.sample(hs,rng.randrange(min(6,len(hs))+1))]
        f+=one(n,edges,high)
    print('PASS 350 literal projected packing witnesses;',f,'incidence-forest full-boundary optima')
