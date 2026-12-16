#!/usr/bin/env python3
"""Exact replay of two-direction folded-dual multi-switch theorem (Agent14)."""
from math import gcd
from random import Random
from bisect import bisect_right


def count_components(n, edges):
    parent = list(range(n))
    c = n
    def root(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x
    for u, v in edges:
        u, v = root(u), root(v)
        if u != v:
            parent[u] = v
            c -= 1
    return c


def macro(r, s, m, residues):
    D, k = r+s, len(residues)
    E = [(x, (-x)%D) for x in range(D) if x < (-x)%D]
    for j,T in enumerate(residues):
        for x in range(D):
            z = (x-T)%D
            if z >= r:
                E.append((j*D+x, (j+1)*D+x))
            if z >= D-r:
                E.append((j*D+x, (j+1)*D+(x+2*r)%D))
    for d in (r,s):
        for t in range(d//2):
            x = (m+k*r-t)%D
            y = (m+k*r-(d-1-t))%D
            E.append((k*D+x,k*D+y))
    assert len(E) == D*(k+1)-2
    return D*(k+1), E


def macro_count(r,s,m,residues):
    return count_components(*macro(r,s,m,residues))


def fold(i,n):
    i %= n
    return min(i,n-i)


def direct_folded(r,s,n,cuts):
    # Quotient tagged step edges by the actual inversion involution.
    m=(n-1)//2
    colour=[(i+bisect_right(cuts,i))%2 for i in range(m+1)]
    E=[]
    for d in (r,s,r+s):
        for v in range(n):
            w=(v+d)%n
            pair=tuple(sorted((v,w)))
            antipair=tuple(sorted(((-v)%n,(-w)%n)))
            if pair>antipair: continue
            x,y=fold(v,n),fold(w,n)
            if x!=y and colour[x]==colour[y]:
                E.append((x,y))
    assert len(E)==m-1
    return count_components(m+1,E)


def direct_primal(r,s,n,cuts):
    """Independent face-walk incidence, then check every primal degree and cycle."""
    m=(n-1)//2
    colour=[(i+bisect_right(cuts,i))%2 for i in range(m+1)]
    faces={}
    for u in range(m+1):
        x=((s*pow(2,-1,n)) + u)%n
        w=x
        for i in range(3 if u==0 else 6):
            v=((0,r,r+s)[i%3]-w)%n
            if w!=v:
                e=tuple(sorted((w,v)))
                faces.setdefault(e,[]).append(u)
            w=v
        assert w==x
    E=[]
    for e,F in faces.items():
        assert len(F)==2 and F[0]!=F[1]
        if colour[F[0]]!=colour[F[1]]: E.append(e)
    deg=[0]*n
    for u,v in E:
        assert (u+v)%n in (0,r,r+s)
        deg[u]+=1; deg[v]+=1
    assert deg==[2]*n and len(E)==n
    return count_components(n,E)


def realize(r,s,residues,mres):
    """Choose smallest strip lengths >=D and final m of desired residue."""
    D=r+s
    cuts=[]
    prev=0
    for j,T in enumerate(residues):
        t=prev+D+(T-j*r-prev)%D
        cuts.append(t)
        prev=t
    m=prev+D-1
    m += (mres-m)%D
    assert m%2==0 and all(b-a>=D for a,b in zip([0]+cuts,cuts+[m+1]))
    return 2*m+1,cuts


def pattern(r,s,k,reverse=False):
    D=r+s
    return [(((-r if j%2==0 else 0) if reverse else (1 if j%2==0 else 1-r)))%D for j in range(k)]


def alignments(r,s,k,reverse):
    d=s-r
    if reverse:
        return [(r-1,3*r-1),(s-1,r+1)] if k%2==0 else [(-1,r-1),(d-1,3*r+1)]
    return [(0,r+1),(d,3*r-1)] if k%2==0 else [(r,3*r+1),(s,r-1)]


def capped_count(r,s,X,k,reverse=False):
    """The repeated-alternation cap graph (no dependence on k except parity).

    Uses bottom/top maps from the proof; all internal vertices are contracted.
    Each label is a pair (location, residue); location 0 means core track.
    """
    D=r+s
    # A and B adjacent cyclic intervals of length r; T is start of A.
    T=0 if reverse else 1
    A={(T+i)%D for i in range(r)}
    B={(T-r+i)%D for i in range(r)}
    R=set(range(D))-A-B
    assert all((x+2*r)%D in R for x in B)
    assert all((x-2*r)%D in R for x in A)
    def bottom(x):
        if x in R: return (0,x)
        if reverse:
            return (0,(x-2*r)%D) if x in A else (1,x)
        return (0,(x+2*r)%D) if x in B else (1,x)
    def top(x):
        if x in R: return (0,x)
        # Forward even or reverse odd: A maps to Z, B separate.
        if (k%2==0) != reverse:
            return (0,(x-2*r)%D) if x in A else (2,x)
        return (0,(x+2*r)%D) if x in B else (2,x)
    V=sorted(set(map(bottom,range(D)))|set(map(top,range(D))))
    ix={v:i for i,v in enumerate(V)}
    E=[]
    for x in range(D):
        y=(-x)%D
        if x<y: E.append((ix[bottom(x)],ix[bottom(y)]))
    for d in (r,s):
        for t in range(d//2):
            x=(X-t)%D; y=(X-d+1+t)%D
            E.append((ix[top(x)],ix[top(y)]))
    return count_components(len(V),E)


def test():
    rng=Random(141428)
    macro_tests=primal_tests=cap_tests=aligned_tests=0
    for _ in range(1200):
        r=rng.randrange(1,30,2); s=rng.randrange(r,70,2)
        D=r+s; k=rng.randrange(0,7)
        residues=[rng.randrange(D) for _ in range(k)]
        n,cuts=realize(r,s,residues,rng.randrange(0,D,2))
        if gcd(gcd(r,s),n)>1:continue
        m=(n-1)//2
        C=macro_count(r,s,m,residues)
        assert C==direct_folded(r,s,n,cuts)
        macro_tests+=1
        assert C-1==direct_primal(r,s,n,cuts)
        primal_tests+=1
    for r in range(1,44,2):
        for s in range(2*r+1,150,2):
            D=r+s; d=s-r
            for reverse in (False,True):
                for k in (1,2,3,4,7):
                    for X,a in alignments(r,s,k,reverse):
                        expect=gcd(d,a)//2+1
                        got=macro_count(r,s,X-k*r,pattern(r,s,k,reverse))
                        assert got==expect==capped_count(r,s,X,k,reverse)
                        aligned_tests+=1
                    X=rng.randrange(D)
                    assert macro_count(r,s,X-k*r,pattern(r,s,k,reverse))==capped_count(r,s,X,k,reverse)
                    cap_tests+=1
    # Actual cycles from each alignment, including a non-unit-difference triple.
    success=0
    for _ in range(600):
        r=rng.randrange(1,20,2); s=rng.randrange(2*r+1,70,2)
        D=r+s; k=rng.randrange(1,8); rev=bool(rng.randrange(2))
        X,a=rng.choice(alignments(r,s,k,rev))
        n,cuts=realize(r,s,pattern(r,s,k,rev),(X-k*r)%D)
        if gcd(gcd(r,s),n)>1:continue
        expect=gcd(s-r,a)//2
        assert direct_primal(r,s,n,cuts)==expect
        primal_tests+=1
        success += expect==1
    n=525; r=3; s=7; m=(n-1)//2; k=5
    residues=pattern(r,s,k)
    # realize cut residues without changing n
    _,cuts=realize(r,s,residues,m%(r+s))
    assert m+1-cuts[-1]>=r+s
    assert all(gcd(n,d)>1 for d in (r,s,r+s))
    assert direct_primal(r,s,n,cuts)==1
    print('macro/direct',macro_tests,'cap reductions',cap_tests,'aligned gcd',aligned_tests,'primal',primal_tests,'aligned Hamilton',success,'nonunit example n=525 PASS')

if __name__=='__main__':test()
