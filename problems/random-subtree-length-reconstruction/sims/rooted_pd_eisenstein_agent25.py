"""Exact integer-weight diagnostic for rooted PD factor reconstruction.
Input laws computed by path union, not the factor recursion. Python 3/SymPy.
"""
from collections import Counter, defaultdict
from itertools import combinations
from random import Random
import sympy as sp

z,q = sp.symbols('z q')


def observations(edges,n,root):
    adj=defaultdict(list)
    for i,(a,b,w) in enumerate(edges):
        adj[a].append((b,i));adj[b].append((a,i))
    paths={}
    for a in range(n):
        stack=[(a,-1,0)]
        while stack:
            v,p,mask=stack.pop()
            if v<n and a<v: paths[a,v]=mask
            for u,i in adj[v]:
                if u!=p: stack.append((u,v,mask|(1<<i)))
    def hull(S):
        mask=0
        for a,b in combinations(sorted(S),2): mask|=paths[a,b]
        return sum(w for i,(_,_,w) in enumerate(edges) if mask>>i&1)
    # Unconditional subset-count law and last-leaf-conditioned law.
    whole=defaultdict(Counter);deleted=defaultdict(Counter)
    for k in range(1,n+1):
        for S in combinations(range(n),k):
            h=hull(S);whole[k][h]+=1
            if root not in S: deleted[k][h]+=1
    p=hull(range(n))-hull(set(range(n))-{root})
    assert sum(hull(range(n))-hull(set(range(n))-{x})==p for x in range(n))==1
    rooted=sp.Poly(sum(c*z**(k-1)*q**h for k in whole
                       for h,c in (whole[k]-deleted[k]).items()),z,q)
    return rooted,adj,Counter(paths[a,b] for a,b in paths)


def expected(edges,n,root):
    adj=defaultdict(list)
    for a,b,w in edges: adj[a].append((b,w));adj[b].append((a,w))
    def signature(v,par):
        return (int(v<n and v!=root),tuple(sorted((w,signature(u,v)) for u,w in adj[v] if u!=par)))
    return signature(root,-1)


def reconstruct(F):
    assert F.eval(z,0).as_expr()==1
    assert F.eval(q,1).as_expr()==(sp.Poly((1+z)**F.degree(z),z)).as_expr()
    coeff,factors=sp.factor_list(F.as_expr(),z,q)
    assert coeff==1
    marks=0;branches=[]
    for f,k in factors:
        f=sp.Poly(f,z,q)
        assert f.eval(z,0).as_expr()==1
        if f.as_expr()==z+1: marks+=k;continue
        n=f.degree(z)
        # Eisenstein at q=1 after shifting z to z-1.
        assert f.eval(q,1).as_expr()==sp.Poly((1+z)**n,z).as_expr()
        a=-f.diff(q).eval(z,-1).eval(q,1)
        assert a>0 and a==int(a)
        shifted=sp.Poly(sp.expand(f.as_expr().subs(z,z-1)),z,q)
        assert shifted.eval(q,1).as_expr()==z**n
        assert shifted.eval(z,0).diff(q).eval(q,1)==-a
        # Reconstruct the inner rooted polynomial after entrance removal.
        H=sp.Poly(sp.cancel(1+(f.as_expr()-1)/q**a),z,q)
        child=reconstruct(H)
        branches.extend([(int(a),child)]*k)
    return marks,tuple(sorted(branches))


def make_tree(n,rng):
    es=[(i,n) for i in range(3)];nxt=n+1
    for i in range(3,n):
        if rng.randrange(3):
            j=rng.randrange(len(es));a,b=es.pop(j)
            es.extend([(a,nxt),(b,nxt),(i,nxt)]);nxt+=1
        else: es.append((i,rng.randrange(n,nxt)))
    root=rng.randrange(n)
    # Every nonroot pendant weight is equal; exactly one distinct pendant.
    p=rng.randrange(1,4);pr=p+rng.randrange(1,4)
    w=[p]*n;w[root]=pr
    return [(a,b,w[a] if a<n else w[b] if b<n else rng.randrange(1,5)) for a,b in es],root


def verify(edges,n,root):
    F,_,_=observations(edges,n,root)
    got=reconstruct(F);want=expected(edges,n,root)
    assert got==want,(got,want,edges,root,F)


if __name__=='__main__':
    rng=Random(20261203);tests=0
    for n in range(3,10):
        for _ in range(15):
            es,root=make_tree(n,rng);verify(es,n,root);tests+=1
    # Multiple repeated classes, nonbinary branching, unequal internal edges.
    es=[(0,7,3),(1,7,1),(2,8,1),(3,8,1),(4,9,2),(5,9,2),(6,9,1),
        (7,10,2),(8,10,1),(9,10,4)]
    verify(es,7,0);tests+=1
    print(f'{tests} independent direct-hull, exact-factor reconstructions PASS')


def verify_min_class(edges,n):
    """Use only subset counts and two-coordinate count laws for extraction."""
    adj=defaultdict(list)
    for i,(a,b,w) in enumerate(edges):
        adj[a].append((b,i));adj[b].append((a,i))
    paths={}
    for a in adj:
        stack=[(a,-1,0)]
        while stack:
            v,par,mask=stack.pop()
            if v<n: paths[a,v]=mask
            for u,i in adj[v]:
                if u!=par: stack.append((u,v,mask|(1<<i)))
    def length(mask): return sum(w for i,(_,_,w) in enumerate(edges) if mask>>i&1)
    X=(1<<n)-1
    S={m:[x for x in range(n) if m>>x&1] for m in range(1<<n)}
    hull={}
    for m,L in S.items():
        bits=0
        for x,y in combinations(L,2): bits|=paths[x,y]
        hull[m]=length(bits)
    pends={x:hull[X]-hull[X^(1<<x)] for x in range(n)}
    p=min(pends.values());C={x for x in range(n) if pends[x]==p};c=len(C)
    # Sum of leaf-rooted polynomials by unconditional minus class-deleted law.
    leafsum=Counter()
    for m,L in S.items():
        if m: leafsum[len(L)-1,hull[m]]+=sum(x in C for x in L)
    R={1:sp.Poly(c+sum(v*z**k*q**(h-p) for (k,h),v in leafsum.items() if k),z,q)}
    for k in range(2,c+1):
        Rk=Counter()
        for m,L in S.items():
            if len(L)!=k or hull[m]!=k*p:continue
            free=X^m;j=free
            while True:
                Rk[j.bit_count(),hull[m|j]-k*p]+=1
                if not j:break
                j=(j-1)&free
        R[k]=sp.Poly(sum(v*z**j*q**h for (j,h),v in Rk.items()),z,q)
    E=sp.Poly(1+z*q**p,z,q);H={}
    from math import comb
    for k in range(c,0,-1):
        H[k]=R[k]*E**k-sum((comb(m,k)*H[m] for m in range(k+1,c+1)),sp.Poly(0,z,q))
    groups=defaultdict(list)
    counts=Counter(adj[x][0][0] for x in C)
    for v,m in counts.items():groups[m].append(v)
    for k in range(1,c+1):
        want=Counter()
        for v in groups[k]:
            for m,L in S.items():
                bits=0
                for x in L: bits|=paths[v,x]
                want[len(L),length(bits)]+=1
        direct=sp.Poly(sum(v*z**j*q**h for (j,h),v in want.items()),z,q)
        assert H[k]==direct,(H[k],direct,edges,k)
        assert H[k].eval(z,0).as_expr()==len(groups[k])
        if len(groups[k])==1:
            got=reconstruct(H[k]);want=expected(edges,n,groups[k][0]);assert got==want
    return sum(len(vs)==1 for vs in groups.values())


if __name__=='__main__':
    tests=isolated=0
    for n in range(4,10):
        for _ in range(12):
            es,_=make_tree(n,rng)
            weights=[1+rng.randrange(3) for _ in range(n)]
            es=[(a,b,weights[a] if a<n else weights[b] if b<n else w) for a,b,w in es]
            isolated+=verify_min_class(es,n);tests+=1
    print(f'{tests} independent minimum-class extraction tests PASS; {isolated} isolated rooted polynomials factored')
