#!/usr/bin/env python3
"""Exact anchored-cover optimizer and literal-host tests for product-tree slices.
Profiles: 0 thin, 1 thick at lower end, -1 thick at upper end, 2 fully thick.
For weight two, either 1 or 2 denotes the single thick square. No dependencies
except the preceding coarse-clamp and connected-cover diagnostic modules.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, product
import random
from check_coarse_clamp54 import (block, component_directions, crossing_sets,
    inflation_count, actual_medicos, isometric_cube)
from check_connected_cover54 import exact_cover


def parts(S,A,g):
    """List (factor projected tree, original lifted location, directions)."""
    cross=crossing_sets(S,g)
    out=[]
    for C,J in component_directions(S,A):
        unseen=set(J); classes=[]
        while unseen:
            j=unseen.pop(); K={j}; todo=[j]
            for i in todo:
                for k in sorted(unseen):
                    if tuple(sorted((i,k))) not in cross:
                        unseen.remove(k); K.add(k); todo.append(k)
            if any(tuple(sorted(pair)) in cross for pair in combinations(K,2)):
                return None
            classes.append(K)
        size=1
        for K in classes:
            M=sum(1<<j for j in K); T={s&M for s in C}
            if len(T)!=len(K)+1 or not isometric_cube(T,g):return None
            size*=len(T)
            fixed=min(C)&~M
            out.append((T,fixed,K))
        if size!=len(C):return None
    return out


def cover(S,w,p,assigncheck=False):
    g=len(w)
    tokens=[]
    for j,(wj,pj) in enumerate(zip(w,p)):
        if wj<2:continue
        if pj==0:
            tokens.extend(((j,0),(j,1)))
        elif wj>2 and abs(pj)==1:
            tokens.append((j,int(pj==1)))
    A={j for j,k in tokens};locs=parts(S,A,g)
    if locs is None:return None
    options={};occ=[[] for _ in tokens];verts={}
    for ix,(T,fixed,K) in enumerate(locs):
        ends={j:next((s,s^(1<<j)) for s in T if not s>>j&1 and s^(1<<j) in T) for j in K}
        local=[]
        for i,(j,b) in enumerate(tokens):
            if j not in K:continue
            v=ends[j] if w[j]==2 else (ends[j][b],)
            local.append((i,j,set(v),ends[j][0]|fixed))
            occ[i].append(ix);verts[ix,i]=set(v)
        for k in range(1,len(local)+1):
            for L in combinations(local,k):
                if len({x[1] for x in L})!=k:continue
                seen={0};todo=[0]
                for a in todo:
                    for b in range(k):
                        if b not in seen and L[a][2]&L[b][2]:seen.add(b);todo.append(b)
                if len(seen)!=k:continue
                mask=sum(1<<x[0] for x in L)
                options[mask]=[(tokens[x[0]],x[3]) for x in L]
    by=[[] for _ in tokens]
    for mask in options:
        for i in range(len(tokens)):
            if mask>>i&1:by[i].append(mask)
    @lru_cache(None)
    def dp(m):
        if not m:return (0,())
        i=(m&-m).bit_length()-1
        n,G=min((dp(m^x)[0]+1,dp(m^x)[1]+(x,)) for x in by[i] if m&x==x)
        return n,G
    n,G=dp((1<<len(tokens))-1)
    if assigncheck:
        states=1
        for O in occ:states*=len(O)
        if states<=100000:
            best=10**9
            for assignment in product(*occ):
                bags=defaultdict(lambda:defaultdict(int))
                for i,ix in enumerate(assignment):
                    j,b=tokens[i]
                    for v in verts[ix,i]:bags[ix,v][j]+=1
                value=sum(max(B.values()) for B in bags.values())-sum(w[j]==2 for j,b in tokens)
                best=min(best,value)
            assert best==n,(S,w,p,n,best)
    return n,[options[x] for x in G],tokens


def profile_block(w,p):
    if p!=-1:return block(w,p)
    V,E,ep,chains=block(w,1)
    def rev(x):return ('hi',0) if x[0]=='lo' else (w-1-x[0],1-x[1])
    return [rev(x) for x in V],{frozenset(rev(x) for x in e) for e in E},ep,[[rev(x) for x in C] for C in chains]


def make_host(S,w,p,check=True,assigncheck=False):
    C=cover(S,w,p,assigncheck)
    assert C is not None
    ncover,groups,tokens=C
    g=len(w); B=[profile_block(wj,pj) for wj,pj in zip(w,p)];ep=[b[2] for b in B]
    label=lambda s:tuple(ep[j][s>>j&1] for j in range(g))
    H={label(s) for s in S}
    for a,b in combinations(sorted(S),2):
        if a&b!=a:continue
        D=a^b;sub=D;good=True
        while True:
            if a|sub not in S:good=False;break
            if not sub:break
            sub=(sub-1)&D
        if good:
            H.update(product(*[[z for z in B[j][0] if z not in ep[j]] if D>>j&1 else [label(a)[j]] for j in range(g)]))
    tags=[]
    for G in groups:
        F=set()
        for (j,b),s in G:
            v=list(label(s));C=B[j][3][b if p[j]==0 else 0]
            for z in C:v[j]=z;F.add(tuple(v))
        assert len(F)==2*len(G)+1 and F<=H,(S,w,p,G,F)
        tags.append(F)
    h=[len(b[0]) for b in B];assert len(H)==inflation_count(S,h)
    n=len(H)+sum(map(len,tags));assert n==len(H)+2*len(tokens)+ncover
    if not check:return n,ncover
    V=[(x,0) for x in sorted(H,key=repr)]
    for k,F in enumerate(tags,1):V.extend((x,k) for x in sorted(F,key=repr))
    adj=[[] for _ in V]
    for i,(x,k) in enumerate(V):
        for j in range(i):
            y,l=V[j]
            if k!=l:ok=(not k or not l) and x==y
            else:
                diff=[a for a in range(g) if x[a]!=y[a]]
                ok=len(diff)==1 and frozenset((x[diff[0]],y[diff[0]])) in B[diff[0]][1]
            if ok:adj[i].append(j);adj[j].append(i)
    ds=[]
    for a in range(n):
        d=[-1]*n;d[a]=0;q=[a]
        for x in q:
            for y in adj[x]:
                if d[y]<0:d[y]=d[x]+1;q.append(y)
        assert min(d)>=0;ds.append(d)
    I=[[sum(1<<z for z in range(n) if ds[x][z]+ds[z][y]==ds[x][y]) for y in range(n)] for x in range(n)]
    actual={V[r] for r in range(n) if all((I[r][x]&I[r][y]&I[x][y]).bit_count()==1 for x in range(n) for y in range(x))}
    assert actual=={(label(s),0) for s in S},(S,w,p,actual)
    ix={v:i for i,v in enumerate(V)}
    for a,b in combinations(S,2):assert ds[ix[label(a),0]][ix[label(b),0]]==sum(w[j] for j in range(g) if (a^b)>>j&1)
    return n,ncover


def tree_cost(S,w,A):
    g=len(w);Z={j for j in A if w[j]==2}
    c=sum(bool(J) for C,J in component_directions(S,A));c2=sum(bool(J) for C,J in component_directions(S,Z))
    return 5*len(A)+c-len(Z)+c2


def tests():
    rng=random.Random(541211)
    count=0;total=0
    # Trees with mixed weights and all canonical profiles.
    for S,w in [({0,1,3,7},[2,3,4]),({0,1,2,4,8},[2,2,3,4]),({0,1,3,4,12},[3,1,4,2])]:
        g=len(w); opts=[(0,) if x==1 else (0,1) if x==2 else (0,1,-1,2) for x in w]
        for p in product(*opts):
            n,k=make_host(S,w,p,assigncheck=True);total+=n;count+=1
            A={j for j in range(g) if w[j]>1 and p[j]==0}
            if all(pj not in (-1,1) or wj==2 for pj,wj in zip(p,w)):
                h=[len(profile_block(x,q)[0]) for x,q in zip(w,p)]
                assert n-inflation_count(S,h)==tree_cost(S,w,A)
    print('mixed tree profiles',count,'literal hosts',total,'vertices PASS',flush=True)
    # Two distinct components with overlapping active directions: square and path.
    S={0,2,4,6,1,3,11};w=[1,3,2,4]
    assert isometric_cube(S,len(w)) and set(actual_medicos(S))==S
    assert parts(S,{1,2,3},len(w)) is not None
    n,k=make_host(S,w,(0,0,0,0),assigncheck=True)
    print('overlapping square/path slices: all thin',n,'kappa',k,flush=True)
    ct=0;tot=0
    for p in product((0,),(0,1,-1,2),(0,1),(0,1,-1,2)):
        n,k=make_host(S,w,p,assigncheck=True);ct+=1;tot+=n
    # Distinct locally product-tree components, one 3x2 grid and one branching tree.
    S0={a|b for a in (0,2,6) for b in (0,8)}
    S1={1|a for a in (0,2,18,34)}
    S=S0|S1;w=[1,3,2,2,3,2]
    assert isometric_cube(S,len(w)) and set(actual_medicos(S))==S
    assert parts(S,{1,2,3,4,5},len(w)) is not None
    opts=[(0,) if x==1 else (0,1) if x==2 else (0,1,-1,2) for x in w]
    for p in [tuple(0 for x in w)]+[tuple(rng.choice(O) for O in opts) for _ in range(24)]:
        n,k=make_host(S,w,p,assigncheck=True);ct+=1;tot+=n
    # Central bridge: all heavy noncrossing but no common all-heavy face.
    S={0,1,2,3,4,10,17,35};w=[1,3,2,4,2,3]
    assert isometric_cube(S,len(w)) and set(actual_medicos(S))==S
    opts=[(0,) if x==1 else (0,1) if x==2 else (0,1,-1,2) for x in w]
    allthin=tuple(0 for x in w);n,k=make_host(S,w,allthin,assigncheck=True)
    print('weighted bridge all thin',n,'kappa',k,flush=True)
    for p in [allthin]+[tuple(rng.choice(O) for O in opts) for _ in range(32)]:
        n,k=make_host(S,w,p,assigncheck=True);ct+=1;tot+=n
    print('localized overlapping components',ct,'literal hosts',tot,'vertices PASS',flush=True)
    # Independent random actual partial cubes in dimensions 5 and 6.
    c=0;high=0;tested=0
    for d in (5,6):
        for _ in range(800):
            F={0};order=list(range(1,1<<d));target=rng.randint(2,min(1<<d,32))
            while len(F)<target:
                possible=[v for v in order if v not in F and any((v^(1<<j)) in F for j in range(d))]
                rng.shuffle(possible)
                for v in possible:
                    if isometric_cube(F|{v},d):F.add(v);break
                else:break
            tested+=1;roots=actual_medicos(F)
            if not roots:continue
            r0=roots[0];F={x^r0 for x in F};R={x^r0 for x in roots};pats=defaultdict(int)
            for j in range(d):
                patt=tuple(sorted(x for x in R if x>>j&1))
                if patt:pats[patt]|=1<<j
            blocks=tuple(pats.values());w=[b.bit_count() for b in blocks]
            A={j for j,x in enumerate(w) if x>=2}
            if not A:continue
            S={sum(1<<j for j,b in enumerate(blocks) if x&b) for x in R}
            C=cover(S,w,(0,)*len(w))
            if C is None:continue
            h=[len({x&b for x in F}) for b in blocks]
            assert len(F)>=inflation_count(S,h)+4*len(A)+C[0],(F,S,w,h,C)
            c+=1;high+=any(x>=3 for x in w)
    print('random actual partial cubes',tested,'eligible heavy loci',c,'with weight >=3',high,'PASS',flush=True)


if __name__=='__main__':tests()
