#!/usr/bin/env python3
"""Exact small-field regression of the paired-incidence toggle rank manuscript.
The arbitrary-field minrank lower bounds are analytic, not inferred from tests.
"""
from itertools import combinations
from random import Random

TRIANGLES = ((3, 13, 14), (7, 11, 12))
S0 = tuple(sorted(sum(TRIANGLES, ())))
FREQUENCY_PAIRS = {3:(1,2), 7:(0,7), 11:(7,12), 12:(0,12),
                   13:(1,12), 14:(2,12)}


def parity(x):
    return x.bit_count() & 1


def labels(t):
    return [(s << (4*i), b) for i in range(t) for s in S0 for b in (0, 1)]


def rank_mod(rows, p):
    pivots = {}
    for row in rows:
        v = [x % p for x in row]
        for j, b in sorted(pivots.items()):
            c = v[j]
            if c:
                v = [(x-c*y) % p for x,y in zip(v,b)]
        j = next((j for j,x in enumerate(v) if x), None)
        if j is not None:
            inv = pow(v[j], -1, p)
            pivots[j] = [(x*inv) % p for x in v]
    return len(pivots)


def entry(x, col):
    s,b = col
    return parity(x&s)^b


def ordinary(t):
    Y=labels(t)
    return [[entry(x,y) for y in Y] for x in range(1 << (4*t))]


def weighted(t,p):
    if p == 2:
        return ordinary(t)
    Y = labels(t)
    def val(x,col):
        s,b=col
        i=(s.bit_length()-1)//4
        a,c=FREQUENCY_PAIRS[s >> (4*i)]
        ca = 1-2*parity(x & (a << (4*i)))
        cc = 1-2*parity(x & (c << (4*i)))
        return (ca+(cc if b else -cc)) % p
    return [[val(x,y) for y in Y] for x in range(1 << (4*t))]


def solve_bits(masks, rhs, d):
    rows = [s | (b << d) for s,b in zip(masks,rhs)]
    for j in range(d):
        k=next(k for k in range(j,d) if (rows[k]>>j)&1)
        rows[j],rows[k]=rows[k],rows[j]
        for k in range(d):
            if k != j and ((rows[k]>>j)&1):
                rows[k] ^= rows[j]
    assert all((rows[j]&((1<<d)-1)) == (1<<j) for j in range(d))
    return sum(((rows[j]>>d)&1)<<j for j in range(d))


def disjoint_bases(t, forbidden):
    groups=[tuple(s << (4*i) for s in tri)
            for i in range(t) for tri in TRIANGLES]
    A,B,untouched=[],[],[]
    for g in groups:
        local=[(s,b) for s in g for b in (0,1)]
        if not (set(local)&forbidden):
            A.extend([(g[0],0),(g[1],0)])
            B.extend([(g[0],1),(g[1],1)])
            untouched.append(g[2])
        else:
            avail=[x for x in local if x not in forbidden]
            pairs=[p for p in combinations(avail,2) if p[0][0]!=p[1][0]]
            P,Q=next((p,q) for p in pairs for q in pairs if not set(p)&set(q))
            A.extend(P); B.extend(Q)
    assert len(untouched)>=2
    for cols,s in zip((A,B),untouched[:2]):
        masks,rhs=zip(*cols)
        x=solve_bits(masks,rhs,4*t)
        extra=(s,1^parity(s&x))
        assert extra not in forbidden and extra not in A and extra not in B
        # Triangular nonzero-pattern minor; independent of nonzero weights.
        assert [entry(x,c) for c in cols]==[0]*(4*t) and entry(x,extra)==1
        for i in range(4*t):
            rs=list(rhs); rs[i]^=1
            w=solve_bits(masks,rs,4*t)
            assert [entry(w,c) for c in cols]==[int(i==j) for j in range(4*t)]
        cols.append(extra)
    assert len(A)==len(B)==4*t+1 and not (set(A)&set(B))
    assert not (forbidden & (set(A)|set(B)))
    return A,B


def full_symmetric(M):
    n,m=len(M),len(M[0])
    return [[0]*n+row[:] for row in M]+[
        [M[x][j] for x in range(n)]+[0]*m for j in range(m)]


def rank_one_toggle(A,u,v,p):
    B=[row[:] for row in A]
    delta=(-B[u][v])%p if B[u][v] else 1
    B[u][u]=(B[u][u]+1)%p
    B[v][v]=(B[v][v]+delta*delta)%p
    B[u][v]=(B[u][v]+delta)%p
    B[v][u]=(B[v][u]+delta)%p
    assert bool(B[u][v]) != bool(A[u][v])
    return B


def main():
    assert set(S0)==set(FREQUENCY_PAIRS)
    assert all(a^b==c for a,b,c in TRIANGLES)
    assert all(a^b==s for s,(a,b) in FREQUENCY_PAIRS.items())
    # All local forbidden pairs and all global two-forbidden choices at t=2,3.
    basis_checks=0
    for t in (2,3):
        for f,g in combinations(labels(t),2):
            disjoint_bases(t,{f,g}); basis_checks+=1
    # All supports of size <=3: no vector supported there has Fourier
    # frequencies confined to {0} union S0, over these odd prime fields.
    fourier_checks=0
    frequencies=set(range(16))-{0,*S0}
    for p in (3,5,7,11):
        for k in (1,2,3):
            for T in combinations(range(16),k):
                R=[[1-2*parity(s&x) for x in T] for s in sorted(frequencies)]
                assert rank_mod(R,p)==k
                fourier_checks+=1
    rng=Random(12520261215)
    cross_checks=full_checks=0
    for t in (1,2,3):
        d=4*t; n=1<<d; r=d+1; Y=labels(t); m=len(Y)
        O=ordinary(t)
        for p in (2,3,5,7,11):
            W=weighted(t,p)
            assert all(bool(a)==bool(b) for R,S in zip(O,W) for a,b in zip(R,S))
            assert rank_mod(W,p)==r
            R0=d+1 if p==2 else 6*t+1
            assert rank_mod(O,p)==R0
            # all toggles for the smallest block; a reproducible sample for t>=2.
            samples=list((x,j) for x in range(n) for j in range(m)) if t==1 else [
                (rng.randrange(n),rng.randrange(m)) for _ in range(8 if t==2 else 3)]
            for x,j in samples:
                W2=[row[:] for row in W]
                W2[x][j]=0 if W2[x][j] else 1
                e=n//8-2
                # Concentrate deleted rows in the defect's two-mask cell.
                s,b=Y[j]
                tri=next(g for i in range(t) for g in [tuple(v<<(4*i) for v in q) for q in TRIANGLES] if s in g)
                a,c=[v for v in tri if v!=s]
                cell=[z for z in range(n) if z!=x and parity(a&z)==parity(a&x) and parity(c&z)==parity(c&x)]
                lost=set(cell[:e]); assert len(lost)==e
                assert rank_mod((row for z,row in enumerate(W2) if z not in lost),p)==r+1
                cross_checks+=1
                # Ordinary cut rank remains full-plus-one after N/4-2 arbitrary deletions.
                O2=[row[:] for row in O]; O2[x][j]^=1
                lost2=set(rng.sample([z for z in range(n) if z!=x],n//4-2))
                assert rank_mod((row for z,row in enumerate(O2) if z not in lost2),p)==R0+1
                cross_checks+=1
            if t==2:
                A=full_symmetric(W)
                assert rank_mod(A,p)==2*r
                cases=[(0,1),(n,n+1),(n,n+2),(0,n),(0,n+1),
                       (n-1,n+m-1),(n-1,n-2)]
                for u,v in cases:
                    assert rank_mod(rank_one_toggle(A,u,v,p),p)==2*r+1
                    full_checks+=1
    print(f'PASS disjoint basis patterns={basis_checks}; Fourier supports={fourier_checks}; '
          f'cross-rank cases={cross_checks}; full symmetric rank-one toggles={full_checks}')

if __name__=='__main__':
    main()
