"""One-extra-seed residual quotient and minimal fort recurrence."""
import collections
import networkx as nx

def closure(g,B):
    B=set(B)
    Wdeg={v:sum(w not in B for w in g[v]) for v in g}
    q=collections.deque(v for v in B if Wdeg[v]==1)
    while q:
        u=q.popleft()
        if Wdeg[u]!=1:continue
        v=next(v for v in g[u] if v not in B)
        B.add(v)
        if Wdeg[v]==1:q.append(v)
        for w in g[v]:
            Wdeg[w]-=1
            if w in B and Wdeg[w]==1:q.append(w)
    return B

def quotient(g,B):
    """Return closure, virtual components, Q, paired neighbors, feasible roots."""
    B=closure(g,B); W=set(g)-B
    if not W:return B,[],None,{},[]
    H=nx.Graph(); H.add_nodes_from(W)
    for u in B:
        N=[v for v in g[u] if v in W]
        if len(N)>2:return B,[],None,{},[]
        if len(N)==2:H.add_edge(*N)
    lab={}; comps=[]
    for i,C in enumerate(nx.connected_components(H)):
        comps.append(C)
        for u in C:lab[u]=i
    Q=nx.Graph(); Q.add_nodes_from(range(len(comps)))
    pairs={}
    for u in W:
        N=[v for v in g[u] if v in W];i=lab[u]
        for v in N:Q.add_edge(i,lab[v])
        if len(N)>2:return B,[],None,{},[]
        if len(N)==2:
            if i in pairs:return B,[],None,{},[]
            pairs[i]=[lab[v] for v in N]
    if not nx.is_tree(Q):return B,[],None,{},[]
    parent,order=rooted(Q,0)
    delta=[0]*len(comps)
    for x,allowed in pairs.items():
        delta[0]+=1
        for y in allowed:
            if parent[x]==y:
                delta[0]-=1;delta[x]+=1
            else:
                assert parent[y]==x
                delta[y]-=1
    for x in order:
        if parent[x]!=-1:delta[x]+=delta[parent[x]]
    roots=[x for x in Q if delta[x]==0]
    return B,comps,Q,pairs,roots

def rooted(Q,r):
    parent={r:-1};order=[r]
    for x in order:
        for y in Q[x]:
            if y!=parent[x]:parent[y]=x;order.append(y)
    return parent,order

def extensions(g,B):
    B,C,Q,pairs,roots=quotient(g,B)
    if len(B)==len(g):return set(g)
    return set().union(*(C[r] for r in roots))

def fort_count(C,Q,pairs,roots):
    assert roots
    r=roots[0]
    p,order=rooted(Q,r)
    A={}; B={}; D={}
    for x in reversed(order):
        prod=1
        if x not in pairs:
            for y in Q[x]:
                if y!=p[x]:prod*=A[y]+D[y]
            A[x]=B[x]=prod;D[x]=0
        else:
            assert p[x] in pairs[x]
            d=next(y for y in pairs[x] if y!=p[x])
            for y in Q[x]:
                if y not in (p[x],d):prod*=A[y]+D[y]
            B[x]=prod*(A[d]+D[d]); A[x]=prod*D[d]; D[x]=B[d]
    return B[r]

def brute_forts(g):
    n=len(g); N=[sum(1<<j for j in g[i]) for i in range(n)]; out=[]
    for k in range(1,n+1):
        import itertools
        for S in itertools.combinations(range(n),k):
            s=sum(1<<i for i in S)
            if any(f&s==f for f in out):continue
            if all(s>>i&1 or (N[i]&s).bit_count()!=1 for i in range(n)):out.append(s)
    return out

def check(limit=12):
    from diamond_reconfig_agent32 import minimum_sets
    count=0;nsets=0;deletion_cases=0;arbitrary_cases=0;residue_cases=0;fort_total=0
    for n in range(1,limit+1):
        for g in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
            g,B=minimum_sets(g);nsets+=len(B);forts=brute_forts(g);seen=set()
            def test(s,oracle):
                nonlocal residue_cases,fort_total
                C={v for v in range(n) if s>>v&1}
                closed,comps,Q,pairs,roots=quotient(g,C)
                alg=set(g) if len(closed)==n else set().union(*(comps[r] for r in roots))
                assert alg==oracle,(g.edges(),s,alg,oracle)
                if roots:
                    w=sum(1<<v for v in g if v not in closed)
                    if w not in seen:
                        seen.add(w)
                        f=[a for a in forts if a&w==a]
                        a=fort_count(comps,Q,pairs,roots)
                        assert a==len(f),(g.edges(),s,w,a,f)
                        fort_total+=a;residue_cases+=1
            for s in B:
                for u in range(n):
                    if not s>>u&1:continue
                    t=s^(1<<u)
                    oracle={v for v in range(n) if (t|1<<v) in B}
                    test(t,oracle);deletion_cases+=1
            if n<=8:
                for s in range(1<<n):
                    C={v for v in range(n) if s>>v&1}
                    oracle={v for v in range(n) if len(closure(g,C|{v}))==n}
                    test(s,oracle);arbitrary_cases+=1
            count+=1
        print(n,count,nsets,deletion_cases,arbitrary_cases,residue_cases,fort_total,flush=True)
    print('PASS',count,'trees;',nsets,'minimum sets;',deletion_cases,'single deletions;',arbitrary_cases,'arbitrary blue sets;',residue_cases,'distinct one-deficient residues;',fort_total,'minimal forts counted')
if __name__=='__main__':
    import sys
    check(int(sys.argv[1]) if len(sys.argv)>1 else 12)
