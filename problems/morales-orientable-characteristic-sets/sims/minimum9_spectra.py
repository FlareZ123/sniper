#!/usr/bin/env python3
"""Exact polynomial-support and orientation certificate for three 9-point matroids.
All polynomial arithmetic is in F_p[t]; no SAT, CAS, or finite-field oracle.
"""
from itertools import combinations, permutations, product

# Coefficients in increasing degree. The p=3 F and H columns are scaled
# by 1-t and 1+t respectively, which are nonzero on the allowed locus.
P2=[[(1,),(1,),(0,),(1,)],[(1,),(0,),(0,),(0,)],[(0,),(1,),(0,),(0,)],
    [(0,),(0,),(1,),(0,)],[(0,),(1,),(1,),(1,)],[(1,),(1,-1),(0,-1,1),(0,)],
    [(1,),(0,),(-1,1),(0,1)],[(1,),(1,-1),(0,),(0,1)],[(0,),(0,),(0,),(1,)]]
P3=[[(1,),(0,),(0,),(0,)],[(0,),(1,),(0,),(0,)],[(0,),(0,),(1,),(0,)],
    [(0,),(0,),(0,),(1,)],[(1,),(1,),(0,),(1,)],[(0,),(1,-1),(1,-1),(2,)],
    [(1,),(0,1),(0,1,-1),(0,1)],[(1,1),(0,1,1),(0,-1,1),(0,)],[(1,),(1,),(1,-1),(2,)]]
P5=[[(a,) for a in c] for c in [(1,0,0,0),(0,1,0,0),(1,1,1,1),(0,0,1,0),
    (1,3,2,0),(1,0,3,1),(1,3,0,4),(0,1,4,4),(0,0,0,1)]]
S2='++++000+-+++-++-++++0+-+---0--+----0-+--+------++++--0--+0+------+----0-+--+---0--0-++-++--+-+0-++0-++++--+--+++++--+--0+++-0+'
S3='++++0+0++++++++++0+--++++++0+--+-+---------+0--0-+--+--++0--+------+-++------+-+++++-++-++0---0--+0++-+-+--+-0+---+--+--+-0+++'
S5='++++0+0++++++++-+-+0-+++-+-0--+----+----+-0--++----0-+--+0+------+----+----+----0+0-----+----+-+--0-++-0--++-+++-+-0++-+++-++0'
N2='ABCH ABCI ABDE ABHI ACEG ACHI AFGI BCDF BCHI BDGI BEFH CDEI CDGH DFHI EGHI'
N3='ABCH ABDE ABFI ACEG ADGI AEFH BCDF BGHI CDEI CDGH CFHI EFGI'
N5='ABCH ABDE ABGI ACEG ADFI AEHI BCDF BDHI BEFH CDGH CEFI DEGI FGHI'
T=list(combinations(range(9),4)); PERM=[(a,(-1)**sum(x>y for x,y in combinations(a,2))) for a in permutations(range(4))]

def check(p,P,S,N,F,id):
    def trim(a):
        a=[x%p for x in a]
        while a and not a[-1]:a.pop()
        return tuple(a)
    def add(a,b):
        c=[0]*max(len(a),len(b))
        for i,x in enumerate(a):c[i]+=x
        for i,x in enumerate(b):c[i]+=x
        return trim(c)
    def mul(a,b):
        if not a or not b:return ()
        c=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):c[i+j]+=x*y
        return trim(c)
    def det(t):
        z=()
        for a,s in PERM:
            y=(s,)
            for i,j in enumerate(a):y=mul(y,P[t[i]][j])
            z=add(z,y)
        return z
    def divmod_monic(a,b):
        assert b[-1]==1 and b
        c=list(a);q=[0]*max(0,(len(a)-len(b)+1))
        while len(c)>=len(b):
            j=len(c)-len(b);v=c[-1];q[j]=v
            for i,x in enumerate(b):c[i+j]=(c[i+j]-v*x)%p
            while c and not c[-1]:c.pop()
        return trim(q),tuple(c)
    assert len(S)==len(T)==126
    C0={t:{'+':1,'-':-1,'0':0}[v] for t,v in zip(T,S)}
    observed=set();factor_hits=[0]*len(F)
    for t in T:
        d=det(t);assert (not d)==(not C0[t]),(id,t,d,C0[t])
        if not d:observed.add(''.join(chr(65+i) for i in t));continue
        for i,f in enumerate(F):
            while len(d)>=len(f):
                q,r=divmod_monic(d,f)
                if r:break
                d=q;factor_hits[i]+=1
        assert len(d)==1 and d[0],(id,t,d)
    assert observed==set(N.split())
    assert all(factor_hits),(id,factor_hits)
    def chi(t):
        if len(set(t))<4:return 0
        return C0[tuple(sorted(t))]*(-1)**sum(a>b for a,b in combinations(t,2))
    C={t:chi(t) for t in product(range(9),repeat=4)}
    for x,y,a,b,c,d in product(range(9),repeat=6):
        q={C[x,y,a,b]*C[x,y,c,d],-C[x,y,a,c]*C[x,y,b,d],C[x,y,a,d]*C[x,y,b,c]}-{0}
        assert q in (set(),{-1,1}),(id,x,y,a,b,c,d,q)
    print(f'PASS M{id}: p={p}, {126-len(observed)} bases, {len(observed)} nonbases, 126 polynomial determinants, factor multiplicities {factor_hits}, 531441 GP relations')

if __name__=='__main__':
    check(2,P2,S2,N2,[(0,1),(1,1),(1,1,1)],51611)
    check(3,P3,S3,N3,[(0,1),(2,1),(1,1)],58744)
    check(5,P5,S5,N5,[],51549)
