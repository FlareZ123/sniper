"""Exact checks for interval virtual conflicts. Standard library only."""
from itertools import product, combinations
from random import Random
from collections import defaultdict

C = frozenset(range(3))

def graph(h, end):
    n = len(h)
    return {(i, j) for i in range(n) for j in range(i+1, n)
            if j <= end[i] and h[i] < h[j]}

def adjacent(E, i, j):
    return (min(i,j), max(i,j)) in E

def valid(E, x):
    return all(x[i] != x[j] for i,j in E)

def models(E, lists):
    return [x for x in product(*map(sorted, lists)) if valid(E,x)]

def has_barrier(E, P, n):
    P = sorted(P); B = set(range(n)) - set(P)
    for p in P:
        left = [u for u in P if u < p]; right = [v for v in P if p < v]
        if any(adjacent(E,u,v) for u in left for v in right): return False
        rem = {w for w in B if not adjacent(E,p,w)}
        while rem:
            todo = [rem.pop()]; comp = set(todo)
            while todo:
                u = todo.pop(); nn = {v for v in rem if adjacent(E,u,v)}
                rem -= nn; comp |= nn; todo += sorted(nn)
            if (any(adjacent(E,u,w) for u in left for w in comp) and
                any(adjacent(E,v,w) for v in right for w in comp)):
                return False
    return True

def brute_project(E, lists):
    """Independent exact reference: enumerate all binary models, not full colorings.
    Repeated unary closure; direct full-full edges included in the projection.
    Returns full anchors, stable lists, forbidden ordered literal pairs, or None.
    """
    L = list(map(frozenset, lists)); n=len(L)
    while True:
        if any(not x for x in L): return None
        P = [i for i in range(n) if len(L[i]) == 3]
        B = [i for i in range(n) if len(L[i]) < 3]
        eb = [(i,j) for i,j in E if i in B and j in B]
        bm=[]
        for vals in product(*(sorted(L[i]) for i in B)):
            x=dict(zip(B,vals))
            if valid(eb,x): bm.append(x)
        if not bm: return None
        avail = {(i,c): {k for k,x in enumerate(bm)
                          if all(x[j] != c for j in B if adjacent(E,i,j))}
                 for i in P for c in C}
        changed=False
        for i in P:
            new=frozenset(c for c in C if avail[i,c])
            if new != L[i]: L[i]=new; changed=True
        if changed: continue
        F=set()
        for i,j in combinations(P,2):
            for a,b in product(C,repeat=2):
                if (a==b and adjacent(E,i,j)) or not (avail[i,a]&avail[j,b]):
                    F.add((i,a,j,b))
        return P,L,F

def bad(F,i,a,j,b):
    return (i,a,j,b) in F if i<j else (j,b,i,a) in F

def primal(F):
    return {(i,j) for i,a,j,b in F}

def two_witness(F,i,a,j,b,k):
    return next(((x,y) for x,y in product(C,repeat=2)
                 if x!=y and bad(F,i,a,k,x) and bad(F,k,y,j,b)), None)

def check_property(P,F):
    for i,a,j,b in F:
        for k in P:
            if i<k<j: assert two_witness(F,i,a,j,b,k) is not None

def branches(P,F,a,b):
    """Disjoint restrictions for a clique interval, not necessarily feasible.
    Each dict assigns a nonempty sublist to every variable of that interval.
    """
    V=[i for i in P if a<=i<=b]; I=V[1:-1]
    if a==b:
        yield from ({a:frozenset({c})} for c in C); return
    ca,cb=next((x,y) for x,y in product(C,repeat=2) if bad(F,a,x,b,y))
    xy={k:two_witness(F,a,ca,b,cb,k) for k in I}
    assert all(t is not None for t in xy.values())
    for i,j,ac,bc in product([a]+I,I+[b],C,C):
        if i==j: continue
        L={k:set(C) for k in V}; L[a]&={ac}; L[b]&={bc}
        if i!=a: L[i]&={xy[i][0]}
        if j!=b: L[j]&={xy[j][1]}
        for k in I:
            x,y=xy[k]
            if k>i: L[k].discard(x)
            if k<j: L[k].discard(y)
        # Propagate the explicitly fixed witness colors using the original CSP.
        for u in [a,b]+([i] if i!=a else [])+([j] if j!=b else []):
            if len(L[u])!=1: break
            c=next(iter(L[u]))
            for v in V:
                if v!=u: L[v]={d for d in L[v] if not bad(F,u,c,v,d)}
        if all(L.values()):
            assert all(len(s)<=2 for s in L.values()), (V,i,j,L,F)
            yield {k:frozenset(s) for k,s in L.items()}

def greedy_cover(P,F):
    H=primal(F); out=[]; k=0
    while k<len(P):
        a=P[k]; b=max([a]+[j for i,j in H if i==a and j in P])
        z=P.index(b); out.append(P[k:z+1]); k=z+1
    return out

def csp_model(P,F,x):
    X=dict(zip(P,x)); return all(X[i]!=a or X[j]!=b for i,a,j,b in F)

def fit(L,x):
    return all(x[k] in s for k,s in L.items())

def sat2(P,F,L):
    """Literal forbidden-pair 2SAT; each variable has one or two values."""
    if any(not L[i] or len(L[i])>2 for i in P): return False
    # Duplicate a singleton as two identical choices; both states denote same color.
    vals={i:sorted(L[i]) if len(L[i])==2 else [next(iter(L[i]))]*2 for i in P}
    ix={i:k for k,i in enumerate(P)}; g=[set() for _ in range(2*len(P))]
    for i,a,j,b in F:
        if i not in ix or j not in ix: continue
        for s,t in product(range(2),repeat=2):
            if vals[i][s]==a and vals[j][t]==b:
                u=2*ix[i]+s; v=2*ix[j]+t
                g[u].add(v^1); g[v].add(u^1)
    for u in range(len(g)):
        seen={u}; stack=[u]
        while stack:
            w=stack.pop(); nxt=g[w]-seen; seen|=nxt; stack+=sorted(nxt)
        if u^1 in seen:
            # only contradiction if the complementary state also reaches u
            seen2={u^1}; stack=[u^1]
            while stack:
                w=stack.pop(); nxt=g[w]-seen2; seen2|=nxt; stack+=sorted(nxt)
            if u in seen2: return False
    return True

def cover_solve(P,F,base=None):
    if not P: return True
    if base is None: base={i:C for i in P}
    blocks=greedy_cover(P,F)
    def go(t,L):
        if t==len(blocks): return sat2(P,F,L)
        Q=blocks[t]
        for D in branches(P,F,Q[0],Q[-1]):
            R=L.copy(); R.update({i:R[i]&s for i,s in D.items()})
            if all(R.values()) and go(t+1,R): return True
        return False
    return go(0,base.copy())

def batched_solve(P,F,cuts):
    """Exact block DP with pinned incoming and outgoing active boundaries."""
    H=primal(F); n=len(P); pos={i:k for k,i in enumerate(P)}
    def boundary(t):
        return tuple(i for i in P[:t] if any(u==i and pos[v]>=t for u,v in H))
    table={()}
    for a,b in zip(cuts,cuts[1:]):
        I,O=boundary(a),boundary(b); Q=P[a:b]; cur=set(); Qs=set(Q)
        FF={(i,x,j,y) for i,x,j,y in F if i in Qs and j in Qs}
        for word in table:
            IN=dict(zip(I,word))
            for out in product(C,repeat=len(O)):
                OUT=dict(zip(O,out))
                if any(IN[i]!=OUT[i] for i in set(I)&set(O)): continue
                L={i:set(C) for i in Q}
                for i in Q:
                    if i in OUT: L[i]&={OUT[i]}
                    for u,c in IN.items():
                        L[i]={d for d in L[i] if not bad(F,u,c,i,d)}
                if all(L.values()) and cover_solve(Q,FF,{i:frozenset(s) for i,s in L.items()}):
                    cur.add(out)
        table=cur
        if not table: return False
    return bool(table)

def family(k,m,z):
    """Chain of k clique intervals of length m, bridges, pendant K_{z,z}."""
    scopes=[(j*m,(j+1)*m-1) for j in range(k)]
    scopes += [(j*m-1,j*m) for j in range(1,k)]
    scopes.sort(); p=k*m; ids=[]; records=[]
    for j in range(p):
        for a,b in scopes:
            if a!=j: continue
            sid=len(ids); ids.append(('B',a,b,sid,0));
            for t in range(z): ids.append(('V',a,b,sid,t))
            for t in range(z): ids.append(('U',a,b,sid,t))
        ids.append(('P',j,j,-1,0))
    P=[i for i,r in enumerate(ids) if r[0]=='P']; Bscope={}
    n=len(ids); h=[0]*n; e=list(range(n)); L=[]
    band=10*(z+1)
    for i,(typ,a,b,sid,t) in enumerate(ids):
        if typ=='P': h[i]=band*(n+1)+i; L.append(C); continue
        base=band*(n-sid); L.append(frozenset({0,1}))
        if typ=='B':
            h[i]=base; e[i]=P[b]; Bscope[i]=(a,b)
        elif typ=='V': h[i]=base-z-t; e[i]=sid+2*z
        else: h[i]=base+2*z-t
    E=graph(h,e)
    # The only P-neighbors are exactly the indicated scope; all pendant vertices
    # form a complete bipartite graph with the B stem on the V side.
    for i in range(n):
        if i in P: continue
        target={P[t] for t in range(Bscope[i][0],Bscope[i][1]+1)} if i in Bscope else set()
        assert {j for j in P if adjacent(E,i,j)}==target
    expected=set()
    for a,b in scopes:
        expected |= set(combinations(P[a:b+1],2))
    return E,L,P,expected

def main():
    rng=Random(5504042); count=intervals=colors=batched=demotions=nontrivial=0
    for n in range(3,10):
        for _ in range(260):
            h=list(range(n)); rng.shuffle(h); e=[rng.randrange(i,n) for i in range(n)]
            E=graph(h,e)
            # P is a global height upper ideal, with only consecutive P-P edges.
            q=rng.randrange(1,min(n,6)+1); P0=sorted(sorted(range(n),key=lambda i:h[i])[-q:])
            if any(adjacent(E,a,b) for i,a in enumerate(P0) for b in P0[i+2:]): continue
            assert has_barrier(E,P0,n)
            L=[C if i in P0 else frozenset(rng.sample(range(3),rng.choice([1,2,2,2]))) for i in range(n)]
            ans=models(E,L); proj=brute_project(E,L); count+=1
            if proj is None: assert not ans; continue
            P,S,F=proj; assert has_barrier(E,P,n); demotions+=len(P)<len(P0)
            check_property(P,F)
            good={x for x in product(C,repeat=len(P)) if csp_model(P,F,x)}
            assert good=={tuple(x[i] for i in P) for x in ans}
            assert cover_solve(P,F)==bool(ans)
            if P:
                cuts=[0]+[i for i in range(1,len(P)) if rng.random()<.45]+[len(P)]
                assert batched_solve(P,F,cuts)==bool(ans); batched+=1
            H=primal(F); nontrivial+=bool(H)
            for a,b in H:
                ds=list(branches(P,F,a,b)); intervals+=1
                for x in good:
                    X=dict(zip(P,x)); assert sum(fit(D,X) for D in ds)==1; colors+=1
            Q=greedy_cover(P,F)
            reps=[v[0] for v in Q]
            assert not any((i,j) in H for i,j in combinations(reps,2))
            assert all((i,j) in H for v in Q for i,j in combinations(v,2))
    # Direct constructed examples, brute force only small binary part.
    for k,m,z in [(1,4,0),(2,3,0),(3,2,0),(1,3,2),(2,2,1)]:
        E,L,P,expected=family(k,m,z); proj=brute_project(E,L)
        assert proj is not None and proj[0]==P and primal(proj[2])==expected
        assert check_property(P,proj[2]) is None
        assert batched_solve(P,proj[2],list(range(0,len(P)+1,m)))
    for k,m,z in [(12,30,8),(20,15,12)]:
        E,L,P,H=family(k,m,z)
        # Structural formula, no exponential B enumeration needed for these.
        assert max(sum(i in edge for edge in H) for i in P)>=m-1
        for t in range(m,len(P),m):
            assert len({i for i,j in H if i in P[:t] and j in P[t:]})==1
    print('PASS random',count,'nontrivial',nontrivial,'demotion',demotions,
          'intervals',intervals,'disjoint model checks',colors,'batched',batched)
    print('PASS five exact and two structural clique-chain families')

if __name__=='__main__': main()
