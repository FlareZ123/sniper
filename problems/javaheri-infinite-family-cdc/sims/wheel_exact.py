#!/usr/bin/env python3
"""Exact certificate for the weighted W4 transfer with arbitrary finite demands.
Uses only the Python standard library. See manuscript for cone / basis proof.
Order of coordinates: four one-bit counts, six two-bit moments in lex order,
Z = (death - (p_a+p_b-2q_ab) + sum of cross q)/2.
"""
from itertools import combinations, product
from math import gcd
from collections import Counter

MASKS=tuple(range(1,16))
PAIRS=tuple(combinations(range(4),2))
CROSS=((0,2),(0,3),(1,2),(1,3))

def bits(m): return [(m>>i)&1 for i in range(4)]
def row(m):
    b=bits(m)
    d=(b[0]^b[1])*(1-(b[2]^b[3]))
    z=(d-(b[0]^b[1])+sum(b[i]*b[j] for i,j in CROSS))//2
    return tuple(b+[b[i]*b[j] for i,j in PAIRS]+[z])
V=tuple(map(row,MASKS))

def det(a):
    """Bareiss determinant, exact integer arithmetic."""
    a=[list(r) for r in a]; n=len(a); sign=1; last=1
    if n==0: return 1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[j],a[k]=a[k],a[j];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=a[i][j]*p-a[i][k]*a[k][j]
                assert x%last==0
                a[i][j]=x//last
            a[i][k]=0
        last=p
    return sign*a[-1][-1]

def dot(x,y):return sum(a*b for a,b in zip(x,y))

def kernel_row(m):
    """Derivatives of n_mask in t_1,t_2,t_3,r (t_i=exact triple missing i)."""
    t=[(1,0,0,0),(0,1,0,0),(0,0,1,0),(-1,-1,-1,-2)]
    b=bits(m); k=sum(b)
    if k==1:return tuple(-a for a in t[b.index(1)])
    if k==2:
        i,j=[i for i in range(4) if not b[i]]
        return tuple(-t[i][k]-t[j][k]-(k==3) for k in range(4))
    if k==3:return t[b.index(0)]
    return (0,0,0,1)
K=tuple(map(kernel_row,MASKS))

def certificate():
    # V and K are exact transposes of the primal coordinate / kernel maps.
    for i in range(11):
        for j in range(4):assert sum(v[i]*k[j] for v,k in zip(V,K))==0
    # A basis of masks (all singleton, doubleton, and one triple) is unimodular.
    base=tuple(m for m in MASKS if m.bit_count()<=2 or m==7)
    assert len(base)==11 and abs(det([V[m-1] for m in base]))==1
    # Determine all full-rank bases. Work with the complementary 4x4 minors
    # of the explicit integral kernel, and also check the original 11x11 minors.
    bases=Counter(); half_patterns=Counter()
    ODD=(1,2,4,7,8,11,13,14); EVEN=(3,5,6,9,10,12,15)
    for basis in combinations(MASKS,11):
        comp=tuple(m for m in MASKS if m not in basis)
        d=abs(det([V[m-1] for m in basis])); dk=abs(det([K[m-1] for m in comp])); assert d==dk
        assert d in (0,1,2);bases[d]+=1
        if d==2:
            # Index 2 => exactly one nonzero binary kernel vector on the basis.
            # Exhaust the 2^11 subset sums mod 2. Use bit-vector XOR of rows.
            encoded={m:sum((v%2)<<j for j,v in enumerate(V[m-1])) for m in basis}
            bad=[]
            for size in range(1,12):
                for b in combinations(basis,size):
                    parity=0
                    for m in b:parity ^= encoded[m]
                    if not parity:bad.append(b)
            assert len(bad)==1 and bad[0] in (ODD,EVEN)
            half_patterns[bad[0]]+=1
    assert bases=={0:669,1:672,2:24}
    assert half_patterns=={ODD:8,EVEN:16}
    rep=(1,2,4,8,15)
    P=tuple(sum(V[m-1][j] for m in rep) for j in range(11))
    assert P==(2,2,2,2,1,1,1,1,1,1,2)
    for pattern in (ODD,EVEN):
        w=tuple(sum(V[m-1][j] for m in pattern) for j in range(11))
        assert w[:10]==tuple(2*x for x in P[:10]) and w[10]<=2*P[10]
    print('bases',dict(bases),'half-patterns',dict(half_patterns),'round-up',P)

    # Enumerate dual extreme rays as minimal positive dependencies of at most
    # 5 of the 15 kernel rows. Each support with nullity 1 is determined by
    # signed maximal minors. The nonnegative slack vector is then pulled back
    # to an exact facet in the moment+Z coordinates using the unimodular base.
    facets=set()
    from functools import reduce
    # Inverse of the fixed basis transpose, by cofactors.
    M=[list(V[m-1]) for m in base]; denom=det(M)
    inv=[[((-1)**(i+j))*det([[M[r][c] for c in range(11) if c!=i] for r in range(11) if r!=j])//denom for j in range(11)] for i in range(11)]
    for i in range(11):
        for j in range(11):assert sum(M[i][k]*inv[k][j] for k in range(11))==(i==j)
    for size in range(1,6):
        for supp in combinations(MASKS,size):
            # Find a nonzero (size-1)-minor to certify independent constraint rows.
            cols=next((cols for cols in combinations(range(4),size-1) if any(det([[K[m-1][j] for j in cols] for m in supp if m!=k]) for k in supp)),None)
            if cols is None:continue
            v=[(-1)**i*det([[K[m-1][j] for j in cols] for m in supp if m!=k]) for i,k in enumerate(supp)]
            if all(x<0 for x in v):v=[-x for x in v]
            if not all(x>0 for x in v):continue
            if any(sum(x*K[m-1][j] for x,m in zip(v,supp)) for j in range(4)):continue
            g=reduce(gcd,v);v=[x//g for x in v]
            slack=dict(zip(supp,v)); w=[slack.get(m,0) for m in base]
            a=tuple(dot(r,w) for r in inv)
            assert all(dot(a,row)==slack.get(m,0) for m,row in zip(MASKS,V))
            facets.add(a)
    assert len(facets)==36
    # Transform Z back to death. Clear denominator 2, divide by gcd.
    F=set()
    for a in facets:
        b=[2*x for x in a];z=b[-1]//2;b[-1]=z
        b[0]-=z;b[1]-=z;b[4]+=2*z
        for k in [5,6,7,8]:b[k]+=z
        g=reduce(gcd,b);b=[x//g for x in b]
        F.add(tuple(b))
    assert Counter(f[-1] for f in F)=={0:18,1:11,-1:7}
    upper={f for f in F if f[-1]==-1}
    EXPECTED={
        (1,1,0,0,-2,-1,-1,1,1,2,-1),
        (1,1,0,0,-2,-1,1,1,-1,0,-1),
        (1,1,0,0,-2,1,-1,-1,1,0,-1),
        (1,1,0,0,-2,1,1,-1,-1,2,-1),
        (1,1,0,0,0,-1,-1,-1,-1,2,-1),
        (1,1,0,0,0,-1,1,-1,1,0,-1),
        (1,1,0,0,0,1,-1,1,-1,0,-1),
    }
    assert upper==EXPECTED
    # All facets in (x,y,d) at fixed spokes/cross moments have coefficients
    # +/-1 or 0 on x,y,d, with opposite parity constants for correct lattice.
    assert all(f[4] in (-2,0,2) and f[9] in (-2,0,2) for f in F if f[-1])
    # Facets independent of d give unary, not diagonal, constraints.
    assert all(f[4]*f[9]==0 for f in F if f[-1]==0)
    print('facets',len(F),dict(Counter(f[-1] for f in F)))
    for f in sorted(F,key=lambda r:(r[-1],r)): print(*f)
    return F

if __name__=='__main__':certificate()
