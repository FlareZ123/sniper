"""Independent exact regression for Agent12's subgroup-conductor rank proof.
No floating point or dependency on the Director's checker.
"""
from itertools import product
from random import Random
from fractions import Fraction


def powers(p, a):
    return [p**j for j in range(a+1)]


def phi(p, d):
    return 1 if d == 1 else d-d//p


def strata(v, p):
    n = len(v)
    d = 1
    out = []
    while d <= n:
        assert n % d == 0
        fold = [sum(v[i::d]) for i in range(d)]
        if d == 1:
            active = bool(fold[0])
        else:
            h = d//p
            active = any(fold[i] != fold[i+h] for i in range(d-h))
        if active:
            out.append(d)
        d *= p
    return out


def rank1(v,p):
    return sum(phi(p,d) for d in strata(v,p))


def mixed_pairs():
    pairs = [(u,s,v,t) for u,s,v,t in product((-1,0,1), repeat=4) if u*t+v*s == 0]
    total = 0
    def check(p,a,entries):
        nonlocal total
        m = p**a
        U,V = [1]+[0]*(m-1),[1]+[0]*(m-1)
        for j,(u,s,v,t) in enumerate(entries,1):
            U[j],U[-j],V[j],V[-j] = u,s,v,t
        assert all(U[j]*V[-j]+V[j]*U[-j] == (2 if j==0 else 0) for j in range(m))
        ru,rv = rank1(U,p),rank1(V,p)
        # The t>=1 inequalities are affine; check t=1 and the slope.
        assert ru+rv >= m+1 and rv >= 1
        if len(set(V))>1:
            assert ru+rv >= m+1 and rv >= 2
        total += 1
    for p in (3,5,7):
        for entries in product(pairs,repeat=(p-1)//2):
            check(p,1,entries)
    rng = Random(6210876)
    for p,a in ((3,2),(3,3),(5,2),(7,2)):
        for _ in range(500):
            check(p,a,[rng.choice(pairs) for _ in range((p**a-1)//2)])
    return total


def masks(ds,p):
    for take in product((False,True),repeat=len(ds)):
        s = tuple(d for d,b in zip(ds,take) if b)
        if s:
            yield s,sum(phi(p,d) for d in s)


def budget_profiles():
    cases = 0
    for k in range(1,8):
        c=2**k
        all_d = powers(2,k)
        for j in range(k+1):
            D=2**j
            # Exact restriction of A forces every d>D and at least one d<=D.
            low = [(s,r) for s,r in masks(powers(2,j),2)]
            small_sets = list(masks(powers(2,j),2))
            for p,a in ((3,1),(3,2),(3,3),(5,1),(5,2),(7,1),(11,1)):
                es=powers(p,a)[1:]
                for lows,r0 in low:
                    remaining = c-2-(c-D+r0-1)
                    if remaining<0:
                        continue
                    def rec(i,left,ss):
                        nonlocal cases
                        if i==len(es):
                            if max(max(s) for s in ss)!=D:
                                return
                            cases+=1
                            assert left==0 and r0==1 and lows in ((1,),(2,))
                            assert all(len(s)==1 for s in ss)
                            if D>=4:
                                assert p==3 and ss[0]==(D,)
                                assert all(s in ((1,),(2,)) for s in ss[1:])
                            return
                        for s,r in small_sets:
                            cost=(r-1)*phi(p,es[i])
                            if cost<=left:
                                rec(i+1,left-cost,ss+[s])
                    rec(0,remaining,[])
    return cases


def exact_component(c,d,rng):
    if d==1:
        return [rng.choice((-3,-2,-1,1,2,3))]*c
    v=[rng.choice((-3,-2,-1,1,2,3)) for _ in range(d//2)]
    return (v+[-x for x in v])*(c//d)


def restrictions():
    rng=Random(1298)
    cases=0
    for k in range(1,9):
        c=2**k
        ds=powers(2,k)
        for d0 in ds:
            h=c//d0
            for _ in range(40):
                active=[d for d in ds if rng.randrange(2)]
                comps=[exact_component(c,d,rng) for d in active]
                A=[sum(v[x] for v in comps) for x in range(c)]
                assert strata(A,2)==active
                restricted=A[::d0]
                sr=strata(restricted,2)
                assert all(d0*l in active for l in sr if l>1)
                if 1 in sr:
                    assert any(d<=d0 for d in active)
                if d0>=2:
                    low=rng.choice((1,2))
                    active=[low]+[d for d in ds if d>d0]
                    comps=[exact_component(c,d,rng) for d in active]
                    A=[sum(v[x] for v in comps) for x in range(c)]
                    z=d0//2
                    mean=Fraction(sum(A[::d0]),h)
                    shifted=Fraction(sum(A[z::d0]),h)
                    eps=1 if low==1 or z%2==0 else -1
                    assert shifted==eps*mean
                cases+=1
    return cases


def parity_and_upper():
    parity=upper=0
    for m in range(3,120,2):
        for h in powers(2,8):
            for S in range(1-m,m,2):
                for eps in (-1,1):
                    assert m != h*(m-1-eps*S)
                    parity+=1
    for p in (3,5,7,11):
        for a in range(1,4):
            m=p**a
            if m>150:
                continue
            H=[0]+[1]*((m-1)//2)+[0]*((m-1)//2)
            assert all(H[y]+H[-y]==1 for y in range(1,m))
            assert rank1(H,p)==m
            for q in powers(2,8)[1:]:
                assert 2*m-q*(m-1)!=0
                assert rank1([1]+[0]*(q-1),2)==q
                for x in range(q):
                    for y in range(m):
                        assert ((x==0)-H[y])*((x==0)-H[-y]) == (x==0 and y==0)
                upper+=1
    return parity,upper


if __name__=='__main__':
    print('mixed-delta pairs:',mixed_pairs(),flush=True)
    print('admissible conductor profiles:',budget_profiles(),flush=True)
    print('exact subgroup restrictions:',restrictions(),flush=True)
    print('parity and CRT upper cases:',parity_and_upper(),flush=True)
    print('PASS: independent exact subgroup-conductor diagnostics')
