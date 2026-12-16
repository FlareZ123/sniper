#!/usr/bin/env python3
"""Deterministic small exact checks for the 3-edge-class polar kernel theorem.
Only Python standard library. The exponential cut census is diagnostic, not
an implementation of the polynomial-size theoretical certificate.
"""
from itertools import combinations
from random import Random
from collections import defaultdict


def bititer(x):
    while x:
        y = x & -x
        yield y.bit_length()-1
        x ^= y


def rank(vs):
    b = {}
    for x in vs:
        while x:
            i = x.bit_length()-1
            if i not in b:
                b[i] = x
                break
            x ^= b[i]
    return len(b)


def span(vs):
    ans = {0}
    for v in vs:
        ans |= {x ^ v for x in ans}
    return ans


def kernel(rows, n):
    """Nullspace via incremental echelon equations and back-substitution."""
    b = {}
    for x in rows:
        while x:
            i = x.bit_length()-1
            if i not in b:
                b[i] = x
                break
            x ^= b[i]
    ans = []
    for j in range(n):
        if j in b:
            continue
        x = 1 << j
        for i in sorted(b):
            if (b[i] & x).bit_count() & 1:
                x ^= 1 << i
        assert all(not ((x & a).bit_count() & 1) for a in b.values())
        ans.append(x)
    return ans


def xor_selected(rows, mask):
    x = 0
    for i in bititer(mask):
        x ^= rows[i]
    return x


def components(n, es):
    par = list(range(n))
    def root(i):
        while par[i] != i:
            par[i] = par[par[i]]
            i = par[i]
        return i
    for u,v in es:
        par[root(u)] = root(v)
    out = defaultdict(list)
    for v in range(n):
        out[root(v)].append(v)
    return list(out.values())


def incidence(n, es):
    out = [0]*n
    for i,(u,v) in enumerate(es):
        out[u] ^= 1 << i
        out[v] ^= 1 << i
    return out


def boundary(es, x):
    return xor_selected([(1<<u)^(1<<v) for u,v in es], x)


def parity_lift(n, es, p):
    """Return any edge bitset with vertex boundary p (or None)."""
    adj = [[] for _ in range(n)]
    for e,(u,v) in enumerate(es):
        adj[u].append((v,e)); adj[v].append((u,e))
    par = [None]*n; order=[]; roots=[]
    for r in range(n):
        if par[r] is not None: continue
        roots.append(r); par[r]=(-1,-1); todo=[r]
        while todo:
            u=todo.pop(); order.append(u)
            for v,e in adj[u]:
                if par[v] is None: par[v]=(u,e); todo.append(v)
    x=0
    for v in reversed(order):
        u,e=par[v]
        if u<0: continue
        if p >> v & 1: x ^= 1<<e; p ^= (1<<v)^(1<<u)
    return x if p == 0 else None


def bipartition(n, es):
    adj=[[] for _ in range(n)]
    for u,v in es: adj[u].append(v); adj[v].append(u)
    col=[-1]*n
    for r in range(n):
        if col[r]>=0: continue
        col[r]=0; todo=[r]
        while todo:
            u=todo.pop()
            for v in adj[u]:
                if col[v]<0: col[v]=1^col[u]; todo.append(v)
                elif col[v]==col[u]: return None
    return col


def classes3(n, es):
    # A vertex pair is separated by some cut of size <=2 iff it has
    # fewer than three edge-disjoint paths (edge Menger theorem).
    cuts=[]
    for s in range(1,1<<(n-1)):
        if sum(((s>>u)^(s>>v))&1 for u,v in es)<=2: cuts.append(s)
    part=defaultdict(list)
    for v in range(n): part[tuple((s>>v)&1 for s in cuts)].append(v)
    return list(part.values())


def class_index(cs, n):
    ix=[-1]*n
    for i,c in enumerate(cs):
        for v in c: ix[v]=i
    return ix


def polar_rows(n, es, basis, oriented=False):
    """Per-vertex polar forms encoded in the upper triangle of a matrix."""
    out=[0]*n; cnt=0
    for i,j in combinations(range(len(basis)),2):
        z,w=basis[i],basis[j]
        s=boundary(es,z&w)
        if oriented: s ^= boundary(es,z)&boundary(es,w)
        for v in bititer(s): out[v] ^= 1<<cnt
        cnt += 1
    return out


def hbits(n, es, x):
    ds=[0]*n; rs=[0]*n
    for i,(u,v) in enumerate(es):
        ds[u]+=1; ds[v]+=1
        if x>>i&1: rs[u]+=1; rs[v]+=1
    return sum((((ds[v]+2*rs[v])//4)&1)<<v for v in range(n))


def collapse(s, ix):
    out=0
    for v in bititer(s): out ^= 1<<ix[v]
    return out


def biconnected_edges(n, es):
    adj=[[] for _ in range(n)]
    for e,(u,v) in enumerate(es): adj[u].append((v,e)); adj[v].append((u,e))
    tin=[-1]*n; low=[-1]*n; tick=0; stack=[]; blocks=[]
    def dfs(u, pe):
        nonlocal tick
        tin[u]=low[u]=tick; tick+=1
        for v,e in adj[u]:
            if e==pe: continue
            if tin[v]<0:
                stack.append(e); dfs(v,e); low[u]=min(low[u],low[v])
                if low[v]>=tin[u]:
                    block=0
                    while True:
                        f=stack.pop(); block ^= 1<<f
                        if f==e: break
                    blocks.append(block)
            elif tin[v]<tin[u]:
                stack.append(e); low[u]=min(low[u],tin[v])
    for r in range(n):
        if tin[r]<0: dfs(r,-1); assert not stack
    return blocks


def check_graph(n, es, rng):
    m=len(es); inc=incidence(n,es); Z=kernel(inc,m); d=len(Z)
    cs=classes3(n,es); k=len(cs); ix=class_index(cs,n)
    cls=[sum(1<<v for v in c) for c in cs]
    P=polar_rows(n,es,Z)
    # Theorem 1: exact polar kernel for all vertex subsets.
    checked=0
    for s in range(1<<n):
        expected=all((s&c) in (0,c) for c in cls)
        assert (xor_selected(P,s)==0)==expected, (n,es,cs,s)
        checked+=1
    assert rank(P)==n-k
    # Common radical of all vertex polars, tested via actual linear rows.
    radrows=[sum((((z&w&inc[v]).bit_count())&1)<<i for i,z in enumerate(Z))
             for v in range(n) for w in Z]
    rb=kernel(radrows,d)
    blocks=biconnected_edges(n,es)
    euler=[a for a in blocks if boundary(es,a)==0]
    assert len(rb)==len(euler)
    assert all(not ((a&z&inc[v]).bit_count()&1) for a in euler for z in Z for v in range(n))
    # Quotient cactus, retaining original interclass edge ids.
    ext=[i for i,(u,v) in enumerate(es) if ix[u]!=ix[v]]
    qe=[(ix[es[i][0]],ix[es[i][1]]) for i in ext]
    qcyc=kernel(incidence(k,qe),len(ext))
    assert all(not (a&b) for a,b in combinations(qcyc,2))
    cycs=[sum(1<<ext[i] for i in bititer(a)) for a in qcyc]
    cnum=len(cycs); piv=[next(bititer(a)) for a in cycs]
    def project(z): return sum(((z>>e)&1)<<i for i,e in enumerate(piv))
    # Individual connected components INSIDE a 3-edge class are essential.
    inside=[es[i] for i in range(m) if i not in ext]
    parts=components(n,inside); pix=class_index(parts,n)
    cmasks=[sum(1<<v for v in c) for c in parts]
    C=[sum(((boundary(es,a)&s).bit_count()&1)<<i for i,a in enumerate(cycs)) for s in cmasks]
    T=kernel(C,cnum)
    assert rank([project(z) for z in Z])==len(T)
    assert all(not ((row&project(z)).bit_count()&1) for row in C for z in Z)
    assert all((z&sum(1<<i for i in ext))==xor_selected(cycs,project(z)) for z in Z)
    # Explicit class-sum affine derivative: bipartite internal components
    # contribute only their chosen endpoint colors; nonbipartite class
    # has an independent unit output.
    bad=set(); colors=[0]*n
    for c in parts:
        mp={v:i for i,v in enumerate(c)}
        ie=[(mp[u],mp[v]) for u,v in inside if u in mp and v in mp]
        col=bipartition(len(c),ie)
        if col is None: bad.add(ix[c[0]])
        else:
            for v,a in zip(c,col): colors[v]=a
    x=rng.randrange(1<<m); h0=hbits(n,es,x)
    coefficients=[]
    for a in cycs:
        out=0; deg=[0]*k
        for e in bititer(a):
            u,v=es[e]
            for w in (u,v):
                j=ix[w]; deg[j]+=1
                if j not in bad and (((x>>e)&1)^colors[w]): out ^= 1<<j
        assert all(a in (0,2) for a in deg)
        for j,c in enumerate(deg):
            if c==2 and j not in bad: out ^= 1<<j
        coefficients.append(out)
    mask=((1<<k)-1)^sum(1<<i for i in bad)
    pred=[xor_selected(coefficients,t) for t in T]+[1<<i for i in bad]
    obs=[collapse(hbits(n,es,x^z)^h0,ix) for z in Z]
    assert rank(pred)==rank(obs)==rank(pred+obs)
    for _ in range(8):
        z=xor_selected(Z,rng.randrange(1<<d))
        got=collapse(hbits(n,es,x^z)^h0,ix)
        expect=xor_selected(coefficients,project(z))
        assert ((got^expect)&mask)==0
    # Choose random defective forest from same-ambient-parity edges.
    H=[(u,v) for u,v in es if ((inc[u].bit_count()^inc[v].bit_count())&1)==0]
    Hcomp=components(n,H)
    order=H[:]; rng.shuffle(order); F=[]
    for u,v in order:
        if rng.randrange(4)==0: continue
        ci=class_index(components(n,F),n)
        if ci[u]!=ci[v]: F.append((u,v))
    Fc=components(n,F); f=len(F)
    N=[sum(((c&sum(1<<v for v in D)).bit_count()&1)<<j for j,c in enumerate(cls)) for D in Fc]
    r=rank([P[u]^P[v] for u,v in F])
    assert r==f-k+rank(N)
    # Orientation lifts can have disjoint support, one within each
    # selected even H-component.
    lifts=[]
    for D in Hcomp:
        if len(D)&1 or rng.randrange(4)==0: continue
        de=[i for i,(u,v) in enumerate(es) if u in D and v in D]
        p=sum(1<<v for v in D)
        y=parity_lift(n,[es[i] for i in de],p); assert y is not None
        ell=sum(1<<de[j] for j in bititer(y)); assert boundary(es,ell)==p
        lifts.append(ell)
    assert all(not (a&b) for a,b in combinations(lifts,2))
    O=[]
    for ell in lifts:
        # For each allowed quotient cycle vector t, row indexed by
        # classes is incidence parity of interclass intersection.
        for t in T:
            a=xor_selected(cycs,t)
            O.append(collapse(boundary(es,a&ell),ix))
    EP=polar_rows(n,es,Z+lifts,oriented=True)
    er=rank([EP[u]^EP[v] for u,v in F])
    assert er==f-k+rank(N+O), (n,es,F,cs,lifts,r,er,N,O)
    # Check every F-combination's oriented zero-polar equivalence.
    fb=[(1<<u)^(1<<v) for u,v in F]
    for a in range(1<<f):
        s=xor_selected(fb,a)
        union=all((s&c) in (0,c) for c in cls)
        csel=sum(1<<j for j,c in enumerate(cls) if (s&c)==c)
        expected=union and all(not ((row&csel).bit_count()&1) for row in O)
        assert (xor_selected(EP,s)==0)==expected
    return checked,1<<f,k<len(parts),len(euler),er-r


def random_graph(n,rng):
    es={(rng.randrange(v),v) for v in range(1,n)}
    density=rng.choice([.08,.2,.4,.7])
    for u in range(n):
        for v in range(u+1,n):
            if rng.random()<density: es.add((u,v))
    return sorted(es)


def main():
    rng=Random(851208); totals=[0]*5; count=0
    # Complete census through five vertices, including articulation,
    # bridge, split class, and Eulerian-block corner cases.
    for n in range(2,6):
        all_es=list(combinations(range(n),2))
        for a in range(1<<len(all_es)):
            es=[all_es[i] for i in bititer(a)]
            if len(components(n,es))!=1: continue
            for i,v in enumerate(check_graph(n,es,rng)): totals[i]+=v
            count+=1
    for n in range(6,10):
        for _ in range(150):
            es=random_graph(n,rng)
            for i,v in enumerate(check_graph(n,es,rng)): totals[i]+=v
            count+=1
    # Two endpoints in a common 3-edge class with disconnected induced
    # subgraph: theta with three length-two paths. This catches the
    # tempting but false assumption that every quotient cycle lifts.
    es=[(u,v) for u in (0,1) for v in (2,3,4)]
    for i,v in enumerate(check_graph(5,es,rng)): totals[i]+=v
    count+=1
    print('PASS graphs',count,'vertex-subset kernels',totals[0],
          'oriented forest-subsets',totals[1],'split-induced-class graphs',totals[2],
          'Eulerian blocks',totals[3],'orientation rank gains',totals[4])

if __name__=='__main__': main()
