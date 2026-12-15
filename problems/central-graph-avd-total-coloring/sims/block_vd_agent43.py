"""Block gluing and long-ear extensions of full VD central-graph colorings.

All graphs in this file are DIRECT-edge graphs H=complement(G).
The row representation and literal verifier are in pseudoforest_vd_agent43.
"""
from itertools import combinations
import random
from pseudoforest_vd_agent43 import normalized, components, construct, verify

def block_edges(n,H):
    """Tarjan's edge blocks, including single-edge bridges."""
    A=[[] for _ in range(n)]
    for u,v in H:
        A[u].append(v); A[v].append(u)
    order=[-1]*n; low=[-1]*n; stack=[]; blocks=[]; tick=0
    def dfs(u,parent):
        nonlocal tick
        order[u]=low[u]=tick; tick+=1
        for v in A[u]:
            e=(min(u,v),max(u,v))
            if order[v]<0:
                stack.append(e); dfs(v,u); low[u]=min(low[u],low[v])
                if low[v]>=order[u]:
                    B=set()
                    while True:
                        f=stack.pop(); B.add(f)
                        if f==e: break
                    blocks.append(B)
            elif v!=parent and order[v]<order[u]:
                stack.append(e); low[u]=min(low[u],order[v])
    for u in range(n):
        if order[u]<0:
            dfs(u,-1)
            assert not stack
    assert set().union(*blocks)==H if blocks else not H
    return blocks

def vertices(E):
    return {u for e in E for u in e}

def cactus_pieces(n,H):
    """Return pseudoforest pieces with >=3 edges, or None if not cactus."""
    cycles=[]; bridges=set()
    for B in block_edges(n,H):
        if len(B)==1:
            bridges.update(B); continue
        deg={}
        for u,v in B:
            deg[u]=deg.get(u,0)+1; deg[v]=deg.get(v,0)+1
        if not all(d==2 for d in deg.values()): return None
        cycles.append(set(B))
    A,cs=components(n,bridges)
    trees=[]
    for C,h in cs:
        if h:
            E={(u,v) for u,v in bridges if u in C}
            assert len(E)==h
            trees.append(E)
    # Merge each bridge tree touching a cycle into one incident cycle piece.
    # Record original cycle vertices, not expanded pieces, for this choice.
    cv=[vertices(B) for B in cycles]
    pieces=cycles[:]; small=[]
    for T in trees:
        V=vertices(T)
        i=next((i for i,C in enumerate(cv) if C&V),None)
        if i is not None:
            pieces[i].update(T)
        elif len(T)>=3:
            pieces.append(T)
        else:
            small.append(T)
    if small:
        E=set().union(*small)
        if pieces: pieces[0].update(E)
        else: pieces.append(E)
    assert set().union(*pieces)==H if pieces else not H
    assert all(len(B)>=3 for B in pieces)
    return pieces

def local_rows(B):
    """Pseudoforest local coloring on its own vertex labels (including triangles)."""
    V=sorted(vertices(B)); b=len(V)
    if b==3:
        assert len(B)==3
        R=[[None]*3 for _ in range(3)]
        for i in range(3):
            j=(i+1)%3
            R[i][j]=R[j][i]=j
    else:
        pos={u:i for i,u in enumerate(V)}
        k,R=construct(b,[(pos[u],pos[v]) for u,v in B])
        assert k==b
    return V,{(u,v):V[R[i][j]] for i,u in enumerate(V) for j,v in enumerate(V) if i!=j}

def glue(n,H,pieces):
    """Glue local row certificates, relabeling colors at attachment roots."""
    R=[[v if u!=v else None for v in range(n)] for u in range(n)]
    covered=set(); todo=[local_rows(B) for B in pieces]
    while todo:
        # Keep each connected piece tree rooted at a single growing component.
        j=next((j for j,(V,L) in enumerate(todo) if len(set(V)&covered)==1),None)
        if j is None:
            j=next(j for j,(V,L) in enumerate(todo) if not set(V)&covered)
        V,L=todo.pop(j); meet=set(V)&covered
        assert len(meet)<=1
        if meet:
            r=next(iter(meet))
            m=next(iter(set(V)-{L[r,v] for v in V if v!=r}))
            def perm(c): return r if c==m else m if c==r else c
        else:
            def perm(c): return c
        for (u,v),c in L.items(): R[u][v]=perm(c)
        covered.update(V)
    verify(n,H,n,R)
    return n,R

def cactus_construct(n,edges):
    H=normalized(n,edges)
    if len(H) in (1,2): return construct(n,H)
    P=cactus_pieces(n,H)
    if P is None: return None
    return glue(n,H,P)

def missing(n,R):
    out=[]
    for u in range(n):
        S=set(range(n))-{R[u][v] for v in range(n) if v!=u}
        assert len(S)==1
        out.append(S.pop())
    assert len(set(out))==n
    return out

def unused(n,H,R):
    Q=set(combinations(range(n),2))
    for u,v in combinations(range(n),2):
        if (u,v) not in H:
            pair=tuple(sorted((R[u][v],R[v][u])))
            Q.remove(pair)
    assert len(Q)==len(H)
    return Q

def relabel(n,R,fixed):
    """Extend a partial bijection of colors and apply it everywhere."""
    assert len(set(fixed.values()))==len(fixed)
    left=sorted(set(range(n))-fixed.keys())
    right=sorted(set(range(n))-set(fixed.values()))
    f=dict(fixed); f.update(zip(left,right))
    return [[None if u==v else f[R[u][v]] for v in range(n)] for u in range(n)]

def extend(n,R,k):
    N=n+k
    return [[None if u==v else R[u][v] if u<n and v<n else v for v in range(N)] for u in range(N)]

def add_leaf(n,H,R,r):
    assert len(H)>=3
    Q=unused(n,H,R); m=missing(n,R)
    a=next(a for a in range(n) if a!=r and any(m[a] in e for e in Q))
    c=next(v if u==m[a] else u for u,v in Q if m[a] in (u,v))
    R=relabel(n,R,{m[a]:r,c:a})
    x=n; S=extend(n,R,1); E=set(H)|{(r,x)}
    S[x][r]=x; S[a][x]=r
    verify(n+1,E,n+1,S)
    return E,S

def add_ear3(n,H,R,r,s):
    """Add r-x-y-s (r=s allowed for a new attached triangle)."""
    x,y=n,n+1; S=extend(n,R,2)
    E=set(H)|{(r,x),(x,y),(s,y)}
    S[x][r]=x; S[y][s]=y
    S[x][y]=S[y][x]=r
    if r!=s: S[y][r]=s
    verify(n+2,E,n+2,S)
    return E,S

def subdivide_direct(n,H,R,r,s):
    """Replace rs in H by r-z-s, preserving n-color optimality."""
    assert (min(r,s),max(r,s)) in H and len(H)>=3
    z=n
    E=set(H)-{(min(r,s),max(r,s))}
    E.update(((r,z),(s,z)))
    if len(H)==3:
        # A three-edge simple graph is a pseudoforest, as is its subdivision.
        k,S=construct(n+1,E); assert k==n+1
        return E,S
    Q=unused(n,H,R); m=missing(n,R); c=R[r][s]
    a=next(a for a in range(n) if a not in (r,s) and m[a]!=c
           and any(m[a] in e for e in Q))
    e=next(v if u==m[a] else u for u,v in Q if m[a] in (u,v) and c not in (u,v))
    R=relabel(n,R,{c:r,m[a]:s,e:a})
    S=extend(n,R,1)
    S[r][s]=z
    S[r][z]=S[z][r]=r
    S[z][s]=z
    S[a][z]=s
    verify(n+1,E,n+1,S)
    return E,S

def random_cactus(n,rng):
    E=set(); u=1
    while u<n:
        if rng.random()<0.12:
            u+=1; continue
        r=rng.randrange(u)
        if u+1<n and rng.random()<0.4:
            k=rng.randint(2,min(6,n-u))
            seq=[r]+list(range(u,u+k))+[r]
            E.update((min(a,b),max(a,b)) for a,b in zip(seq,seq[1:]))
            u+=k
        else:
            E.add((r,u)); u+=1
    perm=list(range(n)); rng.shuffle(perm)
    return normalized(n,((perm[u],perm[v]) for u,v in E))

def main():
    counts={}
    for n in range(4,7):
        pairs=list(combinations(range(n),2)); count=0
        for mask in range(1<<len(pairs)):
            H={e for j,e in enumerate(pairs) if (mask>>j)&1}
            if cactus_construct(n,H) is not None: count+=1
        counts[n]=count
    rng=random.Random(434326)
    ct=0
    for n in (7,8,12,24,64):
        for _ in range(100):
            H=random_cactus(n,rng)
            assert cactus_construct(n,H) is not None
            ct+=1
    ops={"leaf":0,"ear3":0,"subdivision":0}
    # Start with cactus witnesses, then leave the cactus class via ear addition.
    for _ in range(100):
        n=6; H={(0,1),(1,2),(0,2)}
        _,R=cactus_construct(n,H)
        for j in range(12):
            q=rng.randrange(3)
            if q==0:
                H,R=add_leaf(n,H,R,rng.randrange(n)); n+=1; ops["leaf"]+=1
            elif q==1:
                H,R=add_ear3(n,H,R,rng.randrange(n),rng.randrange(n)); n+=2; ops["ear3"]+=1
            else:
                r,s=rng.choice(sorted(H))
                if rng.randrange(2): r,s=s,r
                H,R=subdivide_direct(n,H,R,r,s); n+=1; ops["subdivision"]+=1
    print("labeled cactus graphs checked:",counts)
    print("random cactus graphs checked:",ct)
    print("extension operations checked:",ops)
    print("PASS")

if __name__=="__main__":
    main()
