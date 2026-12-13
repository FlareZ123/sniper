#!/usr/bin/env python3
"""Exact charged-piece obstruction for the distance-three tree component.

Agent 85, 2026-12-13. See ../im-results/ear-exception-tree-agent85.md
for the mathematical completeness argument. No third-party dependencies.
Run python3 tree_exception_agent85.py (both cases) or pass 0/1 for
peripheral/principal respectively. All graph path tests are literal simple
paths, not walk reachability. Finite enumeration, not an all-order census.
"""
from itertools import product,combinations
from collections import Counter,defaultdict,deque

# Piece vertices: B = 0,...,b-1, Ccore = b,...,b+c-1, optional C leaf follows.
# Port tuple (neighbor B, color 0/1, charged leaf 0/1). A flagged charge may
# have a same-color marked edge in the principal group, never >1 per piece.
def shapes():
    # regular B-only connector
    for b in (1,2):
        yield b,0,False,[(0,1)] if b==2 else []
    # exceptional C leaf, not stripped from this piece; support B0
    for b in (1,2):
        yield b,0,True,[(0,1)] if b==2 else []
    # one Ccore (exactly two B neighbors); each may have a B partner
    for extra in product(range(2),repeat=2):
        if extra[0]>extra[1]:continue
        b=2+sum(extra); edges=[(0,b),(1,b)]; k=2
        for i,j in enumerate(extra):
            if j: edges.append((i,k)); k+=1
        yield b,1,False,edges
    # two Ccore, adjacent. Each has 1 or2 B neighbors; each may have B partner.
    configs=[(0,), (1,), (0,0), (0,1), (1,1)]
    for i,ls in enumerate(configs):
        for rs in configs[i:]:
            b=len(ls)+len(rs)+sum(ls)+sum(rs)
            edges=[(b,b+1)]; k=0
            for c,conf in enumerate((ls,rs)):
                for e in conf:
                    edges.append((k,b+c));
                    if e: edges.append((k,k+1)); k+=1
                    k+=1
            yield b,2,False,edges

def distances(n,E):
    adj=[[] for _ in range(n)]
    for u,v in E: adj[u].append(v);adj[v].append(u)
    D=[]
    for x in range(n):
        d=[99]*n;d[x]=0;Q=[x]
        for u in Q:
            for v in adj[u]:
                if d[v]==99:d[v]=d[u]+1;Q.append(v)
        D.append(d)
    return adj,D

def compositions(n,k):
    if n==0:
        if k==0:yield ()
    elif n==1:yield (k,)
    else:
        for i in range(k+1):
            for a in compositions(n-1,k-i):yield (i,)+a

# all possible color choices for each B vertex, respecting opposite-color and same-color restrictions

def colors(B,D):
    # mask 1=X 2=Y 3=both
    for mask in product((1,2,3),repeat=B):
        if any((D[i][j]==1 and (mask[i]!=mask[j] or mask[i]==3)) or (D[i][j]==2 and mask[i]&mask[j]) for i in range(B) for j in range(i)):continue
        yield mask

def library(maxq=2,principal=False):
    for b,c,leaf,E0 in shapes():
        n=b+c+leaf; E=E0+([(0,b+c)] if leaf else [])
        adj,D=distances(n,E)
        # B degree in core does not count C leaf.
        for mask in colors(b,D):
            # one port per color present, distribute remaining ports.
            minima=[(m&1>0)+(m&2>0) for m in mask]
            for k in range(max(2,sum(minima)), b+2+maxq+1):
                for extr in compositions(b,k-sum(minima)):
                    ks=[m+e for m,e in zip(minima,extr)]
                    deg=[len(adj[i])+ks[i]-(1 if leaf and i==0 else 0) for i in range(b)]
                    if min(deg)<2:continue
                    if leaf and any(deg[j]==2 for j in adj[0] if j<b):continue
                    options=[((ks[i],0),) if m==1 else ((0,ks[i]),) if m==2 else tuple((x,ks[i]-x) for x in range(1,ks[i])) for i,m in enumerate(mask)]
                    for cnts in product(*options):
                        ports=[(i,h) for i,(a,d) in enumerate(cnts) for h,k0 in enumerate((a,d)) for _ in range(k0)]
                        near=[[(j,h) for j,(i,h) in enumerate(ports) if D[z][i]==1] for z in range(b,n)]
                        # C versus B: internal length 1 or5, otherwise a shared hub reached by distinct marks.
                        if any(D[z][u] not in (1,5) and not any(h==hh and j!=jj for j,h in near[z-b] for jj,(i,hh) in enumerate(ports) if i==u) for z in range(b,n) for u in range(b)):continue
                        eligible=[j for j,(i,h) in enumerate(ports) if deg[i]>=3 and all(D[z][i]+1==4 or any(h==hh and jj!=j for jj,hh in near[z-b]) for z in range(b,n))]
                        # p charges; p <= k and q = 2(k-1)-b-p
                        for p in range(max(0,2*(k-1)-b-maxq), min(len(eligible),2*(k-1)-b)+1):
                            q=2*(k-1)-b-p
                            for charged in combinations(eligible,p):
                                # Only one charged port may have same-color marked edge in principal group.
                                bad=[{i,j} for i,j in combinations(charged,2) if ports[i][1]==ports[j][1] and D[ports[i][0]][ports[j][0]]!=1]
                                flag=None
                                if bad:
                                    if not principal:continue
                                    common=set.intersection(*bad)
                                    if not common:continue
                                    # at most one flagged mark; keep all possibilities (symmetry harmless)
                                    flags=sorted(common)
                                else: flags=[None]
                                # identical ports: only counts by (B, color, charged) matter.
                                if any(j in charged and j-1 not in charged and ports[j]==ports[j-1] for j in charged if j):continue
                                for flag in flags:
                                    yield (b,c,leaf,tuple(E),tuple((i,h,int(j in charged),int(j==flag)) for j,(i,h) in enumerate(ports)),q)
import time
from dataclasses import dataclass
from functools import lru_cache

# Vertex types 0,1 mark colors; 2 B core; 3 C core; 4 C leaf.
# charged flag creates a B leaf at a mark; flag requires same-color marked edge.
# neutral intermediate marks are ordinary marks but carry no charge.
@dataclass(frozen=True)
class State:
    lab:tuple
    E:tuple
    c:int
    q:int

def as_state(item):
    b,c,l,E,P,q=item;n=b+c+l
    lab=[(2,0,0)]*b+[(3,0,0)]*c+[(4,0,0)]*l
    E=list(E)
    for i,h,charged,flag in P:
        E.append((i,len(lab)));lab.append((h,charged,flag))
    return State(tuple(lab),tuple(E),c+l,q)

def tiny_trees(n):
    # All labelled trees by Prufer sequences; quotient by the exact unrooted
    # colored-tree code. Here n<=6, so this is deliberately small.
    seen=set()
    for seq in product(range(n),repeat=n-2):
        deg=[1]*n
        for x in seq:deg[x]+=1
        E=[]
        for x in seq:
            y=next(i for i,d in enumerate(deg) if d==1)
            E.append((x,y));deg[x]-=1;deg[y]-=1
        u,v=[i for i,d in enumerate(deg) if d==1];E.append((u,v))
        key=canonical(((0,0,0),)*n,E)
        if key not in seen:
            seen.add(key);yield tuple(E)

def mark_groups(maxq=2):
    for v in range(2,maxq+3):
        for E in tiny_trees(v):
            for q in range(1,maxq+1):
                p=2*(v-1)-q
                if not 0<=p<=v:continue
                for color in (0,1):
                    for S in combinations(range(v),p):
                        yield State(tuple((color,int(i in S),0) for i in range(v)),E,0,q)

def principal_groups():
    # center Y=1, two X=0 spokes, Y subtree size 2..6.
    for ny in range(2,7):
        for Y in tiny_trees(ny):
            for center in range(ny):
                E=Y+((center,ny),(center,ny+1));n=ny+2
                for q in (5,6):
                    p=2*(n-1)-q
                    if not 0<=p<=n-1:continue
                    for S in combinations([i for i in range(n) if i!=center],p):
                        if ny in S and ny+1 in S:continue
                        if ny==2 and any(i<ny for i in S):continue
                        yield State(tuple((int(i<ny),int(i in S),0) for i in range(n)),E,0,q)

def canonical(lab,E):
    n=len(lab);adj=[[] for _ in lab]
    for i,j in E:adj[i].append(j);adj[j].append(i)
    def rep(i,p):return (lab[i],tuple(sorted(rep(j,i) for j in adj[i] if j!=p)))
    deg=list(map(len,adj));L=[i for i,d in enumerate(deg) if d<=1];k=n
    while k>2:
        k-=len(L);nL=[]
        for i in L:
            for j in adj[i]:
                deg[j]-=1
                if deg[j]==1:nL.append(j)
        L=nL
    return min(rep(i,-1) for i in L)

def uniq(L):
    d={}
    for S in L:d[(S.c,S.q,canonical(S.lab,S.E))]=S
    return list(d.values())

def local(S,final=False):
    lab,E=S.lab,S.E;n=len(lab);adj,D=distances(n,E)
    marks=[i for i,l in enumerate(lab) if l[0]<2]
    C=[i for i,l in enumerate(lab) if l[0]>=3]
    B=[i for i,l in enumerate(lab) if l[0]==2]
    # no forbidden 6-cycles involving one hub or both and direct edge
    for i,j in combinations(marks,2):
        if lab[i][0]==lab[j][0]:
            if D[i][j]==4:return False
        elif D[i][j]==3:return False
    if any(D[i][j] not in (1,5) for i,j in combinations(C,2)):return False
    near={z:tuple(a for u in adj[z] if lab[u][0]==2 for a in adj[u] if lab[a][0]<2) for z in C}
    bm={u:tuple(a for a in adj[u] if lab[a][0]<2) for u in B}
    for z in C:
        if not near[z]:return False
        for u in B:
            if D[z][u] not in (1,5) and not any(lab[a][0]==lab[t][0] and a!=t for a in near[z] for t in bm[u]):return False
        for a in marks:
            if lab[a][1] and D[z][a]!=4 and not any(t!=a and lab[t][0]==lab[a][0] for t in near[z]):return False
    # core degree and support constraints. B/C core degrees fixed, mark degrees may increase.
    deg=[len(adj[i])+int(lab[i][0]<2)-sum(lab[j][0]==4 for j in adj[i]) for i in range(n)]
    for a in marks:
        if lab[a][1]:
            for j in adj[a]:
                if deg[j]==2 and (lab[j][0]>=2 or final):return False
        if final and lab[a][2] and not any(lab[j][0]==lab[a][0] for j in adj[a]):return False
    for z in C:
        if lab[z][0]==4:
            u=adj[z][0]
            for j in adj[u]:
                if j!=z and deg[j]==2 and (lab[j][0]>=2 or final):return False
    # 3-path between charged mark supports, all potential routes inside tree or via a hub
    if final:
        for i,j in combinations([a for a in marks if lab[a][1]],2):
            if D[i][j]==3 or lab[i][0]!=lab[j][0]:continue
            if not (any(a!=j and lab[a][0]==lab[i][0] for a in adj[i]) or any(a!=i and lab[a][0]==lab[j][0] for a in adj[j])):return False
    return True

def attach(A,B):
    # new piece shares one mark or is joined by 1/2 neutral links.
    # A non-special new central mark created between two links has degree >=2.
    n=len(A.lab);m=len(B.lab)
    for i,a in enumerate(A.lab):
        if a[0]>=2:continue
        for j,b in enumerate(B.lab):
            if b[0]!=a[0]:continue
            # identify the mark ports
            if not (a[1] and b[1]):
                remap=[k+n-(k>j) if k!=j else i for k in range(m)]
                # n+k-(k>j), yes
                lab=list(A.lab)+[l for k,l in enumerate(B.lab) if k!=j]
                lab[i]=(a[0],a[1]|b[1],a[2]|b[2]); E=A.E+tuple((remap[u],remap[v]) for u,v in B.E)
                yield State(tuple(lab),E,A.c+B.c,A.q+B.q)
            if a[1] or b[1]:continue
            # attach via neutral 3-link
            lab=A.lab+B.lab;E=A.E+tuple((u+n,v+n) for u,v in B.E);k=n+m
            yield State(lab+((2,0,0),(2,0,0)),E+((i,k),(k,k+1),(k+1,n+j)),A.c+B.c,A.q+B.q)
            # via two neutral links sharing a non-special mark
            yield State(lab+((2,0,0),(2,0,0),(a[0],0,0),(2,0,0),(2,0,0)),E+((i,k),(k,k+1),(k+1,k+2),(k+2,k+3),(k+3,k+4),(k+4,n+j)),A.c+B.c,A.q+B.q)

def full_test(S,principal):
    if not local(S,True):return False
    # All actual T vertices, charged mark leaves, hubs, two ear copies. For
    # peripheral P, add a disjoint 3-path between hubs to model all exterior paths.
    n=len(S.lab);E=list(S.E);x=n;y=n+1;k=n+2
    for i,l in enumerate(S.lab):
        if l[0]<2:E.append((i,x+l[0]))
        if l[1]:E.append((i,k));k+=1
    E.append((x,y))
    for _ in range(2):E.extend(((x,k),(k,k+1),(k+1,k+2),(k+2,y)));k+=3
    checkN=k
    if not principal:E.extend(((x,k),(k,k+1),(k+1,y)));k+=2
    adj=[0]*k
    for u,v in E:adj[u]|=1<<v;adj[v]|=1<<u
    mask=(1<<checkN)-1
    def paths(u,seen,d):
        if d==0:return 1<<u
        nxt=adj[u]&~seen;out=0
        while nxt:
            b=nxt&-nxt;nxt^=b;v=b.bit_length()-1
            out|=paths(v,seen|b,d-1)
        return out
    for i in range(k):
        p=paths(i,1<<i,5)
        if p&adj[i]:return False
        if i<checkN and p&mask != mask&~(adj[i]|(1<<i)):return False
    return True

# principal bad d<4, q<=c+4. peripheral bad d<0, q<=c.
# Start with one nonneutral piece. Then attach each new nonneutral piece via
# shared port or one/two neutral links. Any assembly tree admits such order.
def search(principal,verbose=True):
    cap=6 if principal else 2
    # Principal nonprincipal budget <=1 since special q>=5, C<=2.
    L=uniq([as_state(i) for i in library(1 if principal else 2,principal) if i[-1]>0 or i[1]+i[2]>0]+list(mark_groups(1 if principal else 2)))
    # Exclude q=0 regular flagged connectors: any flag requires same-color marked
    # edge, impossible at mixed singleton or monochromatic two-B edge connector.
    L=[S for S in L if S.c>0 or S.q>0]
    L=[S for S in L if local(S)]
    if verbose:print('library',principal,len(L),Counter((S.c,S.q) for S in L),flush=True)
    starts=uniq(principal_groups()) if principal else [S for S in L if S.c>0]
    starts=[S for S in starts if local(S)]
    queue=defaultdict(list)
    for S in starts:queue[0].append(S)
    seen=set();counts=Counter();passes=[];t0=time.time()
    while queue:
        depth=min(queue);Q=queue.pop(depth);print('depth',depth,'queued',len(Q),'seen',len(seen),'sec',round(time.time()-t0,1),flush=True)
        for S in Q:
            if S.c>2 or S.q>cap:continue
            key=(S.c,S.q,canonical(S.lab,S.E))
            if key in seen:continue
            seen.add(key)
            counts[(depth,S.c,S.q)]+=1
            if S.c>0 and S.q<=S.c+(4 if principal else 0):
                if full_test(S,principal):
                    print('PASS',S,flush=True);passes.append(S)
            # If no further C can be added, cannot exceed the actual q threshold.
            if S.q==cap and S.c==2:continue
            for P in L:
                if S.c+P.c>2 or S.q+P.q>cap:continue
                if S.c+P.c==2 and S.q+P.q>2+(4 if principal else 0):continue
                for U in attach(S,P):
                    if local(U):queue[depth+1].append(U)
    print('done',principal,'counts',sorted(counts.items()),'pass',len(passes),'sec',time.time()-t0,flush=True)
    return passes

if __name__=='__main__':
    import sys
    modes=[False,True] if len(sys.argv)==1 else [bool(int(sys.argv[1]))]
    for principal in modes:
        assert not search(principal), "low-defect tree candidate survived"
