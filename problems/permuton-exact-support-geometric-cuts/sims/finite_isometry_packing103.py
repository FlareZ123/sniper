"""Exact rational regression of the folded-rectangle packing lemma."""
from fractions import Fraction as Q
from math import gcd


def fold(t):
    t %= 2
    return min(t, 2-t)


def disjoint(intervals):
    v = sorted(intervals)
    return all(a < b for a,b in v) and all(b <= c for (_,b),(c,_) in zip(v,v[1:]))


def complement(intervals):
    out, x = [], Q(0)
    for a,b in sorted(intervals):
        if x < a: out.append((x,a))
        x = b
    if x < 1: out.append((x,Q(1)))
    return out


def repair(X,Y):
    X,Y=list(X),list(Y); out=[]; i=j=0
    while i < len(X) and j < len(Y):
        a,b=X[i]; c,d=Y[j]; h=min(b-a,d-c)
        assert h > 0
        out.append(((a,a+h),(c,c+h)))
        if a+h == b: i+=1
        else: X[i]=(a+h,b)
        if c+h == d: j+=1
        else: Y[j]=(c+h,d)
    assert i==len(X) and j==len(Y)
    return out


def check(b,q):
    tau=q*b % 1
    delta=min(tau,1-tau)
    lo,hi=(Q(0),(1-tau)/2) if tau<=Q(1,2) else ((1-tau)/2,Q(1,2))
    X=[]; Y=[]
    for k in range(q):
        l=2*(k+lo)/q; r=2*(k+hi)/q
        # Fold cutpoints must not occur in the interior.
        assert not any(l < z < r for z in (Q(1),1-b,2-b))
        xx=tuple(sorted((fold(l),fold(r))))
        yy=tuple(sorted((fold(l+b),fold(r+b))))
        assert xx[1]-xx[0]==yy[1]-yy[0]==r-l
        # Midpoint must lie on a literal allowed branch.
        t=(l+r)/2; x,y=fold(t),fold(t+b)
        assert y in (x+b,x-b,b-x,2-b-x)
        X.append(xx); Y.append(yy)
    assert disjoint(X) and disjoint(Y)
    assert sum(b-a for a,b in X)==1-delta
    tail=repair(complement(X),complement(Y))
    assert len(tail)<=2*q+1
    assert sum(b-a for ((a,b),_) in tail)==delta
    XX=sorted(X+[x for x,_ in tail]); YY=sorted(Y+[y for _,y in tail])
    assert disjoint(XX) and disjoint(YY)
    assert sum(b-a for a,b in XX)==sum(b-a for a,b in YY)==1
    return q,len(tail)


if __name__=='__main__':
    cases=pieces=repairs=0
    for d in range(2,31):
        for p in range(1,d):
            if gcd(p,d)!=1: continue
            for q in range(1,25):
                n,m=check(Q(p,d),q)
                cases+=1; pieces+=n; repairs+=m
    print(f'PASS {cases} rational parameters/budgets, {pieces} literal packing pieces, {repairs} repair pieces')
