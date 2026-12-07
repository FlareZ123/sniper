"""Exact signed-boundary reduction for the common-cut pivot subclass.

Colors 0,1,2. Pivot fixed to 0; masks are symmetric in 1,2.
The algorithm is exact whenever all residual scopes are nonempty intervals
of bipartite separator components and every residual edge joins touching
or intersecting scopes. Raises ValueError outside that subclass.
"""
from itertools import product, permutations
from random import Random
import sys


def graph(h, end):
    n = len(h)
    G = [set() for _ in h]
    for i in range(n):
        for j in range(i+1, end[i]+1):
            if h[i] < h[j]:
                G[i].add(j); G[j].add(i)
    return G


def sat2(n, clauses):
    """Return Boolean values indexed from 1, or None."""
    A = [[] for _ in range(2*n)]; R = [[] for _ in A]
    def node(a): return 2*(abs(a)-1)+(a < 0)
    def arc(a,b):
        A[a].append(b); R[b].append(a)
    for cl in clauses:
        a=node(cl[0]); b=node(cl[-1]); arc(a^1,b); arc(b^1,a)
    seen=set(); order=[]
    for s in range(2*n):
        if s in seen: continue
        seen.add(s); stack=[(s,0)]
        while stack:
            u,i=stack[-1]
            if i==len(A[u]):
                order.append(u); stack.pop(); continue
            v=A[u][i]; stack[-1]=(u,i+1)
            if v not in seen:
                seen.add(v); stack.append((v,0))
    comp=[-1]*(2*n); c=0
    for s in reversed(order):
        if comp[s]>=0: continue
        comp[s]=c; stack=[s]
        while stack:
            u=stack.pop()
            for v in R[u]:
                if comp[v]<0: comp[v]=c; stack.append(v)
        c+=1
    if any(comp[2*i]==comp[2*i+1] for i in range(n)): return None
    return [False]+[comp[2*i]>comp[2*i+1] for i in range(n)]


def solve(G,p,masks=None,prune=True):
    """Return (coloring or None, (raw, reduced) exceptional counts)."""
    n=len(G); masks=[7]*n if masks is None else masks
    if any((m&6) not in (0,6) for m in masks):
        raise ValueError('nonsymmetric list')
    X=set(G[p]); V=[v for v in range(n) if v!=p and v not in X]
    side={}; cid={}; comps=[]
    # The component order is the supplied X vertex order (minimum anchor).
    for s in sorted(X):
        if s in side: continue
        K=[]; side[s]=0; stack=[s]; i=len(comps)
        while stack:
            u=stack.pop(); K.append(u); cid[u]=i
            for v in G[u]&X:
                if v not in side: side[v]=side[u]^1; stack.append(v)
                elif side[v]==side[u]: return None,(0,0)
        comps.append(K)
    if not masks[p]&1 or any(not masks[v]&6 for v in X): return None,(0,0)
    q=len(comps); sc={}; forced=set(); D=[[[],[]] for _ in range(max(0,q-1))]
    C=[]
    def demand(s,bit,*vs): D[s][bit].append(tuple(sorted(set(v+1 for v in vs))))
    for u in V:
        sig={}
        for x in G[u]&X: sig.setdefault(cid[x],set()).add(side[x])
        if not sig: raise ValueError('empty scope')
        ids=sorted(sig)
        if ids!=list(range(ids[0],ids[-1]+1)): raise ValueError('noninterval scope')
        sc[u]={i:next(iter(sig[i])) for i in ids}
        if not masks[u]&1: C.append((-(u+1),))
        if not masks[u]&6 or any(len(z)==2 for z in sig.values()):
            forced.add(u); C.append((u+1,))
        else:
            for i in ids[:-1]: demand(i,sc[u][i]^sc[u][i+1],u)
    for u in V:
        for v in G[u]:
            if v not in sc or v<=u: continue
            C.append((-(u+1),-(v+1)))
            if u in forced or v in forced: continue
            A=sc[u]; B=sc[v]; common=A.keys()&B.keys()
            if common:
                if any(A[i]==B[i] for i in common): C.append((u+1,v+1))
            else:
                if max(A)>max(B): A,B=B,A
                s=max(A)
                if s+1!=min(B): raise ValueError('separated scopes')
                demand(s,1^A[s]^B[s+1],u,v)
    long=[[] for _ in D]
    for s,(D0,D1) in enumerate(D):
        for a in D0:
            for b in D1:
                cl=tuple(sorted(set(a+b)))
                if len(cl)<=2: C.append(cl)
                else: long[s].append(cl)
    # All positive 3/4-clauses implied by the binary core can be discarded.
    raw=sum(bool(L) for L in long)
    if sat2(n,C) is None: return None,(raw,0)
    E=[]
    for s,L in enumerate(long):
        if any(not prune or sat2(n,C+[(-v,) for v in cl]) is not None
               for cl in set(L)): E.append(s)
    for bits in product((0,1),repeat=len(E)):
        fixed=dict(zip(E,bits)); C1=C[:]
        for s,b in fixed.items(): C1.extend(D[s][1^b])
        y=sat2(n,C1)
        if y is None: continue
        t=[]
        for s,(D0,D1) in enumerate(D):
            active=[b for b,L in enumerate((D0,D1)) if any(not any(y[v] for v in cl) for cl in L)]
            assert len(active)<=1
            b=fixed.get(s,active[0] if active else 0)
            assert not active or b==active[0]
            t.append(b)
        x=[0]*q
        for i,b in enumerate(t): x[i+1]=x[i]^b
        f=[-1]*n; f[p]=0
        for v in X: f[v]=1+(x[cid[v]]^side[v])
        for u in V:
            if y[u+1]: f[u]=0
            else:
                assert u not in forced
                i=min(sc[u]); f[u]=1+(1^x[i]^sc[u][i])
        assert all(masks[v]&(1<<f[v]) for v in range(n))
        assert all(f[u]!=f[v] for u in range(n) for v in G[u])
        return f,(raw,len(E))
    return None,(raw,len(E))


def brute(G,p,masks):
    n=len(G); f=[-1]*n
    if not masks[p]&1: return False
    f[p]=0
    def go():
        un=[u for u in range(n) if f[u]<0]
        if not un: return True
        def opts(u): return [c for c in range(3) if masks[u]&(1<<c) and all(f[v]!=c for v in G[u])]
        u=min(un,key=lambda u:(len(opts(u)),-len(G[u])))
        for c in opts(u):
            f[u]=c
            if go(): return True
        f[u]=-1; return False
    return go()


def family(s,m,q):
    """p at end; X_i clone blocks, D_i-U_i bicliques, D_i-U_(i+1) matchings."""
    h=[]; end=[]; X={}; D={}; U={}; stride=4*(m+q+1)
    def add(height):
        i=len(h); h.append(height); end.append(i); return i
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
    G=graph(h,end)
    exp=[set() for _ in h]
    def edge(a,b): exp[a].add(b); exp[b].add(a)
    for (i,j),v in X.items():
        edge(v,p)
        for k in range(1,m+1):
            if i<s: edge(v,D[i,k])
            if i>1: edge(v,U[i,k])
    for (i,j),v in D.items():
        edge(v,U[i+1,j])
        if i>1:
            for k in range(1,m+1): edge(v,U[i,k])
    assert G==exp and len(set(h))==len(h)
    return G,p


def tests():
    rng=Random(504042); exhaustive=0; random=0; signed=0; exceptions=0; skipped=0; yes=0
    def check(G,p,masks):
        nonlocal signed,exceptions,yes,skipped
        try: f,b=solve(G,p,masks)
        except ValueError:
            skipped+=1; return False
        assert (f is not None)==brute(G,p,masks),(G,p,masks,b)
        signed+=any(G[u]&G[p] for u in G[p]); exceptions+=b[1]>0; yes+=f is not None
        return True
    for n in range(1,7):
        for h0 in permutations(range(n-1)):
            h=h0+(n-1,)
            for e in product(*(range(i,n) for i in range(n))):
                G=graph(h,e); exhaustive+=check(G,n-1,[7]*n)
    for z in range(16000):
        n=rng.randrange(3,13); h=list(range(n)); rng.shuffle(h); p=h.index(n-1)
        if z%2==0: h[p],h[-1]=h[-1],h[p]; p=n-1
        e=[rng.randrange(i,n) for i in range(n)]; G=graph(h,e)
        masks=[rng.choice([1,6,7,7,7,7]) for _ in h]; masks[p]=7
        for v in G[p]: masks[v]=7
        random+=check(G,p,masks)
    # Arbitrary signed interval-scope instances exercise both kinds of
    # demand, including opposing binary demands (four-literal resolvents).
    synthetic=0; exc_synthetic=0
    for z in range(3000):
        q=rng.randrange(2,5); k=rng.randrange(2,9); p=2*q+k
        G=[set() for _ in range(p+1)]
        def edge(a,b): G[a].add(b); G[b].add(a)
        for i in range(q):
            edge(2*i,2*i+1); edge(p,2*i); edge(p,2*i+1)
        scopes={}
        for u in range(2*q,p):
            l=rng.randrange(q); r=rng.randrange(l,q); scopes[u]=(l,r)
            for i in range(l,r+1):
                b=rng.randrange(2); edge(u,2*i+b)
                if rng.randrange(20)==0: edge(u,2*i+(b^1))
        for u,(l,r) in scopes.items():
            for v,(a,b) in scopes.items():
                if u<v and l<=b+1 and a<=r+1 and rng.randrange(3)==0: edge(u,v)
        masks=[7]*(p+1)
        for u in scopes: masks[u]=rng.choice([1,6,7,7,7,7])
        f,b=solve(G,p,masks)
        assert (f is not None)==brute(G,p,masks)
        synthetic+=1; exc_synthetic+=b[1]>0
        f0,b0=solve(G,p,masks,prune=False)
        assert (f0 is not None)==(f is not None) and b0[1]>=b[1]
    # A true ternary obstruction: X={2,4}; w=0 spans both, u=1,v=3 touch.
    h=[4,1,8,2,6,9]; e=[4,3,5,4,5,5]; G=graph(h,e)
    assert G==[{2,4},{2,3},{0,1,5},{1,4},{0,3,5},{2,4}]
    f,b=solve(G,5,[6,6,7,6,7,1]); assert f is None and b==(1,1)
    f,b=solve(G,5,[7]*6); assert f is not None and b==(1,1)
    for s,m,q in [(2,2,2),(3,2,2),(4,3,3),(8,5,5),(16,8,8),(32,12,12)]:
        G,p=family(s,m,q); f,b=solve(G,p); assert f is not None and b==(0,0)
    print('PASS',exhaustive,'exhaustive;',random,'random;',signed,'signed;',exceptions,'exceptional;',yes,'YES;',skipped,'out-of-scope;',synthetic,'synthetic;',exc_synthetic,'synthetic exceptional; 6 families')

if __name__=='__main__': tests()
