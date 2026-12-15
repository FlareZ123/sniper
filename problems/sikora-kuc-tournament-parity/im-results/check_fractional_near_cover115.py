#!/usr/bin/env python3
"""Exact diagnostics for fractional near-relation covers (Agent 115)."""
from fractions import Fraction as F
from itertools import combinations, product
from math import prod
import random

rng = random.Random(115508105)


def span(vs):
    out = {0}
    for v in vs:
        out |= {w ^ v for w in out}
    return out


def dot(x, y):
    return (x & y).bit_count() & 1


def sign(b):
    return -1 if b & 1 else 1


def maskweight(mask, z):
    return prod(z[i] for i in range(len(z)) if mask >> i & 1)


def info_sets(C, q):
    d = len(C).bit_length() - 1
    assert len(C) == 1 << d
    out = []
    for inds in combinations(range(q), d):
        I = sum(1 << i for i in inds)
        if len({u & I for u in C}) == len(C):
            out.append(I)
    assert out
    return out


def overlap_by_pairs(C, t):
    Is = info_sets(C, len(t))
    return min(sum(t[i] for i in range(len(t)) if (I & J) >> i & 1)
               for I in Is for J in Is)


def overlap_by_shortening(C, t):
    q = len(t)
    full = (1 << q) - 1
    short = [(sum((u & ~W) == 0 for u in C).bit_length() - 1, W)
             for W in range(full + 1)]
    for d, W in short:
        assert sum((u & ~W) == 0 for u in C) == 1 << d
    ans, lo = F(0), F(0)
    for hi in sorted(set(t)):
        A = sum(1 << i for i in range(q) if t[i] <= lo)
        deficit = max(2*d - W.bit_count() - (W & A).bit_count() for d,W in short)
        assert deficit >= 0
        ans += (hi-lo)*deficit
        lo = hi
    return ans


def check_overlap():
    cases = large = 0
    for q in range(1, 10):
        for k in range(40):
            C = span(rng.randrange(1 << q) for _ in range(rng.randrange(q+1)))
            t = [F(rng.randrange(1, 11), 10) for _ in range(q)]
            a = overlap_by_pairs(C, t)
            b = overlap_by_shortening(C, t)
            assert a == b, (C,t,a,b)
            large += a > 0
            # monotonicity when taking a subcode
            sub = span(rng.choice(tuple(C)) for _ in range(rng.randrange(q+1)))
            assert overlap_by_pairs(sub, t) <= a
            cases += 1
    for q in range(4, 14, 2):
        C1 = span((1 << i) | (1 << ((i+1) % q)) for i in range(0,q,2))
        C2 = span((1 << i) | (1 << ((i+1) % q)) for i in range(1,q,2))
        C = span(C1 | C2)
        assert len(C) == 1 << (q-1)
        t = [F(1,3)]*q
        assert overlap_by_pairs(C1,t)==overlap_by_pairs(C2,t)==0
        assert overlap_by_pairs(C,t)==F(q-2,3)
    return cases,large


def random_tournament(q):
    rows = [0]*q
    for i in range(q):
        if rng.randrange(2):
            rows[i] |= 1 << i
        for j in range(i):
            if rng.randrange(2):
                rows[i] |= 1 << j
            else:
                rows[j] |= 1 << i
    return rows


def row_product(rows, U):
    out = 0
    for i,row in enumerate(rows):
        if U >> i & 1:
            out ^= row
    return out


def weight_partition(q):
    weights = [rng.randrange(1,10) for _ in range(q)]
    return [F(w,sum(weights)) for w in weights]


def check_moments():
    cases = tuples = covers = ref_evals = 0
    for q in range(2,7):
        allwords = range(1 << q)
        even = [u for u in allwords if u.bit_count()%2==0]
        for _ in range(12):
            rows = random_tournament(q)
            p = weight_partition(q)
            m = min(F(q),1/max(p)) # intensity bound, need not be integer for identity
            t = [m*x for x in p]
            r = [x/(1+x) for x in t]
            Dw = [prod(r[i] if D>>i&1 else 1-r[i] for i in range(q)) for D in allwords]
            assert sum(Dw)==1 and max(r)<=F(1,2)
            # Three genuinely fractional pieces, then one fallback piece for the empty mask.
            codes = [span(rng.choice(even) for _ in range(rng.randrange(q))) for _ in range(3)]
            lam = [F(1,2)]*3
            coverage = {U:sum(w for C,w in zip(codes,lam) if U in C) for U in even}
            H = {U for U in even if coverage[U]>=1}
            assert 0 in H
            L = 4
            actual_by_mask = {U:F(0) for U in even}
            cache = {}
            for I in product(range(q),repeat=L):
                S=U=0
                for i in I:
                    S |= 1 << i
                    U ^= 1 << i
                if (S,U) not in cache:
                    R = row_product(rows,U)
                    val=prod(1-r[y] if S>>y&1 else 1-2*r[y] if R>>y&1 else 1 for y in range(q))
                    # Independent enumeration of D.
                    val2=sum(Dw[D]*sign(dot(R,D)) for D in allwords if not D&S)
                    assert val==val2 and 0<=val<=1
                    cache[S,U]=val
                actual_by_mask[U] += prod(p[i] for i in I)*cache[S,U]
                tuples += 1
            # Direct actual polynomial moment.
            direct=sum(Dw[D]*sum(p[i]*sign(dot(rows[i],D)) for i in range(q) if not D>>i&1)**L for D in allwords)
            assert direct == sum(actual_by_mask.values())
            refs=[]
            for C in codes:
                ref=F(0)
                for D in allwords:
                    actual_sign=sum(dot(rows[i],D)<<i for i in range(q))
                    dual=[z for z in allwords if all(dot(z,U)==dot(actual_sign,U) for U in C)]
                    assert len(dual)*len(C)==1<<q
                    ref += Dw[D]*sum(sum(p[i]*sign(z>>i) for i in range(q) if not D>>i&1)**L for z in dual)/len(dual)
                    ref_evals += len(dual)
                assert ref==sum(actual_by_mask[U] for U in C)
                refs.append(ref)
            assert sum(actual_by_mask[U] for U in H)<=sum(w*ref for w,ref in zip(lam,refs))
            covers+=len(H)
            cases+=1
    return cases,tuples,covers,ref_evals


def check_gram():
    cases=pairs=cosets=0
    for q in range(2,8):
        allwords = range(1<<q)
        even=[u for u in allwords if u.bit_count()%2==0]
        for _ in range(35):
            rows=random_tournament(q)
            p=weight_partition(q)
            H=span(rng.randrange(1<<q) for _ in range(2)) # cross profiles, as sign masks
            v=rng.randrange(1<<q)
            def mean(x):
                return sum(p[i]*sign(x>>i) for i in range(q))
            near={U for U in even if any(abs(mean(h^row_product(rows,U)))>F(1,8) for h in H)}
            codes=[span(rng.choice(even) for _ in range(rng.randrange(q))) for _ in range(3)]
            lam=[F(1,2)]*len(codes)
            for W in near:
                c=sum(w for C,w in zip(codes,lam) if W in C)
                if c<1:
                    codes.append({0,W});lam.append(1-c)
            assert all(sum(w for C,w in zip(codes,lam) if W in C)>=1 for W in near)
            z=[F(rng.randrange(1,6),10) for i in range(q)]
            cosetmax=[]
            for C in codes:
                vals=[sum(maskweight(u^a,z) for u in C) for a in allwords]
                cosetmax.append(max(vals)); cosets+=len(vals)
            for parity in range(2):
                exc=[]
                for U in allwords:
                    if U.bit_count()>q//2 or U.bit_count()%2!=parity:continue
                    for h in H:
                        f=h^row_product(rows,U)
                        mu=mean(f^v)
                        if abs(mu)>F(1,2):
                            exc.append((U,f if mu>0 else f^((1<<q)-1),maskweight(U,z)))
                if not exc: continue
                S=sum(w for U,f,w in exc)
                norm=sum(p[i]*sum(w*sign(f>>i) for U,f,w in exc)**2 for i in range(q))
                assert norm> S*S/4
                near_mass=sum(w*w2 for U,f,w in exc for U2,f2,w2 in exc if U^U2 in near)
                assert near_mass>=S*S/8
                M=max(sum(U==W for U,_,_ in exc) for W in allwords)
                bound=M*sum(w*v for w,v in zip(lam,cosetmax))
                for U,f,w in exc:
                    assert sum(w2 for U2,_,w2 in exc if U^U2 in near)<=bound
                assert S<=8*bound
                pairs+=len(exc)**2
            cases+=1
    return cases,pairs,cosets


def check_matchings():
    cases=matchings=masks=0
    for q in range(2,10):
        for _ in range(35):
            edges=[(i,j) for i,j in combinations(range(q),2) if rng.random()<0.23]
            edges=edges[:12]
            t=[F(rng.randrange(1,11),10) for _ in range(q)]
            r=[x/(1+x) for x in t]
            Q=sum(x*x for x in t)
            D=max(sum(i in e for e in edges) for i in range(q))
            assert sum(t[i]*t[j] for i,j in edges)<=D*Q/2
            seen=set();Z=F(0)
            for flags in range(1<<len(edges)):
                U=0
                for k,(i,j) in enumerate(edges):
                    if flags>>k&1:
                        e=(1<<i)|(1<<j)
                        if U&e:break
                        U|=e
                else:
                    seen.add(U);Z+=maskweight(U,r);matchings+=1
            assert sum(maskweight(U,r) for U in seen)<=Z<=prod(1+r[i]*r[j] for i,j in edges)
            cases+=1;masks+=len(seen)
    return cases,matchings,masks


if __name__=='__main__':
    print('PASS overlap cases,positive:',*check_overlap(),flush=True)
    print('PASS fractional moment cases,tuples,covered masks,reference evaluations:',*check_moments(),flush=True)
    print('PASS Gram cases,ordered pairs,coset evaluations:',*check_gram(),flush=True)
    print('PASS matching cases,matchings,distinct masks:',*check_matchings(),flush=True)
