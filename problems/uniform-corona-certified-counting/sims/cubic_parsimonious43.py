"""Exact diagnostics and parsimonious construction for Agent 43's cubic theorem.
Python 3 standard library only. Proof is in the companion manuscript.
"""
from functools import lru_cache
from itertools import combinations, product

CAP_EDGES = [(0,9),(0,14),(0,19),(1,2),(1,3),(1,20),(2,19),(3,15),
             (4,16),(4,17),(4,18),(5,8),(5,19),(5,21),(6,7),(6,11),
             (6,18),(7,11),(7,13),(8,10),(8,20),(9,14),(9,16),(10,20),
             (10,21),(11,13),(12,13),(12,15),(12,18),(14,21),(15,17),(16,17)]
CAP_MIS = (1,4,6,8,9,13,15,19,21)
CAP_CLIQUES = [[2,19],[1,3],[5,21],[12,15],[6,18],[0,9,14],[4,16,17],
               [7,11,13],[8,10,20]]

def graph(n, edges):
    a = [set() for _ in range(n)]
    for u,v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v and v not in a[u]
        a[u].add(v)
        a[v].add(u)
    return a

def edges_of(g):
    return [(u,v) for u,ns in enumerate(g) for v in ns if u<v]

def is_independent(g, s):
    s=set(s)
    return all(not(g[v] & s) for v in s)

def two_dominating(g,s):
    s=set(s)
    return all(len(g[v]&s)>=2 for v in range(len(g)) if v not in s)

def reach(g, start=0, omit=None):
    seen={start}; stack=[start]
    while stack:
        u=stack.pop()
        for v in g[u]:
            if v not in seen and (omit is None or {u,v}!=set(omit)):
                seen.add(v); stack.append(v)
    return seen

def bridgeless(g):
    return len(reach(g))==len(g) and all(len(reach(g,omit=e))==len(g) for e in edges_of(g))

def maxis_counter(g):
    n=len(g); adj=[sum(1<<u for u in g[v]) for v in range(n)]
    @lru_cache(None)
    def go(mask):
        if not mask: return 0,1
        # Connected-component factorization, essential for easy detached paths.
        comp=mask&-mask; front=comp
        while front:
            bit=front&-front; front^=bit
            new=adj[bit.bit_length()-1]&mask&~comp
            comp|=new; front|=new
        if comp!=mask:
            a,c=go(comp); b,d=go(mask^comp)
            return a+b,c*d
        v=max((i for i in range(n) if mask>>i&1), key=lambda i:(adj[i]&mask).bit_count())
        a,c=go(mask^(1<<v)); b,d=go(mask&~((1<<v)|adj[v])); b+=1
        if a>b:return a,c
        if a<b:return b,d
        return a,c+d
    return go

def connect_even(g):
    n=len(g); t=2 if n%2 else 3
    return graph(n+t+1,edges_of(g)+[(i,n+t) for i in range(n+t)])

def protected_blocks(q):
    # Requires no isolates. For arbitrary input call connect_even first.
    es=[]; ports={}; chosen=[]; unchosen=[]; bonus=[]; off=0
    for v, ns in enumerate(q):
        d=len(ns); assert d>=1
        # T_j=off+2j; F_j=off+2j+1; j=0,...,2d-1
        es.extend((off+i, off+(i+1)%(4*d)) for i in range(4*d))
        w=off+4*d; bonus.append(w)
        es.extend([(w,off+2*d-1),(w,off+4*d-1)])
        chosen.append(tuple(range(off,off+4*d,2))+(w,))
        unchosen.append(tuple(range(off+1,off+4*d,2)))
        for j,u in enumerate(sorted(ns)):
            ports[v,u]=(off+2*j,off+2*(d+j))
        off+=4*d+1
    for v,u in edges_of(q):
        es.extend(zip(ports[v,u],ports[u,v]))
    return graph(off,es),chosen,unchosen,bonus

def reduce_to_cubic(g):
    q=connect_even(g)
    r,t,f,bonus=protected_blocks(q)
    es=edges_of(r); stubs=[v for v,ns in enumerate(r) if len(ns)==2]
    assert all(2<=len(ns)<=3 for ns in r) and len(stubs)%2==0
    caps=[]; off=len(r)
    for u,v in zip(stubs[::2],stubs[1::2]):
        es.extend((off+a,off+b) for a,b in CAP_EDGES)
        es.extend([(u,off+2),(v,off+3)])
        caps.append(tuple(off+i for i in CAP_MIS)); off+=22
    return graph(off,es), q,t,f,bonus,caps

def lift_mis(q_mis,t,f,caps=()):
    s=set(q_mis)
    return set(x for v in range(len(t)) for x in (t[v] if v in s else f[v])) | {x for c in caps for x in c}

def test():
    cap=graph(22,CAP_EDGES)
    assert sorted(x for c in CAP_CLIQUES for x in c)==list(range(22))
    assert all(v in cap[u] for c in CAP_CLIQUES for u,v in combinations(c,2))
    trans=[set(s) for s in product(*CAP_CLIQUES) if is_independent(cap,s)]
    assert trans==[set(CAP_MIS)]
    assert maxis_counter(cap)((1<<22)-1)==(9,1)
    assert [i for i,ns in enumerate(cap) if len(ns)==2]==[2,3]
    assert all(len(ns) in (2,3) for ns in cap) and bridgeless(cap)
    local_checks=0
    for d in range(1,13):
        n=4*d+1; w=n-1
        e=[(i,(i+1)%(4*d)) for i in range(4*d)]+[(w,2*d-1),(w,4*d-1)]
        g=graph(n,e); go=maxis_counter(g); full=(1<<n)-1
        assert go(full)==(2*d+1,1)
        for i,j in product(range(d),range(d,2*d)):
            assert go(full&~((1<<(2*i))|(1<<(2*j))))==(2*d,1)
            local_checks+=1
    checked=0; shapes=0
    for n in range(1,5):
        e=list(combinations(range(n),2))
        for bits in range(1<<len(e)):
            q=graph(n,[p for i,p in enumerate(e) if bits>>i&1])
            if n>1 and len(reach(q))==n:
                r,t,f,_=protected_blocks(q)
                a,c=maxis_counter(q)((1<<n)-1)
                assert maxis_counter(r)((1<<len(r))-1)==(sum(2*len(ns) for ns in q)+a,c)
                for s in combinations(range(n),a):
                    if is_independent(q,s):
                        s=lift_mis(s,t,f)
                        assert is_independent(r,s) and two_dominating(r,s)
                checked+=1
            # Test all transformed instances' shape and a maximum-set lift.
            h,qq,t,f,_,caps=reduce_to_cubic(q)
            a,c=maxis_counter(q)((1<<n)-1)
            s=next(s for s in combinations(range(n),a) if is_independent(q,s))
            s=set(s)|set(range(n,len(qq)-1)); z=lift_mis(s,t,f,caps)
            m=len(edges_of(qq)); nn=len(qq)
            assert len(h)==52*m-10*nn and all(len(ns)==3 for ns in h)
            assert is_independent(h,z) and two_dominating(h,z)
            # Bridges checked for one graph of each size; all-order proof in manuscript.
            if bits==0:assert bridgeless(h)
            shapes+=1
    print('cap: 2592 clique transversals, unique MIS, bridgeless')
    print('local forbidden-port pairs:',local_checks)
    print('exact connected input MIS counts:',checked)
    print('cubic graph shape and 2-dominating lifts:',shapes)

if __name__=='__main__':test()
