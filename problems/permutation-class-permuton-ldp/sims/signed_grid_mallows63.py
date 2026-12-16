"""Exact combinatorial diagnostics for signed-row Mallows multiphases.

This tests finite word/cut identities, gridding multiplicity and saturation;
analytic limiting statements are proved in the manuscript, not inferred here.
"""
from itertools import product, permutations, combinations_with_replacement
from functools import lru_cache
from random import Random
from fractions import Fraction


def encode(word, signs):
    return tuple(v for a, s in enumerate(signs)
                 for v in sorted((i+1 for i, b in enumerate(word) if a == b),
                                 reverse=s == '-'))


def breaks_ok(word, signs):
    d = len(signs)
    cells = [[i+1 for i,b in enumerate(word) if b == a] for a in range(d)]
    if min(map(len,cells)) < d+3:
        return False
    for a in range(d-1):
        if signs[a] == signs[a+1] == '+' and max(cells[a]) < min(cells[a+1]):
            return False
        if signs[a] == signs[a+1] == '-' and min(cells[a]) > max(cells[a+1]):
            return False
    return True


def griddings(pi, signs):
    """All cut vectors, including repeated cuts for empty cells."""
    n=len(pi)
    d=len(signs)
    @lru_cache(None)
    def go(a,i):
        if a==d:
            return ((),) if i==n else ()
        out=[]
        for k in range(i,n+1):
            if k>=i+2 and ((pi[k-2] < pi[k-1]) != (signs[a]=='+')):
                break
            for tail in go(a+1,k):
                out.append((k,)+tail)
        return tuple(out)
    return go(0,0)


def sum_cuts(pi):
    return tuple(k for k in range(1,len(pi)) if max(pi[:k])==k)


def sum_cut_by_word(w,signs,k):
    a,b=max(w[:k]),min(w[k:])
    return a<b or a==b and signs[a]=='+'


def ds(*p):
    n=0
    out=[]
    for q in p:
        out.extend(n+x for x in q)
        n+=len(q)
    return tuple(out)


def norm(p):
    ranks={x:i+1 for i,x in enumerate(sorted(p))}
    return tuple(ranks[x] for x in p)


def membership(pi,signs,j):
    cuts=(0,)+sum_cuts(pi)+(len(pi),)
    @lru_cache(None)
    def go(i,k):
        if i==len(cuts)-1: return True
        if k==0: return False
        return any(griddings(norm(pi[cuts[i]:cuts[h]]),signs) and go(h,k-1)
                   for h in range(i+1,len(cuts)))
    return go(0,j)


def main():
    rng=Random(63120261208)
    checked_cuts=0
    checked_good=0
    checked_attach=0
    checked_gap=0
    for d in range(2,6):
        for signs in product('+-',repeat=d):
            # Unconditional exact cut criterion, also when some cells are empty.
            for n in range(2,9):
                for _ in range(20):
                    w=[rng.randrange(d) for _ in range(n)]
                    pi=encode(w,signs); cuts=set(sum_cuts(pi))
                    for k in range(1,n):
                        assert sum_cut_by_word(w,signs,k)==(k in cuts)
                        checked_cuts+=1
            # Balanced strong encodings sampled with a deterministic seed.
            good=[]
            while len(good)<12:
                w=list(range(d))*(d+5)
                rng.shuffle(w)
                if not breaks_ok(w,signs): continue
                pi=encode(w,signs)
                h=sum(signs[i]!=signs[i+1] for i in range(d-1))
                g=griddings(pi,signs)
                assert len(g)==2**h, (d,signs,pi,g)
                assert all(len(set(c))==d and c[0]>0 for c in g)
                checked_good+=1
                if sum_cuts(pi): continue
                good.append(pi)
            # Saturated core absorbs only permitted increasing singleton gaps.
            for pi in good[:3]:
                extras=[(),(1,),(1,2),(2,1),(1,2,3),(2,1,3),(3,2,1)]
                for a,b in product(extras,repeat=2):
                    exp=(not a or signs[0]=='+' and a==tuple(sorted(a))) and (not b or signs[-1]=='+' and b==tuple(sorted(b)))
                    assert bool(griddings(ds(a,pi,b),signs))==exp, (signs,a,b)
                    checked_attach+=1
                assert not griddings(ds(pi,good[-1]),signs)
            # Two saturated atoms: exact free gap rule for direct sums of two cells.
            for g0,g1,g2 in product(range(3),repeat=3):
                p=ds(tuple(range(1,g0+1)),good[0],tuple(range(1,g1+1)),good[1],tuple(range(1,g2+1)))
                exp=(g0==0 or signs[0]=='+') and (g2==0 or signs[-1]=='+') and (g1==0 or '+' in (signs[0],signs[-1]))
                assert membership(p,signs,2)==exp, (signs,g0,g1,g2)
                checked_gap+=1
    # Rational affine-envelope construction for arbitrarily many phases.
    checked_envelope=0
    for K in range(1,21):
        d=K+1
        j=[2+sum(range(i+1,K+1)) for i in range(K+1)]
        e=[Fraction(d-1,4*d)+Fraction(i,2*d*d) for i in range(K+1)]
        cross=[2*d*d*(i+1) for i in range(K)]
        for i in range(K+1):
            beta=Fraction(cross[i-1]+cross[i],2) if 0<i<K else Fraction(cross[0],2) if i==0 else Fraction(2*cross[-1])
            score=[j[a]-1+beta*e[a] for a in range(K+1)]
            assert score.index(max(score))==i and score.count(max(score))==1
            checked_envelope+=1
        for i,beta in enumerate(cross):
            score=[j[a]-1+beta*e[a] for a in range(K+1)]
            assert [a for a,x in enumerate(score) if x==max(score)]==[i,i+1]
            checked_envelope+=1
    print('PASS cut criteria',checked_cuts,'strong griddings',checked_good,'attachment',checked_attach,'gap rules',checked_gap,'affine envelope',checked_envelope)


if __name__=='__main__':
    main()
