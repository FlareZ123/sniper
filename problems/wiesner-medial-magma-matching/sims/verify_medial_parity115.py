#!/usr/bin/env python3
"""Exact finite checks of the three-quadratic parity twin obstruction.
No external dependencies. Fields GF(4), GF(8), GF(16), GF(32).
The analytic group-spectrum argument is not inferred from these checks.
"""


def mul(a,b,poly,q):
    z=0
    while b:
        if b&1: z ^= a
        b >>= 1
        a <<= 1
        if a&q: a ^= poly
    return z


def tables(k,poly):
    q=1<<k
    M=[[mul(x,y,poly,q) for y in range(q)] for x in range(q)]
    inv=[0]+[M[x].index(1) for x in range(1,q)]
    square=[M[x][x] for x in range(q)]
    sqrt=[square.index(x) for x in range(q)]
    tr=[]
    for x in range(q):
        y=x; z=x
        for _ in range(k-1):
            y=square[y]; z^=y
        assert z in (0,1)
        tr.append(z)
    return q,M,inv,square,sqrt,tr


def run(k,poly):
    q,M,inv,sq,rt,tr=tables(k,poly)
    min_mono=None
    for alpha in range(2,q):
        beta=alpha^rt[alpha]
        assert beta and not tr[beta]
        edges=[]
        degree=[0]*q
        for x in range(1,q):
            for y in range(x+1,q):
                d=x^y
                z=M[x][inv[d]]
                if tr[M[beta][z]]:
                    edges.append((x,y)); degree[x]+=1; degree[y]+=1
                    assert tr[M[alpha][z^sq[z]]]==1
        assert all(t==q//2 for t in degree[1:])
        assert len(edges)==q*(q-1)//4
        if q<=16:
            # Fix the first vertex to owner 0, removing global color symmetry.
            best=min(sum(((s>>(x-1))^(s>>(y-1)))&1==0 for x,y in edges)
                     for s in range(0,1<<(q-1),2))
            assert 192*best >= (q-1)**2
            min_mono=best if min_mono is None else min(min_mono,best)
        for delta in range(1,q):
            # Each eligible root pair has exactly q/2-1 W-values making both
            # twins forced to branch zero; each W determines a reference row.
            for x,y in edges:
                d=x^y
                common=0
                for W in range(1,q):
                    V=M[d][W]
                    U=M[V][x]^M[W][sq[x]]
                    assert U==M[V][y]^M[W][sq[y]]
                    h=M[W][inv[sq[V]]]
                    assert tr[M[U][h]]==0
                    b1=tr[M[M[alpha][U]][h]]
                    t1=tr[M[M[alpha][U]^delta][h]]
                    assert b1==1
                    common+=t1
                assert common==q//2-1
            # All reference intercepts, one fixed arbitrary nonzero slope
            # pair (V,W)=(1,1); q/4 force the extra to the first branch.
            assert sum(tr[U]==0 and tr[M[alpha][U]^delta]==1
                       for U in range(q))==q//4
    print(f'q={q}: all alpha/delta root and degree checks pass; exact min monochrom edges={min_mono}')


if __name__=='__main__':
    for k,p in [(2,0b111),(3,0b1011),(4,0b10011),(5,0b100101)]: run(k,p)
