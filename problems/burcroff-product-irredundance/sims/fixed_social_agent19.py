#!/usr/bin/env python3
"""Exact diagnostics of the universal 3-label fixed-social construction."""
from itertools import product
from fractions import Fraction
from random import Random
from weighted_downsets_agent19 import downsets,formula,digit_prefix


def adjacent(x,y):return all(a!=b for a,b in zip(x,y))


def support(x):return sum(1<<i for i,a in enumerate(x) if a)


def centers_witnesses(d,U,k):
    full=(1<<d)-1;bit=1<<k
    C={A:tuple(0 if not A>>i&1 else 1 if i==k else 1+bool(A&bit) for i in range(d)) for A in U}
    P={A:tuple(0 if A>>i&1 else 2 if i==k and full^A==bit else 1 if i==k else 1+bool(A&bit) for i in range(d)) for A in U}
    return C,P


def admissible(d):
    N=1<<d;full=N-1
    for f in downsets(d):
        F={a for a in range(N) if f>>a&1}
        if F and all(full^a not in F for a in F):yield F


def check_family(d,F):
    N=1<<d;full=N-1;U=set(range(N))-F-{full^a for a in F}
    if not U:return 0,0
    C,P=centers_witnesses(d,U,0)
    assert len(set(C.values()))==len(U)==len(set(P.values()))
    assert set(C.values()).isdisjoint(P.values())
    for A in U:
        assert adjacent(C[A],C[full^A])
        assert support(C[A])==A and support(P[A])==full^A
        assert all((A|B)!=full and ((full^A)|B)!=full for B in F)
        assert all(adjacent(C[B],P[A])==(A==B) for B in U)
    # Odd construction when a proper inclusion exists in U.
    comparable=next(((A,B) for A in sorted(U) for B in sorted(U) if A!=B and A&B==A),None)
    if not comparable:return 1,0
    A,B=comparable;k=next(i for i in range(d) if A>>i&1)
    C,P=centers_witnesses(d,U,k)
    assert adjacent(C[full^A],C[B]);U.remove(A)
    assert all(any(A!=B and adjacent(C[A],C[B]) for B in U) for A in U)
    assert all(all(adjacent(C[B],P[A])==(A==B) for B in U) for A in U)
    return 1,1


def main():
    ev=od=0
    for d in range(2,6):
        n=0
        for F in admissible(d):
            x,y=check_family(d,F);ev+=x;od+=y;n+=1
        print('dimension',d,'admissible nonempty',n)
    print('even families',ev,'odd families',od)
    # Check d=4, t=3 weights, explicit best full-cell support with comparable gap.
    F4=list(admissible(4));rng=Random(1919)
    cases=0
    for _ in range(1000):
        w=[Fraction(rng.randint(1,9),rng.randint(1,9)) for i in range(4)]
        r=sorted(w,reverse=True);target=1+r[0]+r[1]+r[2]+r[0]*r[1]+r[0]*r[2]
        vals,_=digit_prefix(w);best=0
        for F in F4:
            if len(F)>6:continue
            U=set(range(16))-F-{15^a for a in F}
            if len(U)<4:continue
            if not any(A!=B and A&B==A for A in U for B in U):continue
            best=max(best,sum(vals[A] for A in F))
        # Families smaller than six supports can have more social centers available;
        # the upper bound B from the proof still applies if U is comparable.
        assert best==target,(w,best,target)
        cases+=1
    print('four-factor exact support optima',cases,'PASS')
if __name__=='__main__':main()
