#!/usr/bin/env python3
"""Exact rank-two tree-slice covers and independent graph diagnostics."""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, product
import random
from check_coarse_clamp54 import (actual_medicos, isometric_cube, crossing_sets,
    component_directions, inflation_count, tau_cover, block)


def groups_for(S, A):
    """All nonempty connected edge sets in an actual active component.

    Return direction set -> representative vertices; the projection is a tree.
    """
    out = {}
    for C,J in component_directions(S,A):
        J=sorted(J)
        for k in range(1,len(J)+1):
            for I in combinations(J,k):
                I=frozenset(I)
                for V,K in component_directions(C,I):
                    if K==I:
                        assert len(V)==len(I)+1
                        out[I]=V
    return out


def exact_cover(S,A):
    A=tuple(sorted(A)); groups=groups_for(S,A)
    opts=[(tuple(A.index(j) for j in I),I) for I in groups]
    @lru_cache(None)
    def dp(v):
        if not any(v):return (0,())
        i=next(i for i,x in enumerate(v) if x)
        best=(10**9,())
        for I,K in opts:
            if i not in I or not all(v[j] for j in I):continue
            v1=tuple(x-(j in I) for j,x in enumerate(v))
            n,sol=dp(v1)
            if n+1<best[0]:best=(n+1,(K,)+sol)
        return best
    n,sol=dp((2,)*len(A))
    assert n==len(sol)
    assert all(sum(j in K for K in sol)==2 for j in A)
    return n,[(K,groups[K]) for K in sol]


def endpoint_slice_labels(S,A):
    M=sum(1<<j for j in A)
    C=defaultdict(set)
    for s in S:C[s&~M].add(s&M)
    T={s&M for s in S}
    ends={j:next((s,s^(1<<j)) for s in T if not s>>j&1 and s^(1<<j) in T) for j in A}
    L={j:[t for t,V in C.items() if set(ends[j])<=V] for j in A}
    return T,ends,L


def assignment_cover(S,A,max_states=500000):
    """Independent exact formula via multiplicities and vertex-max Euler sum."""
    A=tuple(sorted(A)); T,E,L=endpoint_slice_labels(S,A)
    choices=[list(combinations_with_replacement(L[j])) for j in A]
    states=1
    for x in choices:states*=len(x)
    if states>max_states:return None
    best=10**9
    for pairlist in product(*choices):
        at={v:{} for v in T}
        for j,(a,b) in zip(A,pairlist):
            for v in E[j]:
                for t in (a,b):at[v][t]=max(at[v].get(t,0),1+(a==b))
        best=min(best,sum(sum(x.values()) for x in at.values())-2*len(A))
    return best


def combinations_with_replacement(L):
    for i,x in enumerate(L):
        for y in L[i:]:yield x,y


def make_host(S,g,heavy,A,cover=None,check=True):
    """Thin active squares, thick inactive rank-two diamonds, light edges.

    Tags use the exact twofold connected-subtree cover, with complementary
    middle choices per direction. Compute literal graph median intersections.
    """
    h=[2 if j not in heavy else 4 if j in A else 5 for j in range(g)]
    w=[1 if j not in heavy else 2 for j in range(g)]
    B=[block(w[j],int(j in heavy and j not in A)) for j in range(g)]
    ep=[b[2] for b in B]; label=lambda s:tuple(ep[j][s>>j&1] for j in range(g))
    H={label(s) for s in S}
    for a,b in combinations(sorted(S),2):
        if a&b!=a:continue
        D=a^b; sub=D; good=True
        while True:
            if a|sub not in S:good=False;break
            if not sub:break
            sub=(sub-1)&D
        if good:
            choices=[[z for z in B[j][0] if z not in ep[j]] if D>>j&1 else [label(a)[j]] for j in range(g)]
            H.update(product(*choices))
    if cover is None:tau,cover=exact_cover(S,A)
    else:tau=len(cover)
    seen=defaultdict(int);tags=[]
    for J,V in cover:
        F=set()
        for j in J:
            s=next(s for s in V if not s>>j&1 and s^(1<<j) in V)
            chain=B[j][3][seen[j]];seen[j]+=1
            v=list(label(s))
            for z in chain:v[j]=z;F.add(tuple(v))
        assert len(F)==2*len(J)+1 and F<=H
        tags.append(F)
    assert all(seen[j]==2 for j in A)
    n=len(H)+sum(map(len,tags))
    assert len(H)==inflation_count(S,h) and n==len(H)+4*len(A)+tau
    if not check:return n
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
    assert actual=={(label(s),0) for s in S}
    ix={v:i for i,v in enumerate(V)}
    for a,b in combinations(S,2):assert ds[ix[label(a),0]][ix[label(b),0]]==sum(w[j] for j in range(g) if (a^b)>>j&1)
    return n


def bridge_example():
    # Central heavy edge c=bit 1, light bit 0. At t=0 arms a,d;
    # at t=1 arms b,e. Maximal active slices are {a,c,d} and {b,c,e}.
    S={0,1,2,3,4,10,17,35};A={1,2,3,4,5}
    assert isometric_cube(S,6) and set(actual_medicos(S))==S
    tau,_=exact_cover(S,A);rel=tau_cover(S,6,A,{j:2 for j in A})
    assert (rel,tau)==(4,6)
    assert assignment_cover(S,A)==tau
    assert make_host(S,6,A,A)==46
    return S,6,A


def star_locus(F,n,free=0):
    """Compatibility graph F; light simplex graph of its cliques.
    Heavy stars at all cliques containing the corresponding vertex.
    """
    C={m for m in range(1<<n) if all((i,j) in F for i,j in combinations([i for i in range(n) if m>>i&1],2))}
    S=set()
    for c in C:
        for f in range(1<<free):
            t=c|(f<<n);S.add(t)
            for j in range(n):
                if c>>j&1:S.add(t|(1<<(n+free+j)))
    g=2*n+free;heavy=set(range(n+free,g))
    assert isometric_cube(S,g)
    # large S: test all triples only if modest
    if len(S)<=120:assert set(actual_medicos(S))==S
    return S,g,heavy


def test_examples():
    S,g,A=bridge_example();total=0;count=0
    for k in range(len(A)+1):
        for P in combinations(A,k):
            P=set(P);tau,_=exact_cover(S,P)
            assert assignment_cover(S,P)==tau
            total+=make_host(S,g,A,P);count+=1
    print('bridge example: all',count,'profiles',total,'vertices; relaxed tau 4, connected tau 6, PC 46 PASS')
    n=5;I={tuple(sorted((i,(i+1)%n))) for i in range(n)}
    F=set(combinations(range(n),2))-I
    S,g,A=star_locus(F,n)
    tau,_=exact_cover(S,A);assert tau==5
    assert assignment_cover(S,A)==5
    one=3 # clique cover of C5
    assert tau<2*one
    total=make_host(S,g,A,A)
    print('C5 incompatibility star: exact twofold chromatic number',tau,'host',total,'PASS')
    # Enumerate all graphs on 3 and 4 vertices; each gives a median star locus.
    rng=random.Random(541210);count=0;total=0;assign=0
    for n in (1,2,3,4):
        pairs=list(combinations(range(n),2))
        for m in range(1<<len(pairs)):
            F={e for k,e in enumerate(pairs) if m>>k&1};S,g,A=star_locus(F,n)
            tau,_=exact_cover(S,A);t2=assignment_cover(S,A)
            if t2 is not None:assert t2==tau;assign+=1
            total+=make_host(S,g,A,A);count+=1
    print('small arbitrary compatibility graphs:',count,'literal hosts',total,'vertices',assign,'assignment checks PASS')


def check_actual(F,d):
    roots=actual_medicos(F)
    if not roots:return (0,0)
    r0=roots[0];F={x^r0 for x in F};R={x^r0 for x in roots}
    pats=defaultdict(int)
    for j in range(d):
        patt=tuple(sorted(x for x in R if x>>j&1))
        if patt:pats[patt]|=1<<j
    blocks=tuple(pats.values());g=len(blocks)
    w=[b.bit_count() for b in blocks]
    A={j for j in range(g) if w[j]==2}
    if not A or any(wj>2 for wj in w):return (0,0)
    S={sum(1<<j for j,b in enumerate(blocks) if x&b) for x in R}
    if any(i in A and j in A for i,j in crossing_sets(S,g)):return (0,0)
    h=[len({x&b for x in F}) for b in blocks];assert h==[2*wj for wj in w]
    tau,_=exact_cover(S,A);rel=tau_cover(S,g,A,{j:2 for j in A})
    assert tau>=rel and len(F)>=inflation_count(S,h)+4*len(A)+tau
    return (1,int(tau>rel))


def test_actual():
    n=0;gaps=0;families=0
    for d in range(1,5):
        N=1<<d
        for m in range(1<<(N-1)):
            F=[0]+[i for i in range(1,N) if m>>(i-1)&1]
            if not isometric_cube(F,d):continue
            a,b=check_actual(F,d);n+=a;gaps+=b;families+=1
    rng=random.Random(541210)
    for _ in range(3000):
        d=5;F={0};order=list(range(1,1<<d));rng.shuffle(order);target=rng.randint(2,32)
        while len(F)<target:
            possible=[v for v in order if v not in F and any((v^(1<<j)) in F for j in range(d))]
            rng.shuffle(possible)
            for v in possible:
                if isometric_cube(F|{v},d):F.add(v);break
            else:break
        a,b=check_actual(F,d);n+=a;gaps+=b;families+=1
    print('actual cube families',families,'rank-two noncrossing heavy',n,'strict relaxation gaps',gaps,'PASS')

if __name__=='__main__':
    test_examples()
    test_actual()
