"""Linear-time cactus zero-forcing deletion sensitivity; literal replay."""
import random
from itertools import product
import networkx as nx

NEG = -float('inf')
ID = [[0 if i == j else NEG for j in range(6)] for i in range(6)]
UNIT = (0, NEG, NEG)

def mul(A, B):
    C = [[NEG]*6 for _ in range(6)]
    for i in range(6):
        for k in range(6):
            if A[i][k] == NEG: continue
            for j in range(6):
                C[i][j] = max(C[i][j], A[i][k]+B[k][j])
    return C

def conv(a, b):
    return tuple(max(a[j]+b[i-j] for j in range(i+1)) for i in range(3))

def factor(w, exact=None):
    A = [[NEG]*6 for _ in range(6)]
    for p, q, c in product(range(2), range(2), range(3)):
        k = p+q
        if exact is None or k == exact:
            A[3*p+c][3*q+min(2,c+1-q)] = q+w[k]
    return A

def prefixes(vals, combine, unit):
    p = [unit]
    for a in vals: p.append(combine(p[-1], a))
    s = [unit]*(len(vals)+1)
    for i in range(len(vals)-1,-1,-1): s[i] = combine(vals[i],s[i+1])
    return p,s

def cactus_sensitivity(G):
    """Return (mz(G), {v: mz(G)-mz(G-v)}, block capacity signatures)."""
    T = {v: [] for v in G}
    blocks = {}
    for i, es in enumerate(nx.biconnected_component_edges(G)):
        B = ('block',i)
        H = nx.Graph(es)
        if len(es)==1: vs = list(H)
        else:
            if len(H)!=len(es) or any(d!=2 for _,d in H.degree()):
                raise ValueError('not a cactus')
            start = next(iter(H)); vs=[start]; prev=start; cur=next(iter(H[start]))
            while cur!=start:
                vs.append(cur)
                nxt=next(w for w in H[cur] if w!=prev)
                prev,cur=cur,nxt
        blocks[B]=vs; T[B]=vs
        for v in vs: T[v].append(B)
    M = {}
    def outputs(u):
        ns=T[u]
        if u not in blocks:
            vals=[M.get((v,u),UNIT) for v in ns]
            p,s=prefixes(vals,conv,UNIT)
            for i,v in enumerate(ns):
                z=conv(p[i],s[i+1]); yield v,tuple(max(z[:3-k]) for k in range(3))
        elif len(ns)==2:
            a,b=ns
            for v,w in [(a,b),(b,a)]:
                x=M.get((w,u),(0,0,0)); yield v,(x[0],x[1]+1,NEG)
        else:
            vals=[factor(M.get((v,u),(0,0,0))) for v in ns]
            p,s=prefixes(vals,mul,ID)
            for i,v in enumerate(ns):
                out=[]
                for k in range(3):
                    A=mul(mul(p[i],factor((0,0,0),k)),s[i+1])
                    out.append(max(A[3*b][3*b+2] for b in range(2)))
                yield v,tuple(out)
    parent={}; order=[]; roots=[]
    for v in G:
        if v in parent: continue
        roots.append(v); parent[v]=None; stack=[v]
        while stack:
            u=stack.pop(); order.append(u)
            for w in T[u]:
                if w not in parent: parent[w]=u; stack.append(w)
    for u in reversed(order):
        if parent[u] is not None:
            M[u,parent[u]]=next(a for v,a in outputs(u) if v==parent[u])
    for u in order:
        for v,a in outputs(u): M[u,v]=a
    def local(v):
        a=UNIT
        for B in T[v]: a=conv(a,M[B,v])
        return max(a),max(a)-a[0]
    total=sum(local(v)[0] for v in roots)
    loss={v:local(v)[1] for v in G}
    sig={}
    for B,vs in blocks.items():
        for v in vs:
            z=M[B,v]; c=[max(z[:k+1]) for k in range(3)]
            sig[B,v]=(c[1]-c[0],c[2]-c[1])
            assert all(a in (0,1) for a in sig[B,v])
    return total,loss,sig

def literal(G):
    vs=list(G); pos={v:i for i,v in enumerate(vs)}; n=len(vs)
    adj=[sum(1<<pos[w] for w in G[v]) for v in vs]
    memo={0:True}
    def win(white):
        if white in memo: return memo[white]
        ok=False
        for i,a in enumerate(adj):
            b=a&white
            if not ((white>>i)&1) and b and not b&(b-1) and win(white^b):
                ok=True; break
        memo[white]=ok; return ok
    return max(w.bit_count() for w in range(1<<n) if win(w))

def is_cactus(G):
    for es in nx.biconnected_component_edges(G):
        if len(es)==1: continue
        H=nx.Graph(es)
        if len(H)!=len(es) or any(d!=2 for _,d in H.degree()): return False
    return True

def random_cactus(rng,n):
    G=nx.Graph(); G.add_node(0)
    while len(G)<n:
        root=rng.choice(list(G)); k=rng.randint(1,min(4,n-len(G)))
        fresh=list(range(len(G),len(G)+k)); P=[root]+fresh
        G.add_edges_from(zip(P,P[1:]))
        if k>=2 and rng.randrange(2): G.add_edge(P[-1],root)
    return G

def replay():
    rng=random.Random(390039)
    graphs=[g for g in nx.graph_atlas_g() if is_cactus(g)]
    graphs += [random_cactus(rng,rng.randint(1,11)) for _ in range(240)]
    checks=critical=0; types=set()
    for G in graphs:
        t,loss,sig=cactus_sensitivity(G); types.update(sig.values())
        assert t==literal(G),(G.edges(),t,literal(G))
        critical+=int(bool(G) and all(loss.values()))
        for v in G:
            H=G.copy(); H.remove_node(v)
            assert t-loss[v]==literal(H),(G.edges(),v,t,loss[v],literal(H))
            checks+=1
    for h in range(2,31):
        ell=2*h+1; G=nx.cycle_graph(ell)
        G.add_edges_from((i,ell+i) for i in range(1,ell))
        t,loss,sig=cactus_sensitivity(G)
        assert t==ell+h and all(loss.values())
        assert any(v==0 and s==(0,1) for (_,v),s in sig.items())
        types.update(sig.values())
        if h==2:
            assert t==literal(G)
            for v in G:
                H=G.copy(); H.remove_node(v)
                assert t-loss[v]==literal(H)
                checks+=1
    assert types=={(0,0),(0,1),(1,0),(1,1)}
    print(f'{len(graphs)} cactus graphs, {checks} literal deletions, {critical} nonempty critical, all four signatures, 29 odd-sun-minus-leaf cases PASS')

def hairy_prediction(q):
    n=len(q); Q=sum(q)
    if max(q)>2 or Q<2: return False
    if Q==2: return not any(q[i]==0 and q[i-1]>0 and q[(i+1)%n]>0 for i in range(n))
    if Q==3: return any(q[i]>0 and q[(i+1)%n]>0 for i in range(n))
    for first in (0,1):
        prev=first
        for i in range(n):
            prev=q[i]-prev
            if prev not in (0,1): break
        else:
            if prev==first: return True
    return False

def hairy_replay():
    count=literal_count=deletions=0
    for n in range(3,9):
        degs=[tuple(x[i-1]+x[i] for i in range(n)) for x in product(range(2),repeat=n) if sum(x)>=2]
        for q in product(range(3),repeat=n):
            Q=sum(q); best=-100; crit=False
            for d in degs:
                val=sum(min(a,b) for a,b in zip(q,d))-sum(d)//2
                if val<best: continue
                touched=all((a==0 and b<2) or (a>0 and b>=a) for a,b in zip(q,d))
                if val>best: best=val; crit=touched
                else: crit=crit and touched
            assert crit==hairy_prediction(q),(q,best,crit)
            if n<=5 and n+Q<=10:
                G=nx.cycle_graph(n); z=n
                for i,k in enumerate(q):
                    for j in range(k): G.add_edge(i,z); z+=1
                t,loss,_=cactus_sensitivity(G)
                assert t==n+best==literal(G)
                assert all(loss.values())==crit
                for v in G:
                    H=G.copy(); H.remove_node(v)
                    assert t-loss[v]==literal(H)
                    deletions+=1
                literal_count+=1
            count+=1
    print(f'{count} hairy-cycle words exhaustive omission checks, {literal_count} literal graphs and {deletions} deletions PASS')

if __name__=='__main__':
    replay()
    hairy_replay()
