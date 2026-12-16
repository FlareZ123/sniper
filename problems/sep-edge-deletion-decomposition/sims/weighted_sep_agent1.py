"""Exact directed weighted-root diagnostics and noncommon shelling examples.
Python 3 standard library only.  The all-size proofs are in the manuscript.
"""
from collections import Counter
from itertools import combinations
from math import comb, lcm
from random import Random


def gauge(n, arcs, bound):
    """Integer cost of all x in the root lattice with cost <= bound.
    Dynamic programming by increasing positive arc cost.  Last coordinate is
    omitted.  No LP, facet enumeration, or approximate calculations.
    """
    z=(0,)*(n-1)
    buckets=[set() for _ in range(bound+1)]
    dist={z:0}; buckets[0].add(z)
    roots=[]
    for i,j,c in arcs:
        roots.append((tuple(int(k==i)-int(k==j) for k in range(n-1)),c))
    for a,B in enumerate(buckets):
        for x in B:
            if dist[x]!=a:continue
            for u,c in roots:
                b=a+c
                if b>bound:continue
                y=tuple(i+j for i,j in zip(x,u))
                if dist.get(y,b+1)>b:
                    dist[y]=b;buckets[b].add(y)
    return dist


def shift(x,v):return tuple(a+b for a,b in zip(x,v))


def check_weighted(n,arcs,i,j,a,b):
    v=tuple(int(k==i)-int(k==j) for k in range(n-1));mv=tuple(-k for k in v)
    D=lcm(a,b,*(c for _,_,c in arcs));d=n-1
    # Enough coefficients to check the complete numerator and the next D+1.
    K=(d+1)*D+D+1
    M=max(c for _,_,c in arcs)*(n-1)
    P=gauge(n,arcs,K+M)
    Q=gauge(n,arcs+[(i,j,a),(j,i,b)],K)
    assert v in P and mv in P
    old=Counter(c for c in P.values() if c<=K)
    new=Counter(Q.values());rhs=Counter()
    layers={}
    for direction,w in [(v,a),(mv,b)]:
        A={}
        for x,c in P.items():
            if c>K:continue
            p=P[shift(x,direction)]-c
            if p<=w:continue
            A.setdefault(p,Counter())[c]+=1
            for s in range(c+w,K+1,w):rhs[s]+=1
            for s in range(c+p,K+1,w):rhs[s]-=1
        layers[w,direction]=A
    assert all(new[k]-old[k]==rhs[k] for k in range(K+1)),(n,arcs,i,j,a,b)
    # Compute standardized Ehrhart numerator both ways.  Layer symmetry
    # follows from opposite perturbations, not from this finite diagnostic.
    N=[0]*(K+1); count=0
    for (w,direction),A in layers.items():
        for p,coeff in A.items():
            H=[sum((-1)**s*comb(d,s)*coeff[k-s*D] for s in range(min(d,k//D)+1)) for k in range(K+1)]
            e=d*D-p
            assert e>=0 and all(h>=0 for h in H),(arcs,p,H)
            assert all(H[k]==0 for k in range(e+1,K+1))
            assert H[:e+1]==H[:e+1][::-1]
            count+=1
            for k,h in enumerate(H):
                if not h:continue
                for l in range(0,D,w):
                    for r in range(w,p):
                        assert k+l+r<=K
                        N[k+l+r]+=h
    E=[];tot=0
    for k in range(K+1):
        tot+=new[k]-old[k];E.append(tot)
    actual=[sum((-1)**s*comb(d+1,s)*E[k-s*D] for s in range(min(d+1,k//D)+1)) for k in range(K+1)]
    e=(d+1)*D-1
    assert N==actual and all(h>=0 for h in N) and N[:e+1]==N[:e+1][::-1] and not any(N[e+1:])
    return count,len(P)


def potential(n, signs, omitted=None, weights=None):
    if omitted is None:
        h=[0]*n
        for i in range(n-1):h[i+1]=h[i]-signs[i]
        assert h[-1]-h[0]==signs[-1]
        return h
    h=[None]*n;u=(omitted+1)%n;h[u]=0
    for _ in range(n-1):
        h[(u+1)%n]=h[u]-signs[u]*weights[u]
        u=(u+1)%n
    return h


def shelling_cycle(n,ell,seed,noncommon=False):
    """C_n visible facet triangulations, independently chosen per facet.
    Facet sign patterns have n/2 positive edges.  Every proper face is a
    simplex, hence all individual circuit triangulations are compatible.
    """
    rng=Random(seed);base=100
    z=[base**i for i in range(n-1)];z.append(-sum(z));c=z[:]
    K=base**(n+1);c[0]+=K;c[ell]-=K
    def obj(h):return sum(x*y for x,y in zip(h,c))
    facets=[]
    forced={}
    if noncommon:
        assert n==8 and ell==2
        forced={frozenset((0,1,2,3)):1,frozenset((0,1,4,5)):1,
                frozenset((0,1,2,4)):-1,frozenset((0,1,3,5)):-1}
        plus=[s for s,g in forced.items() if g==1]
        minus=[s for s,g in forced.items() if g==-1]
        assert Counter(x for s in plus for x in s)==Counter(x for s in minus for x in s)
    for U in combinations(range(n),n//2):
        plus=frozenset(U);s=[1 if k in plus else -1 for k in range(n)]
        p=sum(s[:ell])
        if p<2:continue
        sign=forced.get(plus,rng.choice([-1,1]))
        # w_0 = sign*s_0, so sum s_e w_e = sign.  A lower simplex
        # omits exactly an edge with sign s_e equal to sign.
        w=[sign*s[0]]+[0]*(n-1)
        af=obj(potential(n,s));simp=[]
        for e in range(n):
            if s[e]!=sign:continue
            bf=obj(potential(n,s,e,w))
            S=frozenset((x,s[x]) for x in range(n) if x!=e)
            simp.append((bf,S,p))
        assert len({q[0] for q in simp})==len(simp)
        facets.append((af,simp))
    assert len({f[0] for f in facets})==len(facets)
    ordered=[(S,p) for af,simp in sorted(facets,reverse=True) for bf,S,p in sorted(simp,reverse=True)]
    assert all(a[1]>=b[1] for a,b in zip(ordered,ordered[1:]))
    for i,(S,p) in enumerate(ordered):
        if not i:continue
        intersections=[S&T for T,_ in ordered[:i]]
        ridges={I for I in intersections if len(I)==n-2}
        assert ridges and all(any(I<=R for R in ridges) for I in set(intersections)),(n,ell,i)
    return len(facets),len(ordered),len(set(p for _,p in ordered))


def main():
    rng=Random(1538)
    cases=[]
    # Strongly connected directed cycles, some asymmetric costs, added
    # directed arcs in either or both directions, including duplicate roots.
    for n in (2,3,4):
        for k in range(5):
            arcs=[(x,(x+1)%n,rng.choice((1,2,3))) for x in range(n)]
            for i in range(n):
                for j in range(n):
                    if i!=j and rng.random()<0.45:arcs.append((i,j,rng.choice((1,2,3))))
            i,j=rng.sample(range(n),2);a,b=rng.choice((1,2,3)),rng.choice((1,2,3))
            cases.append((n,arcs,i,j,a,b))
    cases.extend([(4,[(i,i+1,1) for i in range(3)]+[(i+1,i,1) for i in range(3)],0,3,1,1),
                  (4,[(i,i+1,2) for i in range(3)]+[(i+1,i,3) for i in range(3)],0,3,2,3)])
    layers=points=0
    for case in cases:
        x,y=check_weighted(*case);layers+=x;points+=y
    print('PASS weighted exact tests',len(cases),'cases',layers,'nonempty signed slope layers',points,'old lattice points')
    facets=simp=levels=0
    for n,ell,seed in [(8,2,11),(8,3,12),(8,4,13),(10,4,14),(12,5,15)]:
        a,b,c=shelling_cycle(n,ell,seed,noncommon=(n==8 and ell==2));facets+=a;simp+=b;levels+=c
    print('PASS cycle local shellings',facets,'visible facets',simp,'top simplices',levels,'height levels; C8 noncommon certificate')

if __name__=='__main__':main()
