"""Independent exact enumeration of PL 3-spheres up to 8 vertices and their antistars.
No external data. Completeness uses Barnette's known counts 1,2,5,39.
"""
from itertools import combinations, permutations, product
from collections import defaultdict, Counter, deque
from functools import lru_cache


def canon(F, n):
    F = tuple(sorted(tuple(sorted(t)) for t in F))
    # Vertex-local isomorphism invariants: number of containing faces in each dimension,
    # and incidence multiplicities of its edges and triangles. Canonical blocks are
    # ordered lexicographically by invariant; enumerate ALL permutations within blocks.
    edges = Counter(e for t in F for e in combinations(t,2))
    tri = Counter(e for t in F for e in combinations(t,3))
    groups = defaultdict(list)
    for i in range(n):
        sig = (sum(i in t for t in F),tuple(sorted(v for e,v in edges.items() if i in e)),tuple(sorted(v for e,v in tri.items() if i in e)))
        groups[sig].append(i)
    blocks = [groups[s] for s in sorted(groups)]
    # Every candidate ordering assigns old labels to canonical new positions.
    best = None
    for order_blocks in product(*(permutations(b) for b in blocks)):
        order = tuple(x for block in order_blocks for x in block)
        ren = [0]*n
        for i,v in enumerate(order): ren[v]=i
        W=tuple(sorted(sum(1<<ren[v] for v in t) for t in F))
        if best is None or W<best: best=W
    return tuple(tuple(i for i in range(n) if w>>i&1) for w in best)


def faces(F,k): return {e for t in F for e in combinations(t,k)}


def moves(F):
    """All valid 2->3 and 3->2 bistellar flips at fixed vertex count."""
    F=set(F); E=faces(F,2); T=faces(F,3)
    for tri in T:
        S=set(tri); star=[t for t in F if S<=set(t)]
        assert len(star)==2
        e=tuple(sorted(set.union(*(set(t) for t in star))-S))
        assert len(e)==2
        if e not in E:
            yield (F-set(star))|{tuple(sorted(e+edge)) for edge in combinations(tri,2)}
    for e in E:
        S=set(e); star=[t for t in F if S<=set(t)]
        if len(star)!=3: continue
        tri=tuple(sorted(set.union(*(set(t) for t in star))-S))
        if len(tri)==3 and tri not in T and {tuple(sorted(set(t)-S)) for t in star}==set(combinations(tri,2)):
            yield (F-set(star))|{tuple(sorted(tri+(v,))) for v in e}


def subdiv(F,n):
    F=set(F)
    for t in F:
        yield F-{t}|{tuple(sorted(face+(n,))) for face in combinations(t,3)}


def spheres(maxn=8):
    prev={canon(combinations(range(5),4),5)}
    yield 5,prev
    for n in range(6,maxn+1):
        Q=deque(); out=set()
        def add(F):
            c=canon(F,n)
            if c not in out: out.add(c); Q.append(c)
        for F in prev:
            for T in subdiv(F,n-1): add(T)
        while Q:
            F=Q.popleft()
            for G in moves(F): add(G)
        yield n,out
        prev=out


def transpose(a): return list(map(list,zip(*a)))
def mul(a,b):
    bt=transpose(b)
    return [[sum(x*y for x,y in zip(row,col)) for col in bt] for row in a]
def traces(M):
    p=M; n=len(M); T=[]
    for k in range(n):
        T.append(sum(p[i][i] for i in range(n)))
        if k+1<n: p=mul(p,M)
    return tuple(T)


def fingerprint(F):
    FS=[sorted(faces(F,k)) for k in range(1,5)]
    # In a connected orientable PL ball, signed coherent top Gram is 4I - A_dual.
    # Use ordinary graph L0 and unsigned dual A; exact necessary invariant, enough
    # when singleton. Full literal L1/L2 evaluated for any residual collision.
    V,E,T,W=FS
    n=len(V); A=[[0]*n for _ in range(n)]
    for i,j in E: A[i][j]=-1; A[j][i]=-1; A[i][i]+=1; A[j][j]+=1
    D=[[int(i!=j and len(set(t)&set(u))==3) for j,u in enumerate(W)] for i,t in enumerate(W)]
    return tuple(map(len,FS)),traces(A),traces(D)


def full(F):
    FS=[sorted(faces(F,k)) for k in range(1,5)]
    D=[None]
    for k in range(1,4):
        a,b=FS[k-1],FS[k]
        idx={t:i for i,t in enumerate(a)}
        d=[[0]*len(b) for _ in a]
        for j,t in enumerate(b):
            for i in range(k+1): d[idx[t[:i]+t[i+1:]]][j]=(-1)**i
        D.append(d)
    assert all(not any(map(any,mul(D[k],D[k+1]))) for k in (1,2))
    result=[]
    for k,F in enumerate(FS):
        n=len(F); down=mul(transpose(D[k]),D[k]) if k else [[0]*n for _ in range(n)]
        up=mul(D[k+1],transpose(D[k+1])) if k<3 else [[0]*n for _ in range(n)]
        result.append(traces([[x+y for x,y in zip(a,b)] for a,b in zip(down,up)]))
    return tuple(result)


A=((0,1,3,5),(1,2,3,5),(0,3,4,5),(0,2,4,6),(1,2,4,6),(0,3,4,6),(1,2,5,6),(2,3,5,6),(1,4,5,6),(3,4,5,6))
B=((1,2,3,4),(0,1,3,5),(1,3,4,5),(0,2,4,6),(2,3,4,6),(0,1,5,6),(0,2,5,6),(2,3,5,6),(1,4,5,6),(3,4,5,6))


def grams(F):
    fs=[sorted(faces(F,k)) for k in range(1,5)]
    G=[]
    for k in range(1,4):
        a,b=fs[k-1],fs[k]
        idx={t:i for i,t in enumerate(a)}
        d=[[0]*len(b) for _ in a]
        for j,t in enumerate(b):
            for i in range(k+1): d[idx[t[:i]+t[i+1:]]][j]=(-1)**i
        dt=transpose(d)
        G.append(mul(dt,d) if len(b)<=len(a) else mul(d,dt))
    return sum(map(len,fs)), G


def ungraded(balls):
    # Equality of total spectra implies equality of total dimension and moments.
    # Because d^2=0, im D_k and im D_{k+1}^T are orthogonal in the
    # appropriate chain groups; tr(L^r) = 2 sum_k tr((D_k^T D_k)^r), r>=1.
    groups=defaultdict(list)
    for F in sorted(balls):
        d,G=grams(F)
        groups[(d,)].append((F,G,G))
    print('combined candidate count',len(balls),'dimension groups',len(groups),flush=True)
    k=1; complete=[]
    while groups:
        new={}
        for key,g in groups.items():
            if len(g)==1: continue
            h=defaultdict(list)
            for F,G,P in g:
                tr=2*sum(sum(m[i][i] for i in range(len(m))) for m in P)
                h[tr].append((F,G,P))
            for tr,V in h.items():
                if len(V)>1:
                    if k==key[0]: # Newton identities for the total matrix.
                        complete.append(tuple(F for F,G,P in V))
                    else:
                        new[key+(tr,)]=[(F,G,[mul(m,a) for m,a in zip(P,G)]) for F,G,P in V]
        if k<=8 or complete: print('combined power',k,'unresolved groups',len(new),'remaining balls',sum(map(len,new.values())),flush=True)
        groups=new;k+=1
    assert len(complete)==1 and set(complete[0])=={A,B}, complete
    print('unique combined-spectrum pair:',A,B,flush=True)


def run():
    allballs=set()
    for n,S in spheres():
        assert len(S)=={5:1,6:2,7:5,8:39}[n], (n,len(S))
        balls=set()
        for F in S:
            for v in range(n):
                W=[tuple(u-int(u>v) for u in t) for t in F if v not in t]
                assert set.union(*(set(t) for t in W))==set(range(n-1))
                balls.add(canon(W,n-1))
        allballs.update(balls)
        groups=defaultdict(list)
        for F in sorted(balls):groups[fingerprint(F)].append(F)
        residual=[g for g in groups.values() if len(g)>1]
        out=[]
        for g in residual:
            h=defaultdict(list)
            for F in g:h[full(F)].append(F)
            out.extend(x for x in h.values() if len(x)>1)
        print('vertices',n-1,'spheres',len(S),'balls',len(balls),'endpoint groups',len(groups),'endpoint collisions',list(map(len,residual)),'full collisions',list(map(len,out)),flush=True)
        assert not out
    ungraded(allballs)
if __name__=='__main__': run()
