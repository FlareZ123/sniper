"""Paired length-two ear extension and incidence-bipartite construction.

H is the direct-edge graph, i.e. complement(G).  Uses the literal
full-VD verifier from pseudoforest_vd_agent43 via block_vd_agent43.
"""
from itertools import combinations, combinations_with_replacement, product
import random
import block_vd_agent43 as b43

def add_ear2_pair(n,H,R,X,Y):
    X=set(X);Y=set(Y);assert len(X)==len(Y)==2
    Q=b43.unused(n,H,R);m=b43.missing(n,R)
    active=set(v for e in Q for v in e)
    A={a for a in range(n) if m[a] in active}
    assert len(H)>=3 and (X!=Y or len(H)>=4)
    if X&Y:
        s=u=min(X&Y)
        r=next(iter(X-{s}));t=next(iter(Y-{u}))
        a,b=next((a,b) for a in A-X for b in A-Y if a!=b)
    else:
        s,u,a,b=next((s,u,a,b) for s in X for u in Y for a in A-X-{u} for b in A-Y-{s} if a!=b)
        r=next(iter(X-{s}));t=next(iter(Y-{u}))
    q,w=m[a],m[b]
    # Donor edges distinct.
    e=next(v if c==q else c for c,v in Q if q in (c,v))
    j=next(v if c==w else c for c,v in Q if w in (c,v) and set((c,v))!=set((q,e)))
    # third edge oriented away from forbidden pairs
    f,g=next((f,g) for c,v in Q for f,g in [(c,v),(v,c)] if f not in (q,e) and g not in (w,j))
    # third edge automatically distinct from donor edges? yes if f not in first, g not in second.
    x,y=n,n+1
    E=set(H)|{(r,x),(s,x),(t,y),(u,y)}
    S=b43.extend(n,R,2)
    for v in {s,u}:S[v][x]=y;S[v][y]=x
    S[x][r]=x;S[x][s]=y;S[y][t]=y;S[y][u]=x
    S[a][x]=q;S[x][a]=e
    S[b][y]=w;S[y][b]=j
    S[x][y]=f;S[y][x]=g
    slotsX=set(range(n))-X-{a}
    slotsY=set(range(n))-Y-{b}
    colsX=set(range(n))-{q,e,f}
    colsY=set(range(n))-{w,j,g}
    if s!=u:
        assert u in slotsX and s in slotsY
        common=colsX&colsY
        if common: k=l=min(common)
        else:k=min(colsX);l=min(colsY)
        S[x][u]=k;S[y][s]=l
        slotsX.remove(u);slotsY.remove(s);colsX.remove(k);colsY.remove(l)
    for v,c in zip(sorted(slotsX),sorted(colsX)):S[x][v]=c
    for v,c in zip(sorted(slotsY),sorted(colsY)):S[y][v]=c
    b43.verify(n+2,E,n+2,S)
    return E,S


K23_ROWS=[
    [None,2,1,4,3],
    [3,None,4,0,2],
    [1,4,None,0,3],
    [4,0,1,None,2],
    [3,2,0,1,None],
]

def incidence_construct(n,H,U):
    """H bipartite, U arbitrary, every vertex outside U has degree <=2."""
    H=b43.normalized(n,H)
    U=set(U); W=set(range(n))-U
    A={v:[] for v in W}
    for r,s in H:
        assert (r in U)!=(s in U)
        if r in W:r,s=s,r
        A[s].append(r)
    assert all(len(a)<=2 for a in A.values())
    if len(H)<=2:
        return b43.construct(n,H)
    U=U|{v for v in W if not A[v]}
    leaves=sorted(v for v in W if len(A[v])==1)
    ears=sorted(v for v in W if len(A[v])==2)
    if len(ears)>=2:
        k0=2 if len(ears)%2==0 else 3
        seedEars=ears[:k0]; seedLeaves=[]
    elif len(ears)==1:
        seedEars=ears[:]; seedLeaves=leaves[:1]
    else:
        seedEars=[]; seedLeaves=leaves[:3]
    seed=sorted(U)+seedEars+seedLeaves
    pos={v:i for i,v in enumerate(seed)}
    B={(min(pos[r],pos[s]),max(pos[r],pos[s])) for r,s in H if r in pos and s in pos}
    N=len(seed)
    witness=b43.construct(N,B)
    if witness is not None:
        k,R=witness;assert k==N
    else:
        # Only possible non-pseudoforest seed: three parallel ears, K2,3.
        assert len(seedEars)==3 and len(B)==6
        X=set(A[seedEars[0]])
        assert all(set(A[v])==X for v in seedEars)
        order=[pos[v] for v in sorted(X)+seedEars]
        R=[[None if u==v else v for v in range(N)] for u in range(N)]
        for i,u in enumerate(order):
            for j,v in enumerate(order):
                if i!=j:R[u][v]=order[K23_ROWS[i][j]]
        b43.verify(N,B,N,R)
    rem=ears[len(seedEars):]
    assert len(rem)%2==0
    for v,w in zip(rem[::2],rem[1::2]):
        B,R=add_ear2_pair(N,B,R,[pos[u] for u in A[v]],[pos[u] for u in A[w]])
        pos[v]=N;pos[w]=N+1;seed.extend((v,w));N+=2
    for v in leaves[len(seedLeaves):]:
        B,R=b43.add_leaf(N,B,R,pos[A[v][0]])
        pos[v]=N;seed.append(v);N+=1
    assert N==n and len(seed)==n and len(pos)==n
    S=[[None if u==v else seed[R[pos[u]][pos[v]]] for v in range(n)] for u in range(n)]
    b43.verify(n,H,n,S)
    return n,S

def main():
    counts={}
    for n in (4,5):
        pairs=list(combinations(range(n),2)); ct=0
        for mask in range(1<<len(pairs)):
            H={e for j,e in enumerate(pairs) if (mask>>j)&1}
            if len(H)<3:continue
            C=b43.cactus_construct(n,H)
            if C is None:continue
            _,R=C
            for X,Y in combinations_with_replacement(pairs,2):
                if X==Y and len(H)==3:continue
                add_ear2_pair(n,H,R,X,Y);ct+=1
        counts[n]=ct
    rng=random.Random(434328)
    randomOps=0
    for _ in range(100):
        n=6;H={(0,1),(1,2),(0,2)};_,R=b43.cactus_construct(n,H)
        # Start with distinct endpoints, then permit repeats once h>=4.
        for j in range(10):
            X=tuple(rng.sample(range(n),2));Y=tuple(rng.sample(range(n),2))
            while len(H)==3 and set(X)==set(Y):Y=tuple(rng.sample(range(n),2))
            H,R=add_ear2_pair(n,H,R,X,Y);n+=2;randomOps+=1
    incidenceCounts={}
    for n in (4,5,6):
        ct=0
        for u in range(n+1):
            U=range(u);W=range(u,n)
            opts=[()]+[(r,) for r in U]+list(combinations(U,2))
            for neigh in product(opts,repeat=len(W)):
                H={(r,v) for v,X in zip(W,neigh) for r in X}
                incidence_construct(n,H,U);ct+=1
        incidenceCounts[n]=ct
    randomIncidence=0
    for n in (8,16,32,64):
        for _ in range(100):
            u=rng.randrange(2,n)
            U=list(range(u));W=list(range(u,n))
            H={(r,v) for v in W for r in rng.sample(U,rng.randrange(3))}
            perm=list(range(n));rng.shuffle(perm)
            H={(perm[r],perm[v]) for r,v in H}
            incidence_construct(n,H,[perm[r] for r in U]);randomIncidence+=1
    b43.verify(5,{(u,v) for u in (0,1) for v in (2,3,4)},5,K23_ROWS)
    print("labeled cactus seed / paired-ear checks:",counts)
    print("random chained paired-ear checks:",randomOps)
    print("exhaustive incidence-side inputs:",incidenceCounts)
    print("random permuted incidence graphs:",randomIncidence)
    print("K2,3 seed checked")
    print("PASS")

if __name__=="__main__":
    main()
