#!/usr/bin/env python3
"""Exact standard-library certificate for C(3,n)=1/(n-2), n=13,14.
All arithmetic is integer. The 28 orbit coefficients were found by numerical
search, but the checker does not use or trust that search.
"""
from itertools import combinations
from fractions import Fraction
from math import comb

# Each row represents an unordered orbital of two coordinates z_{ef}=x_e x_f.
# Each coordinate is written as two edges with vertex labels in 0..7.
ROWS = '''
01 02 01 02
01 02 01 03
01 02 01 12
01 02 01 13
01 02 01 23
01 02 01 34
01 02 03 04
01 02 03 12
01 02 03 13
01 02 03 14
01 02 03 34
01 02 03 45
01 02 12 34
01 02 13 23
01 02 13 24
01 02 13 34
01 02 13 45
01 02 34 35
01 02 34 56
01 23 01 23
01 23 01 24
01 23 01 45
01 23 02 13
01 23 02 14
01 23 02 45
01 23 04 25
01 23 04 56
01 23 45 67
'''.strip().splitlines()
WEIGHTS = {
    13: (100, [1600,200,-400,0,200,0,0,-220,110,-29,58,0,0,16,30,-8,2,-48,4,2200,200,0,-32,-22,-4,24,-2,0]),
    14: (2, [36,4,-8,0,4,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,48,4,0,2,0,0,0,0,0]),
}


def posdef_integer(K):
    """Sylvester criterion, leading determinants via fraction-free Bareiss."""
    m=len(K)
    assert all(K[i][j]==K[j][i] for i in range(m) for j in range(m))
    A=[row[:] for row in K]; prev=1; pivots=[]
    for k in range(m):
        pivot=A[k][k]; assert pivot>0, (k,pivot)
        pivots.append(pivot)
        for i in range(k+1,m):
            for j in range(k+1,m):
                value=A[i][j]*pivot-A[i][k]*A[k][j]
                q,r=divmod(value,prev); assert r==0
                A[i][j]=q
        prev=pivot
    return pivots


def certify(n):
    N=n-2; scale, weights=WEIGHTS[n]
    E=list(combinations(range(n),2)); Z=list(combinations(E,2))
    def zpair(e,f): return tuple(sorted((e,f)))
    def perm_z(z,p):
        return zpair(*(tuple(sorted((p[a],p[b]))) for a,b in z))
    def trans(a,b):
        p=list(range(n));p[a],p[b]=p[b],p[a];return p
    def adjacency(e,f): return len(set(e)&set(f))==1
    def kind(z): return 0 if adjacency(*z) else 1
    base=[zpair((0,1),(0,2)),zpair((0,1),(2,3))]
    p=list(range(n));p[:4]=[2,3,0,1]
    generators=[
        [trans(1,2)]+[trans(i,i+1) for i in range(3,n-1)],
        [trans(0,1),trans(2,3),p]+[trans(i,i+1) for i in range(4,n-1)],
    ]
    def orbits(gens):
        lookup={};members=[]
        for z in Z:
            if z in lookup: continue
            i=len(members);group=[z];lookup[z]=i
            for u in group:
                for g in gens:
                    v=perm_z(u,g)
                    if v not in lookup: lookup[v]=i;group.append(v)
                    else: assert lookup[v]==i
            members.append(group)
        assert len(lookup)==len(Z)
        return lookup,members
    parts=[orbits(gens) for gens in generators]
    def normalize(z):
        e,f=z
        if kind(z)==0:
            c=next(iter(set(e)&set(f)));fixed=[c]+sorted((set(e)|set(f))-{c})
        else:fixed=list(e)+list(f)
        order=fixed+[a for a in range(n) if a not in fixed]
        p=[0]*n
        for i,v in enumerate(order):p[v]=i
        assert perm_z(z,p)==base[kind(z)]
        return p
    norms={z:normalize(z) for z in Z}
    def code(z,w):
        k=kind(z)
        return k,parts[k][0][perm_z(w,norms[z])]
    coeff={}
    for row,value in zip(ROWS,weights):
        a,b,c,d=[tuple(map(int,e)) for e in row.split()]
        z,w=zpair(a,b),zpair(c,d)
        for key in [code(z,w),code(w,z)]:
            if key in coeff: assert coeff[key]==value
            coeff[key]=value
    assert len(ROWS)==len(weights)==28
    assert len(coeff)==sum(len(p[1]) for p in parts)==40
    def q(z,w):return coeff[code(z,w)]
    # Every ordered pair of coordinates is in one of these 40 orbits.
    # Verify symmetry and all polynomial coefficient identities on them.
    checks=0
    for k,(_,groups) in enumerate(parts):
        z=base[k]
        for group in groups:
            w=group[0]; assert q(z,w)==q(w,z)
            distinct=set(z)|set(w)
            if z==w:
                assert q(z,w)==scale*(2*N-6*int(adjacency(*z)))
            elif len(distinct)==3:
                e=next(iter(set(z)&set(w))); f,g=sorted(distinct-{e})
                tri=len(set().union(*map(set,distinct)))==3
                assert q(z,w)==scale*(2*int(adjacency(f,g))-6*int(tri))
            else:
                assert len(distinct)==4
                e,f,g,h=sorted(distinct)
                assert q(zpair(e,f),zpair(g,h))+q(zpair(e,g),zpair(f,h))+q(zpair(e,h),zpair(f,g))==0
            checks+=1
    # An invariant symmetric matrix is positive definite iff it is positive
    # definite on the fixed spaces of the two coordinate stabilizers.
    # On a fixed space the integer Gram in orbit-indicator basis is K.
    dims=[];pivot_counts=[]
    for _,groups in parts:
        K=[]
        for g in groups:
            z=g[0]
            K.append([len(g)*sum(q(z,w) for w in h) for h in groups])
        pivots=posdef_integer(K);dims.append(len(K));pivot_counts.append(len(pivots))
        print('n',n,'block',len(K),'positive leading determinants',len(pivots),
              'last determinant digits',len(str(pivots[-1])))
    assert dims==[21,19] and sum(pivot_counts)==40 and checks==40
    print('n',n,'coordinates',len(Z),'orbit checks',checks,'PASS')


def lower_n12():
    # Within a triple weights 40, crossing -4, outside 1.
    d,a,b=40,-4,1
    cnt=[comb(3,j)*comb(9,3-j) for j in range(4)]
    vals=[comb(j,2)*d+j*(3-j)*a+comb(3-j,2)*b for j in range(4)]
    F=sum(c*x*x for c,x in zip(cnt,vals));Q=sum(c*x**4 for c,x in zip(cnt,vals))
    assert F==48096 and Q==235937664 and 10*Q>F*F
    print('n=12 strict lower witness',Fraction(Q,F*F),'PASS')

if __name__=='__main__':
    for n in (13,14):certify(n)
    lower_n12()
