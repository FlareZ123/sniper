"""Tree-convex signed demand graph and bounded cycle-rank 3-coloring.

Uses the exact SCC 2-SAT and grounded-L test generator in pq_boundary_agent50.
Arbitrary vertex lists, a supplied pivot, and arbitrary simple graphs.
"""
from collections import defaultdict, deque
from itertools import combinations, product
from random import Random
from pq_boundary_agent50 import graph, sat2 as _sat2, brute


def sat2(n,C):
    if any(not c for c in C): return None
    return _sat2(n,C)


class DSU:
    def __init__(self,V): self.p={v:v for v in V}
    def find(self,v):
        while self.p[v]!=v:
            self.p[v]=self.p[self.p[v]]; v=self.p[v]
        return v
    def union(self,u,v):
        u,v=self.find(u),self.find(v)
        if u==v: return False
        self.p[v]=u; return True


def key(i,j): return (i,j) if i<j else (j,i)


def raw_bad(D):
    return any(len(A|B)>2 for A in D[0] for B in D[1])


def choose_tree(q,sets,D):
    """Maximum connectivity weight, minimum raw conflict count as tie-break."""
    W=defaultdict(int)
    for S in sets:
        for e in combinations(sorted(S),2): W[e]+=1
    edges=list(combinations(range(q),2))
    edges.sort(key=lambda e:(-W[e],raw_bad(D[e]) if e in D else False,e))
    d=DSU(range(q)); T=set()
    for e in edges:
        if d.union(*e): T.add(e)
    delta=sum(len(S)-1 for S in sets)-sum(W[e] for e in T)
    assert delta>=0
    H=T.copy()
    for S in sets:
        d=DSU(S)
        for e in combinations(sorted(S),2):
            if e in H: d.union(*e)
        r=min(S)
        for v in sorted(S):
            if d.union(r,v): H.add(key(r,v))
    assert len(H)-len(T)<=delta
    return T,H,delta


def cycles(q,E):
    """Fundamental-cycle column masks; zero exactly for bridges."""
    F=[[] for _ in range(q)]; d=DSU(range(q)); extra=[]
    col={e:0 for e in E}
    for u,v in sorted(E):
        if d.union(u,v): F[u].append(v); F[v].append(u)
        else: extra.append((u,v))
    for i,(u,v) in enumerate(extra):
        par={u:-1}; Q=[u]
        for w in Q:
            if w==v: break
            for a in F[w]:
                if a not in par: par[a]=w; Q.append(a)
        col[u,v]|=1<<i
        w=v
        while w!=u:
            a=par[w]; col[key(w,a)]|=1<<i; w=a
    return col,F,len(extra)


def solve_branch(G,p,L,side,cid,q,Z,fZ):
    """Color 0 at pivot; components numbered 1..q; node 0 is absolute root."""
    n=len(G); X=set(side); R=[u for u in range(n) if u not in X and u!=p and u not in Z]
    L=L[:]
    for u,c in zip(Z,fZ):
        if not L[u]&(1<<c): return None,None
        for v in G[u]:
            if v in Z:
                if fZ[Z.index(v)]==c: return None,None
            else: L[v]&=~(1<<c)
    if not L[p]&1 or any(not L[u] for u in range(n)): return None,None
    S=[]; D=defaultdict(lambda:[set(),set()]); C=[]; scope={}; force=set()
    def demand(i,j,b,A):
        assert i!=j
        D[key(i,j)][b].add(frozenset(v+1 for v in A))
    def addset(J):
        if len(J)>1: S.append(frozenset(J))
    for u in X:
        m=L[u]&6
        if m==0: return None,None
        if m in (2,4):
            i=cid[u]; addset({0,i}); demand(0,i,(m==4)^side[u],[])
    for u in R:
        sig=defaultdict(set)
        for x in G[u]&X: sig[cid[x]].add(side[x])
        assert sig
        if not L[u]&1: C.append((-(u+1),))
        if not L[u]&6 or any(len(z)==2 for z in sig.values()):
            force.add(u); C.append((u+1,)); continue
        J=scope[u]={i:next(iter(z)) for i,z in sig.items()}
        addset(J)
        for i,j in combinations(J,2): demand(i,j,J[i]^J[j],[u])
        if L[u]&6 in (2,4):
            addset(set(J)|{0}); b=1^(L[u]&6==4)
            for i,a in J.items(): demand(0,i,b^a,[u])
    for u in R:
        for v in G[u]:
            if v<=u or v not in R: continue
            C.append((-(u+1),-(v+1)))
            if u in force or v in force: continue
            A,B=scope[u],scope[v]; inter=A.keys()&B.keys()
            if inter:
                if any(A[i]==B[i] for i in inter): C.append((u+1,v+1))
            else:
                addset(set(A)|set(B))
                for i,a in A.items():
                    for j,b in B.items(): demand(i,j,1^a^b,[u,v])
    T,H,delta=choose_tree(q+1,S,D)
    raw=sum(raw_bad(D[e]) for e in T if e in D)
    D={e:d for e,d in D.items() if e in H}
    for d in D.values():
        for A in d[0]:
            for B in d[1]:
                U=A|B
                if len(U)<=2: C.append(tuple(U))
    if sat2(n,C) is None: return None,(delta,0,0,0,raw)
    # Delete demands that cannot be active under the binary core.
    for e,d in list(D.items()):
        D[e]=[set(A for A in Ls if sat2(n,C+[(-v,) for v in A]) is not None) for Ls in d]
        if not any(D[e]): del D[e]
    col,F,r=cycles(q+1,D)
    assert r<=delta
    mix=[e for e,d in D.items() if all(d) and col[e]]
    exc=[e for e,d in D.items() if not col[e] and any(
        len(A|B)>2 and sat2(n,C+[(-v,) for v in A|B]) is not None
        for A in d[0] for B in d[1])]
    one=[e for e,d in D.items() if col[e] and not all(d)]
    stats=(delta,r,len(mix),len(exc),raw)
    default={e:int(bool(d[1])) for e,d in D.items() if not all(d)}
    for bvec in product((0,1),repeat=len(mix)+len(exc)):
        fixed=dict(zip(mix+exc,bvec)); base=C[:]; t0=default|fixed
        for e,t in fixed.items(): base.extend(tuple(A) for A in D[e][1^t])
        if sat2(n,base) is None: continue
        target=0
        for e,t in t0.items():
            if t: target^=col[e]
        # The zero vector has the empty repair. Otherwise any inclusion-minimal
        # repair has linearly independent columns and size at most r.
        for k in range(min(r,len(one))+1) if target else [0]:
            for Q in combinations(one,k):
                v=0
                for e in Q: v^=col[e]
                if v!=target: continue
                C1=base[:]
                for e in Q: C1.extend(tuple(A) for A in D[e][default[e]])
                y=sat2(n,C1)
                if y is None: continue
                t=t0.copy()
                for e in Q: t[e]^=1
                for e,d in D.items():
                    act=[i for i in (0,1) if any(not any(y[v] for v in A) for A in d[i])]
                    assert len(act)<=1
                    if e not in t: t[e]=act[0] if act else 0
                    assert not act or t[e]==act[0]
                x={}
                for u in range(q+1):
                    if u in x: continue
                    x[u]=0; Q2=[u]
                    for w in Q2:
                        for a in F[w]:
                            if a not in x: x[a]=x[w]^t[key(w,a)]; Q2.append(a)
                assert all(x[i]^x[j]==b for (i,j),b in t.items())
                f=[-1]*n; f[p]=0
                for u,c in zip(Z,fZ): f[u]=c
                for u in X: f[u]=1+(x[cid[u]]^side[u])
                for u in R:
                    if y[u+1]: f[u]=0
                    else:
                        i,a=next(iter(scope[u].items())); f[u]=1+(1^x[i]^a)
                assert all(L[u]&(1<<f[u]) for u in range(n))
                assert all(f[u]!=f[v] for u in range(n) for v in G[u])
                return f,stats
    return None,stats


def solve(G,p,masks=None):
    n=len(G); L=[7]*n if masks is None else masks[:]
    X=G[p]; side={}; cid={}; q=0
    for s in sorted(X):
        if s in side: continue
        q+=1; side[s]=0; Q=[s]
        for u in Q:
            cid[u]=q
            for v in G[u]&X:
                if v not in side: side[v]=side[u]^1; Q.append(v)
                elif side[v]==side[u]: return None,[]
    Z=[u for u in range(n) if u!=p and u not in X and not G[u]&X]
    stats=[]
    # Relabel colors for each allowed pivot choice. In the relabeled instance
    # the pivot is 0; all actual list masks are transported exactly.
    for c in range(3):
        if not L[p]&(1<<c): continue
        perm=[c]+[a for a in range(3) if a!=c]
        M=[sum(1<<i for i,a in enumerate(perm) if l&(1<<a)) for l in L]
        for fZ in product(*[[a for a in range(3) if M[u]&(1<<a)] for u in Z]):
            f,s=solve_branch(G,p,M,side,cid,q,Z,fZ)
            if s is not None: stats.append(s)
            if f is not None: return [perm[a] for a in f],stats
    return None,stats


def scope_star_family(s,m,q):
    """Previous b=0 left family plus right path with non-path-convex scopes."""
    h=[]; end=[]; X={}; D={}; U={}; stride=4*(m+q+1)
    def add(height):
        i=len(h); h.append(2*height); end.append(i); return i
    H=lambda i:stride*(s-i)
    for i in range(1,s+1):
        if i<s:
            for j in range(m,0,-1): D[i,j]=add(H(i+1)+q+2*j)
        for j in range(q,0,-1): X[i,j]=add(H(i)+j)
        if i>1:
            for j in range(1,m+1): U[i,j]=add(H(i)+q+2*j+1)
    p=add(H(0)+stride)
    for v in X.values(): end[v]=p
    for (i,j),v in D.items(): end[v]=U[i+1,j]
    W=[]
    for j in range(2,q+1):
        w=add(j); h[w]+=1; W.append(w); end[X[s,j]]=w
    end[X[s,1]]=W[-1]
    for a,b in zip(W,W[1:]): end[a]=b
    G=graph(h,end)
    assert len(set(h))==len(h)
    for j,w in enumerate(W,2): assert G[w]&G[p]=={X[s,1],X[s,j]}
    return G,p


def tests():
    rng=Random(505042); ct=0; cy=0; mix=0; exc=0; yes=0; maxdelta=0
    def check(G,p,L):
        nonlocal ct,cy,mix,exc,yes,maxdelta
        f,S=solve(G,p,L)
        ans=False
        for c in range(3):
            perm=[c]+[a for a in range(3) if a!=c]
            M=[sum(1<<i for i,a in enumerate(perm) if l&(1<<a)) for l in L]
            if brute(G,p,M): ans=True; break
        assert (f is not None)==ans,(G,p,L,S)
        if f is not None: assert all(L[u]&(1<<f[u]) for u in range(len(G)))
        ct+=1; yes+=f is not None; cy+=any(s[1]>0 for s in S)
        mix+=any(s[2]>0 for s in S); exc+=any(s[3]>0 for s in S)
        maxdelta=max([maxdelta]+[s[0] for s in S])
    for i in range(4000):
        n=rng.randrange(1,12); p=rng.randrange(n)
        h=list(range(n)); rng.shuffle(h)
        e=[rng.randrange(u,n) for u in range(n)]
        G=graph(h,e); L=[rng.randrange(1,8) for u in range(n)]
        if i%3==0: L=[7]*n
        check(G,p,L)
    for i in range(3500):
        n=rng.randrange(1,12); p=rng.randrange(n)
        G=[set() for _ in range(n)]
        for u,v in combinations(range(n),2):
            if rng.randrange(4)==0: G[u].add(v); G[v].add(u)
        L=[rng.randrange(1,8) for u in range(n)]
        if i%3==0: L=[7]*n
        check(G,p,L)
    for i in range(1200):
        q=rng.randrange(2,7); n=q+rng.randrange(1,7)+1; p=q
        G=[set() for _ in range(n)]
        def edge(u,v): G[u].add(v); G[v].add(u)
        for u in range(q): edge(u,p)
        for u in range(q+1,n):
            for v in rng.sample(range(q),rng.randrange(1,q+1)): edge(u,v)
        for u,v in combinations(range(q+1,n),2):
            if rng.randrange(3)==0: edge(u,v)
        L=[7 if i%3==0 else rng.randrange(1,8) for u in range(n)]
        check(G,p,L)
    # Three disjoint singleton scopes and the triangle of binary demands on
    # the orientation nodes. All defaults are 1, so a cycle repair is needed.
    G=[set() for _ in range(7)]; p=6
    def edge(u,v): G[u].add(v); G[v].add(u)
    for i in range(3): edge(i,p); edge(i,i+3)
    for u,v in combinations(range(3,6),2): edge(u,v)
    f,S=solve(G,p); assert f is not None and any(s[1]==1 and s[2]==0 for s in S)
    f,S=solve(G,p,[7,7,7,6,6,6,1]); assert f is None
    for s,m,q in [(3,2,4),(4,3,5),(8,5,6),(16,8,8),(24,10,12)]:
        G,p=scope_star_family(s,m,q); f,S=solve(G,p); assert f is not None and S[-1]==(0,0,0,0,0),S
    print('PASS',ct,'arbitrary-list decisions;',cy,'cycle;',mix,'mixed-cycle;',exc,'exceptional-bridge;',yes,'YES; max delta',maxdelta,'; cycle repair witness; 5 star families')

if __name__=='__main__': tests()
