#!/usr/bin/env python3
"""Exact replay of center/leaf padding and nested-star leading coefficient."""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from functools import lru_cache
from math import factorial
from unit_crossing_components_agent36 import star_monic, sturm, variations, lower_ideals, crossing


def real_count(p):
    s=sturm(p)
    return variations(s,Q(0))-variations(s,Q(1))


def explicit_bound(bs,cs):
    qs=sorted(set(Q(1,b) for b in bs))
    aug=[Q(0)]+qs+[Q(1)]
    delta=min(y-x for x,y in zip(aug,aug[1:]))
    alpha=[Q(c,b) for b,c in zip(bs,cs)]
    bound=2*(1+sum(alpha))/delta
    for b in set(bs):
        I=[i for i,x in enumerate(bs) if x==b]
        if len(I)==2:
            S=sum(bs[i]-cs[i] for i in I)
            L=sum(alpha[i] for i in range(len(bs)) if i not in I)/delta
            bound=max(bound,8*(S+L))
    return max(sum(cs)+1,bound.numerator//bound.denominator+1)


def disjoint_checks():
    constructive=0; asymptotic=0; leaf=0
    for k in range(1,5):
        for distinct in combinations(range(2,8),k):
            for mult in product((1,2),repeat=k):
                bs=[b for b,n in zip(distinct,mult) for _ in range(n)]
                if len(bs)<2 or len(bs)>7:
                    continue
                for cs in ([1]*len(bs),[b-1 for b in bs],[1+(i%(b-1)) for i,b in enumerate(bs)]):
                    a=explicit_bound(bs,cs)
                    assert real_count(star_monic(a,bs,cs))==len(bs)+1
                    constructive+=1
    for mult in product(range(1,5),repeat=3):
        if sum(mult)>8 or max(mult)<3:
            continue
        bs=[b for b,n in zip((3,4,6),mult) for _ in range(n)]
        cs=[1+(i%(b-1)) for i,b in enumerate(bs)]
        count=1+sum(1 if k%2 else 2 for k in mult)
        assert real_count(star_monic(10**12,bs,cs))==count
        asymptotic+=1
    for m in range(2,8):
        for cs in (list(range(1,m+1)),list(range(2,2*m+1,2))):
            a=sum(cs)+1
            assert real_count(star_monic(a,[10**(2*m)]*m,cs))==m+1
            leaf+=1
    print('disjoint explicit double padding',constructive,'large-center multiplicity',asymptotic,'large-leaf distinct overlaps',leaf)


def laminar_monic(a, D, C):
    m=len(D); qs=[Q(1,x.bit_count()) for x in D]
    @lru_cache(None)
    def pure(S):
        p=Q(1)
        for i in range(m):
            if S>>i&1: p*=qs[i]
        return p
    @lru_cache(None)
    def joint(S):
        ids=[i for i in range(m) if S>>i&1]
        U=0
        for i in ids: U|=D[i]
        maxima=[i for i in ids if not any(i!=j and D[i]&~D[j]==0 for j in ids)]
        return (pure(S)+sum(joint(S^(1<<i)) for i in maxima))/(a+(U&~C).bit_count())
    out=[Q(0)]*(m+2)
    for S in range(1<<m):
        k=S.bit_count()
        out[m+1-k]+=(-1)**k*pure(S)
        out[m-k]+=(-1)**(k+1)*joint(S)
    return out


def leading_constant(D,C,b):
    qs=[Q(1,x.bit_count()) for x in D]; q=Q(1,b)
    group=[i for i,x in enumerate(D) if x.bit_count()==b]
    outside=[j for j in range(len(D)) if j not in group]
    ancestors=[j for j in outside if any(D[i]&~D[j]==0 for i in group)]
    B=Q(1);K=(-q)**len(group);Ms=[]
    for j in outside: B*=q-qs[j]
    for j in ancestors: K*=q/(q-qs[j])
    for i in group:
        desc=[j for j in outside if D[j]&~D[i]==0]
        M=Q(0)
        shared=D[i]&C
        while shared:
            e=shared&-shared;shared^=e
            z=Q(1)
            for j in desc:
                if D[j]&e: z*=q/(q-qs[j])
            M+=z
        K*=M; Ms.append(M)
    return B,K,Ms


def joint_series(D,C,N):
    m=len(D);qs=[Q(1,x.bit_count()) for x in D]
    @lru_cache(None)
    def f(S):
        ids=[i for i in range(m) if S>>i&1]
        U=0; p=Q(1)
        for i in ids: U|=D[i];p*=qs[i]
        maxima=[i for i in ids if not any(i!=j and D[i]&~D[j]==0 for j in ids)]
        num=[p]+[Q(0)]*N
        for i in maxima:
            y=f(S^(1<<i))
            for j in range(N+1):num[j]+=y[j]
        u=(U&~C).bit_count()
        return [Q(0)]+[sum(num[j]*(-u)**(h-j) for j in range(h+1)) for h in range(N)]
    return f


def nested_checks():
    cases=0;zero=0;negdouble=0
    for n in range(2,6):
        for lo in lower_ideals(n):
            roots=[i for i in range(n) if lo[i].bit_count()>1]
            for k in range(1,min(4,len(roots))+1):
                for I in combinations(roots,k):
                    D=[lo[i] for i in I]
                    if any(crossing(x,y) for x,y in combinations(D,2)):continue
                    U=0
                    for x in D:U|=x
                    possible=U&~sum(1<<i for i in I)
                    C=possible
                    while C:
                        if all(Di&C for Di in D) and all(lo[v]&~C==0 for v in range(n) if C>>v&1):
                            groups={x.bit_count() for x in D}
                            N=k+1; f=joint_series(D,C,N)
                            for b in groups:
                                q=Q(1,b); r=sum(x.bit_count()==b for x in D)
                                B,K,Ms=leading_constant(D,C,b)
                                ans=[Q(0)]*(N+1)
                                for S in range(1<<k):
                                    term=(-1)**(S.bit_count()+1)*q**(k-S.bit_count())
                                    coeff=f(S)
                                    for j in range(N+1):ans[j]+=term*coeff[j]
                                assert ans[:r+1]==[0]*(r+1)
                                assert ans[r+1]==-B*factorial(r)*K
                                zero+=K==0; negdouble+=(r==2 and K<0); cases+=1
                        C=(C-1)&possible
    # Branch z<j<i, disjoint branch z',w'<i'. Both share z and z' with center.
    D=[0b000011,0b000111,0b111000];C=0b001001
    assert leading_constant(D,C,3)[2]==[Q(-2),Q(1)]
    assert real_count(laminar_monic(10**6,D,C))==2
    # Two identical nested branches: repeated size 2 and 3 both split real.
    D=[0b000011,0b000111,0b011000,0b111000];C=0b001001
    assert real_count(laminar_monic(10**6,D,C))==5
    # Balanced one-branch degeneracy: z<j<i and w<i, shared z,w.
    D=[0b0011,0b1111];C=0b0101
    assert leading_constant(D,C,4)[1]==0
    print('nested leading-coefficient identities',cases,'zero',zero,'negative double',negdouble,'plus three explicit examples')


def repeated_overlap_checks():
    checked=0; degenerate=0
    for m in range(2,7):
        for cs in combinations_with_replacement(range(1,5),m):
            count=1; bad=False
            for c in set(cs):
                k=cs.count(c); outside=[d for d in cs if d!=c]
                if k==1:
                    count+=1;continue
                f=[Q(1)]; B=Q(1)
                for d in outside:
                    B*=c-d; g=[Q(0)]*(len(f)+1)
                    for j,v in enumerate(f):g[j]+=v*(c-d);g[j+1]+=v*d
                    f=g
                K=c**m-c**k*sum(v/Q(k+j) for j,v in enumerate(f))
                if not K:
                    bad=True;break
                count+=1 if k%2 else 2 if K/B>0 else 0
            if bad:
                degenerate+=1;continue
            b=10**14; a=sum(cs)+1
            assert real_count(star_monic(a,[b]*m,cs))==count,(cs,count)
            checked+=1
    print('large-leaf repeated-overlap generic cases',checked,'degenerate skipped',degenerate)


def sharp_three_leaf_check():
    # Exact symbolic quartic discriminant, then an integer coefficient certificate
    # on b>=42 and exact rational Sturm counts at the remaining feasible integers.
    import sympy as sp
    b,x,y=sp.symbols('b x y'); a=sp.Integer(7); cs=(1,2,3)
    @lru_cache(None)
    def joint(S,center):
        if not center:return b**(-S.bit_count())
        if not S:return 1/a
        return sp.factor((joint(S,False)+sum(joint(S^(1<<i),True) for i in range(3) if S>>i&1))/(a+sum(b-cs[i] for i in range(3) if S>>i&1)))
    pol=sp.factor(sum((-1)**(S.bit_count()+c)*joint(S,bool(c))*x**(4-S.bit_count()-c) for S in range(8) for c in (0,1)))
    disc=sp.factor(sp.discriminant(pol,x)); num,den=sp.fraction(disc)
    assert all(v>0 for v in sp.Poly(den,b).all_coeffs() if v)
    shifted=sp.Poly(num.subs(b,y+42).expand(),y)
    assert all(v>0 for v in shifted.all_coeffs())
    for bb in range(4,43):
        count=real_count(star_monic(7,[bb]*3,[1,2,3]))
        assert count==(0 if bb<=17 else 2 if bb<=41 else 4)
    print('sharp a=7, overlaps 1,2,3: 39 exact integer Sturm checks, positive shifted discriminant numerator degree',shifted.degree())


if __name__=='__main__':
    disjoint_checks();nested_checks();repeated_overlap_checks();sharp_three_leaf_check();print('PASS')
