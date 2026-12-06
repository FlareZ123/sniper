#!/usr/bin/env python3
"""Exact local coefficient extension of ProtectedMatchingCertificate10.py.
Only standard-library arithmetic. See protected-component-agent10.md.
"""
from fractions import Fraction as F
from itertools import product, combinations
from ProtectedMatchingCertificate10 import lam, eta, mu, zvals


def prod(xs):
    p = F(1)
    for x in xs:
        p *= x
    return p


def cases(m):
    # Path boundary edges (including absent '-'); whole cycles.
    for cyc in (False, True):
        for es in product('FM', repeat=m if cyc else m-1):
            if cyc and all(t == 'F' for t in es):
                continue
            for left, right in ([('-', '-')] if cyc else product('-FM', repeat=2)):
                edges = es if cyc else (left,) + es + (right,)
                adj = [(edges[i-1], edges[i]) if cyc else (edges[i], edges[i+1])
                       for i in range(m)]
                if any(a == b == 'M' for a, b in adj):
                    continue
                for deg in product(range(1,4), repeat=m):
                    if all(d >= p.count('F') for d,p in zip(deg,adj)):
                        yield cyc, edges, deg


def data(cyc, edges, deg):
    m = len(deg)
    es = edges if cyc else edges[1:-1]
    adj = [(edges[i-1],edges[i]) if cyc else (edges[i],edges[i+1]) for i in range(m)]
    fs = [d-p.count('F') for d,p in zip(deg,adj)]
    ms = [1-p.count('M') for p in adj]
    ext = [a+b for a,b in zip(fs,ms)]
    parent = list(range(m))
    def root(i):
        while i != parent[i]:
            i = parent[i]
        return i
    for i,t in enumerate(es):
        if t == 'F':
            parent[root((i+1)%m)] = root(i)
    roots = [root(i) for i in range(m)]
    pf = F(sum(deg)-sum(fs),2)
    return fs,ms,ext,roots,pf


def coefficient(cyc, edges, deg, relation=None):
    m = len(deg)
    fs,ms,ext,roots,pf = data(cyc,edges,deg)
    ef,em = sum(fs),sum(ms)
    # relation=(u,v,same), only for a pair of size-one external sets.
    unique = list(range(m))
    if relation:
        u,v,same = relation
        assert ext[u] == ext[v] == 1 and u != v
        if same:
            unique.remove(v)
    def union(A):
        e = sum(fs[i] for i in A)
        c = len({roots[i] for i in A if fs[i]})
        lower = max(max((ext[i] for i in A),default=0),sum(ms[i] for i in A),e-c+int(e>0))
        if relation and not same and u in A and v in A:
            lower=max(lower,2)
        return lower
    # One protected selection can cover a block iff its missing vertices lie
    # in some closed neighborhood of the block. Minimal bad sets are exact.
    neighborhoods=[{j for j in range(m) if abs(i-j)<=1 or cyc and abs(i-j)==m-1}
                   for i in range(m)]
    options=[set(range(m))-n for n in neighborhoods if len(n)==3]
    bad=[]
    for k in range(2,m+1):
        for A in combinations(range(m),k):
            s=set(A)
            if not any(s<=n for n in neighborhoods) and not any(set(b)<=s for b in bad):
                bad.append(A)
    def bound(a,ind):
        def hit_lower(ds):
            return prod(1-a**d for d in ds) if ind else max(F(0),1-sum(a**d for d in ds))
        p1=1-hit_lower([ext[i] for i in unique])
        if not bad:
            return p1
        ps=[a**union(A) for A in bad]
        p2=min(F(1),sum(ps),1-max(hit_lower([ext[i] for i in o]) for o in options))
        if ind:
            p2=min(p2,1-prod(1-p for p in ps))
        # For P4/C4, one hit among the possible omitted vertices suffices.
        if m==4:
            p2=min(p2,a**union(set.union(*options)))
        # For P5 or C5, exploit all options sharing one required covered vertex.
        if m==5:
            for i in range(m):
                others=set.union(set(),*(o-{i} for o in options if i in o))
                if others:
                    p2=min(p2,1-hit_lower([ext[i],union(others)]))
        return p1+p2
    q0=(m+2)//3
    q2=F(3,7)*q0+F(4,7)*bound(F(1,2),False)
    hs=[bound(1-z,True) for z in zvals]
    return (F(7*m-sum(deg),13)-lam[0]*q0-lam[1]*q2
            -sum(l*h for l,h in zip(lam[2:],hs))
            +eta[0]*(sum(deg)-m-pf)+eta[1]*em+mu[8]*ef+mu[14]*em)


def whole(cyc,edges):
    return cyc or edges[0]==edges[-1]=='-'


def valid_whole(cyc,edges,deg):
    fs,_,_,roots,_=data(cyc,edges,deg)
    # Every internal forest component needs at least one external F-edge.
    return all(sum(fs[i] for i,r in enumerate(roots) if r==c)>0 for c in set(roots))


assert F(4,13)-eta[0]+3*mu[8] > F(3,10)
assert 4*(F(4,13)-eta[0]+3*mu[8])-sum(lam)>F(1,5)
for m,expected in [(3,470),(4,2038),(5,8378)]:
    cs=list(cases(m)); assert len(cs)==expected
    low=[]; terminal=[]; fullP=[]; fullC=[]; negC=[]
    for cyc,edges,deg in cs:
        r=coefficient(cyc,edges,deg)
        low.append(r)
        if not cyc and '-' in (edges[0],edges[-1]):
            terminal.append(r)
        if whole(cyc,edges) and valid_whole(cyc,edges,deg):
            if not cyc and m==5 and r<=0:
                _,_,ext,_,_=data(cyc,edges,deg)
                pairs=list(combinations([i for i,d in enumerate(ext) if d==1],2))
                for i,j in pairs:
                    r=max(r,min(coefficient(cyc,edges,deg,(i,j,same)) for same in (False,True)))
            if cyc:
                fullC.append(r)
                if r<=0:negC.append((edges,deg))
            else:fullP.append(r)
    print(m,len(cs),'min',min(low),'terminal',min(terminal),'full P',min(fullP),'full C',min(fullC))
    if m==3:assert min(low)>F(1,15)
    if m==4:
        assert min(low)>-F(7,15) and min(terminal)>-F(7,30)
        # The only nonpositive full-cycle coefficients are reducible C4s.
        assert len(negC)==8
        for edges,deg in negC:
            assert all(edges[i]!=edges[(i+1)%4] for i in range(4))
            assert sum(deg)==6 and sorted(deg)==[1,1,2,2]
    if m==5:
        assert min(low)>-F(1,6)
        print('P5 full nonpositive:',sum(r<=0 for r in fullP))
        assert min(fullP)>0
print('PASS component coefficients')
# Additional exact boundary tests used for the size-13 and size-11 paths,
# and a high-external-degree endpoint of an internal 4-block.
for cyc,edges,deg in cases(4):
    if cyc:continue
    r=coefficient(cyc,edges,deg)
    if edges[0]=='-' and edges[-1]!='-' and r<=-F(1,5):
        assert deg==(1,3,3,2)
    _,_,ext,_,_=data(cyc,edges,deg)
    if max(ext[0],ext[-1])>=2:
        assert r>-F(7,30)
for cyc,edges,deg in cases(3):
    if not cyc and edges[0]=='-' and edges[-1]!='-' and deg==(1,3,3):
        assert coefficient(cyc,edges,deg)>F(1,10)
for cyc,edges,deg in cases(5):
    if cyc:continue
    r=coefficient(cyc,edges,deg)
    if edges[0]=='-' and edges[-1]!='-' and r<=-F(2,15):
        assert deg==(3,1,3,3,1)
    if '-' not in (edges[0],edges[-1]) and deg[:2]==(3,1) and deg[-2:]==(1,3):
        assert r>F(1,10)
print('PASS boundary refinements')
