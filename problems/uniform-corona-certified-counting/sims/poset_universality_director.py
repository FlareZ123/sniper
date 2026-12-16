"""Diagnostic for connected degree-2/3 poset realization (not an all-order proof)."""
import itertools
from collections import Counter, defaultdict

def construct(n, arcs):
    degin, degout = [0]*n, [0]*n
    for u,v in arcs:
        degout[u] += 1
        degin[v] += 1
    k = [max(2, degin[t]+2, degout[t]+2) for t in range(n)]
    E, parts = {}, {}
    def add(u,v,m):
        assert u != v and parts[u] != parts[v]
        e = frozenset((u,v))
        assert e not in E
        E[e] = m
    def vert(v,side):
        assert v not in parts
        parts[v] = side
        return v
    def A(t,i): return ('A',t,i)
    def B(t,i): return ('B',t,i)
    for t in range(n):
        for i in range(k[t]):
            vert(A(t,i),0); vert(B(t,i),1)
        for i in range(k[t]):
            add(A(t,i),B(t,i),False)
            add(A(t,(i+1)%k[t]),B(t,i),True)
    ia,ib = [0]*n,[0]*n
    for u,v in arcs:
        add(B(u,ib[u]),A(v,ia[v]),True)
        ib[u] += 1
        ia[v] += 1
    pads,forced = {},{}
    def pad(t,side,i,port):
        p,q,r0,r1,r2 = [vert(('pad',t,side,i,j),side if j<2 else 1-side) for j in range(5)]
        for a in (p,q):
            add(a,r0,False); add(a,r1,True); add(a,r2,True)
        add(port,r0,True)
        forced.update({p:1,q:1,r0:0,r1:0,r2:0})
        pads[t,side,i] = p,r1
    for t in range(n):
        for i in range(ia[t],k[t]): pad(t,0,i,A(t,i))
        for i in range(ib[t],k[t]): pad(t,1,i,B(t,i))
    for t in range(n-1):
        p,r = pads[t,0,k[t]-1]
        pp,rr = pads[t+1,0,k[t+1]-2]
        assert E.pop(frozenset((p,r))) and E.pop(frozenset((pp,rr)))
        add(p,rr,True); add(pp,r,True)
    return k,parts,E,forced

def test_gadget(n, arcs):
    k,parts,E,forced = construct(n,arcs)
    deg,md,adj = Counter(),Counter(),defaultdict(list)
    for (u,v),m in E.items():
        deg[u]+=1; deg[v]+=1
        md[u]+=m; md[v]+=m
        adj[u].append(v); adj[v].append(u)
    assert all(2<=deg[v]<=3 and md[v]<=2 for v in parts)
    seen,todo = set(),[next(iter(parts))]
    while todo:
        v=todo.pop()
        if v not in seen:
            seen.add(v); todo.extend(adj[v])
    assert len(seen)==len(parts)
    def tight(x):
        return all(not x[v] or md[v]==2 for v in parts) and all(
            (not (x[u] and x[v])) if m else (x[u] or x[v])
            for (u,v),m in E.items())
    derived = {v:0 for v in parts if md[v]<2}
    changed=True
    while changed:
        size=len(derived)
        for (u,v),m in E.items():
            for a,b in ((u,v),(v,u)):
                if a in derived and derived[a]==m:
                    assert b not in derived or derived[b]==1-m
                    derived[b]=1-m
        changed=len(derived)>size
    assert derived==forced
    for s in itertools.product((0,1),repeat=n):
        x=dict(forced)
        for t in range(n):
            for i in range(k[t]):
                x['A',t,i]=1-s[t]; x['B',t,i]=s[t]
        assert tight(x)==all(s[u]<=s[v] for u,v in arcs)

if __name__ == '__main__':
    num=0
    for n in range(1,6):
        cand=list(itertools.combinations(range(n),2))
        for mask in range(1<<len(cand)):
            arcs=[e for i,e in enumerate(cand) if mask>>i&1]
            test_gadget(n,arcs)
            num+=1
    print(num,"ordered DAGs passed")
