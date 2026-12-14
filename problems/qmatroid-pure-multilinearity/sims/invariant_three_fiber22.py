#!/usr/bin/env python3
"""Exact GF(2) local capacity and section counts for A40's triple-row class."""
from collections import Counter
from itertools import combinations, product

M = (0x0021, 0x968e, 0xa7d4, 0xb55a, 0x6d6d)

def span(xs):
    s = {0}
    for x in xs:
        s |= {x ^ y for y in s}
    return frozenset(s)

def basis(xs):
    s, b = {0}, []
    for x in sorted(xs):
        if x not in s:
            b.append(x)
            s |= {x ^ y for y in s}
    return b

def dot(x, y):
    return (x & y).bit_count() & 1

def mv(a, p, m=4):
    v = 0
    for j in range(p.bit_length()):
        if p >> j & 1:
            v ^= a >> (m*j) & ((1 << m)-1)
    return v

def ann(xs, n):
    return frozenset(x for x in range(1 << n) if all(not dot(x,y) for y in xs))

def kmap(k,p):
    return sum(dot(k,mv(a,p)) << j for j,a in enumerate(M))

def kpacked(k):
    return sum(kmap(k,1 << j) << (5*j) for j in range(4))

def rankpacked(x, m, n):
    return len(basis([(x >> (m*j)) & ((1 << m)-1) for j in range(n)]))

def cols(rows):
    return sum(sum(((r >> j) & 1) << i for i,r in enumerate(rows)) << (5*j) for j in range(3))

def row(t,lam):
    return sum(dot(lam,t >> (5*j) & 31) << j for j in range(3))

def constraint(t,lam,p):
    return sum(lam << (20*i+5*j) for i in range(2) if t >> i & 1 for j in range(4) if p >> j & 1)

def check_local_inputs():
    assert all(rankpacked(kpacked(k),5,4)==4 for k in range(1,16))
    assert all(len(span(kmap(k,p) for k in range(16)))==16 for p in range(1,16))
    b = {lam: len(basis(ann([sum(dot(lam,kmap(k,1<<j))<<j for j in range(4)) for k in (1,2,4,8)],4))) for lam in range(1,32)}
    assert {lam for lam in b if b[lam]==2} == {1,14,16}
    assert {lam for lam in b if b[lam]==1} == {2,3,4,5,8,9}

def check_sections():
    for i,j,k in product(range(2),repeat=3):
        t0=cols((0,0,2,4,1+2*i+4*j))
        t1=cols((0,1,0,4,k+2+4*(j^1)))
        assert all(rankpacked(t,5,3)==3 for t in (t0,t1,t0^t1))
        eq=[]
        for lam in range(1,32):
            bker = [p for p in range(1,16) if all(not dot(lam,kmap(k,p)) for k in (1,2,4,8))]
            ts=[h for h,t in enumerate((0,t0,t1,t0^t1)) if h and not row(t,lam)]
            if lam==1:
                assert len(ts)==3 and len(bker)==3
                zrows=[constraint(t,lam,p) for t in (1,2) for p in basis(bker)]
            else:
                for t in ts:
                    assert len(bker)==1
                    eq.append(constraint(t,lam,bker[0]))
        assert len(eq)==6 and len(basis(eq+zrows))==10
        shear=[(mv(t0,x,5) << (5*p)) | (mv(t1,x,5) << (20+5*p)) for p in range(4) for x in (1,2,4)]
        shift=[kpacked(1<<j) << (20*i) for i in range(2) for j in range(4)]
        assert len(basis(shear+shift))==20
        assert all(not dot(e,t) for e in eq+zrows for t in shear+shift)
    print('eight top forms: six scalar conditions + four independent common-row coordinates; translation rank 20; 6144 section orbits per form')

def check_capacity():
    E2=sorted({span((x,y)) for x,y in combinations(range(1,32),2)},key=lambda s:tuple(sorted(s)))
    assert len(E2)==155 and all(len(e)==4 for e in E2)
    rank_le_1={0}|{sum((v if f >> j & 1 else 0) << (3*j) for j in range(3)) for v in range(1,8) for f in range(1,8)}
    assert len(rank_le_1)==50
    hist=Counter(); caphist=Counter(); perE=Counter()
    for E in E2:
        eb=basis(ann(E,5))
        assert len(eb)==3
        nd=0
        for f in range(1,16):
            db=basis(ann([f],4))
            assert len(db)==3
            # residual K in Hom(ker f,H/E), 3x3 columns packed
            S=span(sum(dot(lam,kmap(k,p)) << (i+3*j) for i,lam in enumerate(eb) for j,p in enumerate(db)) for k in (1,2,4,8))
            assert len(S)==16
            canon=[min(v^k for k in S) for v in range(512)]
            A=set(canon)-{canon[v] for v in rank_le_1}
            assert len(set(canon))==32 and 0 not in A and len(A)<=10
            hist[len(A)]+=1
            lines={frozenset((x,y,canon[x^y])) for x,y in combinations(A,2) if canon[x^y] in A}
            has3=any(all(canon[x^y] in A for y in line) for line in lines for x in A-line)
            # a 3-space is exactly a line plus a disjoint translate of that line including its translating point.
            cap=3 if has3 else 2 if lines else 1 if A else 0
            caphist[cap]+=1
            nd+=cap<2
        perE[nd]+=1
    assert hist=={0:180,1:138,2:300,3:342,4:399,5:387,6:252,7:222,8:75,9:27,10:3}
    assert caphist=={0:180,1:1794,2:351}
    assert sum(caphist.values())==2325
    assert perE=={0:1,4:3,5:3,7:6,9:6,11:12,12:18,13:24,14:39,15:43}
    print('allowed coset size histogram:',dict(sorted(hist.items())))
    print('maximum admissible subspace dimension histogram:',dict(sorted(caphist.items())))
    print('number of f with capacity < 2, histogram across E:',dict(sorted(perE.items())))

if __name__=='__main__':
    check_local_inputs()
    check_sections()
    check_capacity()
    print('PASS')
