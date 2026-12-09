#!/usr/bin/env python3
"""Independent exact finite diagnostics for coarse-fiber lower bounds.

No third-party packages. Exhaustive normalized isometric cube families d<=4
and seeded dimension-five families; actual medicos by Boolean majority.
Separately, build literal finite median-locus hosts from the profile recipes,
then use BFS and the three interval intersections, not the clamp test.
"""
from collections import defaultdict, deque
from functools import lru_cache
from itertools import combinations, product
import random


def pop(x):
    return x.bit_count()


def majority(a, b, c):
    return (a & b) | (a & c) | (b & c)


def isometric_cube(F, d):
    F = set(F)
    for x in F:
        for y in F:
            if x != y and not any((x ^ (1 << j)) in F for j in range(d) if (x ^ y) >> j & 1):
                return False
    return True


def actual_medicos(F):
    F = set(F)
    return sorted(r for r in F if all(majority(r,x,y) in F for x,y in combinations(F,2)))


def components(V, edges):
    adj = {v: [] for v in V}
    for x,y,e in edges:
        adj[x].append((y,e)); adj[y].append((x,e))
    unseen = set(V)
    out = []
    while unseen:
        v = unseen.pop(); C = {v}; J = set(); q = [v]
        for x in q:
            for y,e in adj[x]:
                J.add(e)
                if y in unseen:
                    unseen.remove(y); C.add(y); q.append(y)
        out.append((C,J))
    return out


def crossing_sets(S, g):
    return {(i,j) for i in range(g) for j in range(i+1,g)
            if len({(s >> i & 1,s >> j & 1) for s in S}) == 4}


def component_directions(S, A):
    return components(S,[(s,s^(1<<j),j) for s in S for j in A
                         if not (s>>j&1) and s^(1<<j) in S])


def tau_cover(S, g, A, demands):
    A = tuple(sorted(A)); cross = crossing_sets(S,g)
    groups = set()
    for _,J in component_directions(S,A):
        for k in range(1,len(J)+1):
            for I in combinations(sorted(J),k):
                if not any((i,j) in cross for i,j in combinations(I,2)):
                    groups.add(tuple(A.index(j) for j in I))
    @lru_cache(None)
    def dp(v):
        if not any(v): return 0
        return 1+min(dp(tuple(max(0,x-(i in I)) for i,x in enumerate(v)))
                     for I in groups if any(v[i] for i in I))
    return dp(tuple(demands[j] for j in A))


def inflation_count(S, h):
    # Each cubical face uniquely specified by a lower/upper opposite pair.
    out = len(S)
    for a,b in combinations(sorted(S),2):
        if a & b != a: continue
        D = a^b
        sub = D
        good = True
        while True:
            if a|sub not in S: good=False; break
            if not sub: break
            sub = (sub-1)&D
        if good:
            p=1
            for j in range(len(h)):
                if D>>j&1: p*=h[j]-2
            out+=p
    return out


def check_family(F,d):
    roots=actual_medicos(F)
    if not roots: return (0,0,0)
    r0=roots[0]; F={x^r0 for x in F}; R={x^r0 for x in roots}
    groups=defaultdict(int); residual=0
    for j in range(d):
        patt=tuple(sorted(x for x in R if x>>j&1))
        if not patt: residual|=1<<j
        else: groups[patt]|=1<<j
    blocks=tuple(groups.values()); g=len(blocks)
    P=[{x&b for x in F} for b in blocks]
    h=[len(p) for p in P]; w=[pop(b) for b in blocks]
    S={sum((1<<j) for j,b in enumerate(blocks) if x&b) for x in R}
    heavy={j for j in range(g) if w[j]>=2}
    assert all(h[j]>=2*w[j] for j in range(g))
    # Every active representative edge exists; one block at a time.
    reps={j:next((x for x in R if not x&b and x|b in R),None) for j,b in enumerate(blocks)}
    assert all(a is not None for a in reps.values())
    checks=0
    for mask in range(1,1<<g):
        A=[j for j in range(g) if mask>>j&1]
        retained=0
        for j in A: retained|=blocks[j]
        coarse=defaultdict(list)
        for x in F: coarse[x&~retained].append(x)
        for j in A:
            b=blocks[j]; a=reps[j]
            for t,vs in coarse.items():
                K={x&b for x in vs}
                l=b; u=0
                for z in K: l&=z; u|=z
                assert l in K and u in K
                if not t&residual:
                    assert all(z in K for z in P[j] if z&l==l and z&u==z), (F,R,A,t,j,K,P[j])
                    checks+=1
            for p in P[j]:
                passed=True
                for vs in coarse.values():
                    K={x&b for x in vs}; l=b; u=0
                    for z in K: l&=z;u|=z
                    if l|(p&u) not in K: passed=False;break
                assert passed == ((a|p) in R), (F,R,A,j,p)
                checks+=1
    B=inflation_count(S,h)
    tau=tau_cover(S,g,heavy,{j:2 for j in heavy}) if heavy else 0
    assert len(F)>=B+4*len(heavy)+tau, (F,R,S,h,B,tau)
    return (1,checks,int(bool(heavy)))


def exhaustive():
    totals=[0,0,0,0]
    for d in range(1,5):
        n=1<<d
        for m in range(1<<(n-1)):
            F=[0]+[i for i in range(1,n) if m>>(i-1)&1]
            if not isometric_cube(F,d): continue
            totals[0]+=1
            a,b,c=check_family(F,d);totals[1]+=a;totals[2]+=b;totals[3]+=c
    rng=random.Random(541209)
    random_count=0
    for _ in range(3000):
        # Grow an isometric cube family, testing each accepted insertion.
        d=5; F={0}; order=list(range(1,1<<d));rng.shuffle(order)
        target=rng.randint(2,32)
        while len(F)<target:
            possible=[v for v in order if v not in F and any((v^(1<<j)) in F for j in range(d))]
            rng.shuffle(possible)
            for v in possible:
                if isometric_cube(F|{v},d):F.add(v);break
            else:break
        a,b,c=check_family(F,d);totals[1]+=a;totals[2]+=b;totals[3]+=c;random_count+=1
    print('actual cube families:',totals[0],'exhaustive +',random_count,'seeded; rooted',totals[1],
          'coarse tests',totals[2],'heavy-locus families',totals[3],'PASS')


def block(w, profile):
    # profile 0 thin; 1 singly thick (also fully thick for w=2); 2 fully thick.
    V=[(i,j) for i in range(w) for j in range(2)]
    E={frozenset((x,y)) for x,y in combinations(V,2) if abs(x[0]-y[0])+abs(x[1]-y[1])==1}
    chains=[]
    if w>=2:
        L=[(0,0),(0,1),(1,1)];R=[(w-2,0),(w-1,0),(w-1,1)]
        if profile>=1:
            z=('lo',0);V.append(z);E|={frozenset((z,L[0])),frozenset((z,L[-1]))}
        else:chains.append(L)
        if profile==2 and w>=3:
            z=('hi',0);V.append(z);E|={frozenset((z,R[0])),frozenset((z,R[-1]))}
        elif profile==0 or (w>=3 and profile==1):chains.append(R)
    return V,E,((0,0),(w-1,1)),chains


def construct(S,w,profile,tree_clusters=()):
    g=len(w); B=[block(x,p) for x,p in zip(w,profile)]
    endpoints=[b[2] for b in B]
    label=lambda s:tuple(endpoints[j][s>>j&1] for j in range(g))
    H={label(s) for s in S}
    for a,b in combinations(sorted(S),2):
        if a&b!=a:continue
        D=a^b; sub=D;good=True
        while True:
            if a|sub not in S:good=False;break
            if not sub:break
            sub=(sub-1)&D
        if good:
            choices=[ [z for z in B[j][0] if z not in endpoints[j]] if D>>j&1 else [label(a)[j]] for j in range(g)]
            H.update(product(*choices))
    tags=[]; covered=set()
    # Each full representative tree cluster is a set of actual S vertices.
    for C in tree_clusters:
        active={j for j in range(g) if w[j]==2 and profile[j]==0 and any(s^(1<<j) in C for s in C)}
        for V,J in component_directions(set(C),active):
            if not J:continue
            for color in (0,1):
                F=set()
                for s in V:
                    for j in J:
                        if s>>j&1 or s^(1<<j) not in V:continue
                        v=list(label(s))
                        for z in B[j][3][color]:v[j]=z;F.add(tuple(v))
                assert len(F)==2*len(J)+1 and F<=H
                tags.append(F)
            covered.update(J)
    for j in range(g):
        if j in covered:continue
        if not B[j][3]:continue
        a=next(s for s in S if not s>>j&1 and s^(1<<j) in S)
        for chain in B[j][3]:
            F=set();v=list(label(a))
            for z in chain:v[j]=z;F.add(tuple(v))
            assert F<=H;tags.append(F)
    V=[(x,0) for x in sorted(H,key=repr)]
    for k,F in enumerate(tags,1):V.extend((x,k) for x in sorted(F,key=repr))
    target={(label(s),0) for s in S}
    adj=[[] for _ in V]
    for i,(x,k) in enumerate(V):
        for j in range(i):
            y,l=V[j]
            ok=False
            if k!=l:ok=(not k or not l) and x==y
            else:
                diff=[a for a in range(g) if x[a]!=y[a]]
                ok=len(diff)==1 and frozenset((x[diff[0]],y[diff[0]])) in B[diff[0]][1]
            if ok:adj[i].append(j);adj[j].append(i)
    n=len(V);ds=[]
    for a in range(n):
        d=[-1]*n;d[a]=0;q=[a]
        for x in q:
            for y in adj[x]:
                if d[y]<0:d[y]=d[x]+1;q.append(y)
        assert min(d)>=0;ds.append(d)
    I=[[sum(1<<z for z in range(n) if ds[x][z]+ds[z][y]==ds[x][y]) for y in range(n)] for x in range(n)]
    actual={V[r] for r in range(n) if all((I[r][x]&I[r][y]&I[x][y]).bit_count()==1 for x in range(n) for y in range(x))}
    assert actual==target,(S,w,profile,actual,target)
    ix={v:i for i,v in enumerate(V)}
    for a,b in combinations(S,2):assert ds[ix[label(a),0]][ix[label(b),0]]==sum(w[j] for j in range(g) if (a^b)>>j&1)
    h=[len(b[0]) for b in B];assert len(H)==inflation_count(S,h)
    active={j for j in range(g) if B[j][3]}
    dem={j:len(B[j][3]) for j in active};D=sum(dem.values())
    tau=tau_cover(S,g,active,dem) if active else 0
    assert n==len(H)+2*D+tau,(S,w,profile,n,len(H),D,tau)
    return n


def constructions():
    # Light base: path 0--1--3, with disjoint heavy components at the two ends.
    # At t=0 a heavy square (j=2,3); at t=3 a two-edge heavy tree (j=4,5).
    # The independent square and shared tree do not lie in a common all-heavy face.
    light={0,1,3};C0={0,4,8,12};C1={3,19,51}
    S=light|C0|C1
    assert isometric_cube(S,6) and set(actual_medicos(S))==S
    cases=[]
    for w0,w1 in ((2,2),(2,3),(3,4)):
        w=[1,1,w0,w1,2,2]
        opts=[range(1) if x==1 else range(2) if x==2 else range(3) for x in w]
        for profile in product(*opts):cases.append((S,w,profile,(C1,)))
    # Nonproduct light collar at a heavy-tree edge; its two heavy classes
    # coexist at t=0, whereas another heavy square is separated by light steps.
    S2=S|{64,68}  # collar over first heavy-square edge, new light bit
    assert isometric_cube(S2,7) and set(actual_medicos(S2))==S2
    for profile in product(range(1),range(1),range(2),range(2),range(2),range(2),range(1)):
        cases.append((S2,[1,1,2,2,2,2,1],profile,(C1,)))
    # Overlapping clique fibers: common f direction at both ends, e and g
    # separated by a light edge. Heavy crossing graph is a noncomplete path.
    S3={0,2,4,6,1,5,9,13}
    assert isometric_cube(S3,4) and set(actual_medicos(S3))==S3
    for w1,w2,w3 in ((2,2,2),(2,3,4)):
        w=[1,w1,w2,w3];opts=[range(1) if x==1 else range(2) if x==2 else range(3) for x in w]
        for profile in product(*opts):cases.append((S3,w,profile,()))
    total=0
    for S,w,p,C in cases:total+=construct(S,w,p,C)
    print('literal BFS constructions:',len(cases),'hosts',total,'vertices PASS')

if __name__=='__main__':
    exhaustive()
    constructions()
