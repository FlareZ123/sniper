#!/usr/bin/env python3
"""Nested height assignments and exact faithful witness coefficients."""
from itertools import product, permutations, combinations_with_replacement
from math import comb, prod
from fractions import Fraction
from random import Random
from check_repeated_simple_tags27 import vp
from check_binary_pairing27 import bitrank

rng=Random(2704)


def order_mod(ell,p):
    z=ell%p; f=1
    while z!=1: z=z*ell%p; f+=1
    return f


def param(p,ells):
    f=[order_mod(ell,p) for ell in ells]
    q=[ell**z for ell,z in zip(ells,f)]
    a=[vp(z-1,p) for z in q]
    return f,q,a


def assignments(gs,hs):
    k=[sum(g>=h for g in gs) for h in sorted(hs,reverse=True)]
    if any(x<t+1 for t,x in enumerate(k)):return 0
    return prod(x-t for t,x in enumerate(k))


def profiles(gs):
    return [tuple(reversed(hs)) for j in range(len(gs)+1)
            for hs in combinations_with_replacement(range(1,max(gs,default=0)+1),j)
            if assignments(gs,hs)]


def cost(p,d,gs,a,D):
    j=sum(map(len,D)); A=prod(assignments(g,h) for g,h in zip(gs,D))
    assert A
    return comb(d,2)-comb(j,2)+sum(len(h)*z for h,z in zip(D,a))+vp(A,p)


def window(p,d,D):
    j=sum(map(len,D)); assert j>=3
    if p==2 and any(len(set(h))<len(h) for h in D):return 2**(d-j+2)+j-4
    return p**(d-j+1)-1+(j-1)*(p-1)


def best_profiles(p,d,gs,a):
    ds=[D for D in product(*(profiles(g) for g in gs)) if sum(map(len,D))]
    b=min(cost(p,d,gs,a,D) for D in ds)
    opts=[D for D in ds if cost(p,d,gs,a,D)==b]
    regular=min(opts,key=lambda D:(sum(map(len,D)),sum(map(sum,D))))
    top=min(opts,key=lambda D:(-window(p,d,D),sum(map(sum,D)))) if b<=comb(d,2) else None
    return b,regular,top


def test_assignments():
    count=0
    for k in range(1,7):
        for gs in combinations_with_replacement(range(1,5),k):
            for hs in profiles(gs):
                j=len(hs)
                direct=sum(all(gs[i]>=h for i,h in zip(P,hs)) for P in permutations(range(k),j))
                assert direct==assignments(gs,hs)
                count+=1
    print('nested literal assignment checks:',count)


def gl(p,d):return prod(p**d-p**i for i in range(d))

def stab(p,d,j):return p**(j*(d-j))*gl(p,d-j)


def rank_p(rows,p,d):
    if p==2:return bitrank(rows)
    basis={}
    for r in rows:
        x=[r//p**i%p for i in range(d)]
        for i in range(d):
            if x[i]:
                if i in basis:
                    v=x[i];x=[(a-v*b)%p for a,b in zip(x,basis[i])]
                else:
                    u=pow(x[i],-1,p);basis[i]=[u*a%p for a in x];break
    return len(basis)


def slots_and_params(p,d,D,kind):
    slots=[(i,h) for i,hs in enumerate(D) for h in hs]; j=len(slots)
    if kind=='regular': return slots,[(p**i for i in range(j))]
    paired=p==2 and any(len(hs)!=len(set(hs)) for hs in D)
    if paired:
        first=next(s for s in slots if slots.count(s)>1)
        slots.remove(first);slots.remove(first);slots=[first,first]+slots
        big=d-j+1
        opts=[[(2*x,2*x^1) for x in range(2**big)]+[(2*x^1,2*x) for x in range(2**big)]]
        opts.extend([0,2**i] for i in range(big+1,d))
        return slots,[tuple(pair)+tail for pair,*tail0 in product(*opts) for tail in [tuple(tail0)]]
    big=d-j+1; opts=[range(p**big)] + [[k*p**i for k in range(p)] for i in range(big,d)]
    return slots,list(product(*opts))


def weighted_assignments(gs,hs,q):
    return sum(prod(q**min(gs[i],h)-1 for i,h in zip(P,hs))
               for P in permutations(range(len(gs)),len(hs)))


def exact_coeff(p,d,ells,gs,triv,D,kind):
    f,q,a=param(p,ells);slots,labels=slots_and_params(p,d,D,kind)
    labels=[tuple(row) for row in labels]
    j=len(slots); hpair=int(kind=='top' and p==2 and len(set(slots))<j)
    assert all(len(row)==j for row in labels)
    T=[sum(min(g,h) for g in triv[i]) for i,h in slots]
    nonzero_factors=[Fraction(q[i])**(h-t) for (i,h),t in zip(slots,T)]
    total=Fraction(0)
    for mask in range(1<<j):
        idx=[t for t in range(j) if mask>>t&1]; counts=[[] for _ in ells]
        for t in idx:
            i,h=slots[t];counts[i].append(h)
        weight=stab(p,d,len(idx))*prod(f[slots[t][0]] for t in idx)
        weight*=prod(weighted_assignments(g,h,z) for g,h,z in zip(gs,counts,q))
        if not weight:continue
        param_weight=sum(prod(nonzero_factors[t] for t in range(j) if row[t])
                         for row in labels if rank_p((row[t] for t in idx),p,d)==len(idx))
        total+=weight*param_weight
    b=cost(p,d,gs,a,D)
    val=vp(total.numerator,p)-vp(total.denominator,p)
    expected=b+hpair
    assert val==expected,(p,d,ells,gs,triv,D,kind,val,expected)
    return val


def test_witnesses(trials=400):
    checks=[0,0,0];ties=0; examples=[]
    for _ in range(trials):
        p=rng.choice((2,2,2,3,5)); d=rng.randrange(3,7 if p==2 else 6)
        k=rng.randrange(3,d+1); groups=rng.randrange(1,k+1)
        counts=[1]*groups
        for i in range(k-groups):counts[rng.randrange(groups)]+=1
        pool=[ell for ell in (2,3,5,7,11,13,17,19,23,29,31) if ell!=p]
        ells=tuple(rng.sample(pool,groups))
        gs=tuple(tuple(rng.randrange(1,5) for i in range(c)) for c in counts)
        triv=tuple(tuple(rng.randrange(1,6) for i in range(rng.randrange(0,4))) for c in counts)
        f,q,a=param(p,ells);b,reg,top=best_profiles(p,d,gs,a)
        if b>comb(d,2):continue
        if b<comb(d,2):
            exact_coeff(p,d,ells,gs,triv,reg,'regular');checks[0]+=1
        exact_coeff(p,d,ells,gs,triv,top,'top')
        paired=p==2 and any(len(hs)!=len(set(hs)) for hs in top)
        checks[2 if paired else 1]+=1
        if paired:
            flat=[(i,h) for i,hs in enumerate(top) for h in hs]
            for subs in product(*(range(1,h+1) for i,h in flat)):
                sub=tuple(tuple(sorted((s for (i,h),s in zip(flat,subs) if i==k),reverse=True)) for k in range(groups))
                if sub!=top and cost(p,d,gs,a,sub)==b and window(p,d,sub)<window(p,d,top):
                    ties+=1
                    if len(examples)<3:examples.append((d,ells,gs,top,sub,b))
    print('exact faithful coefficients regular,symmetric,paired:',checks,'smaller-window ties:',ties,examples)
    p=2;d=6;ells=(3,);gs=((1,2,3,3),);triv=((2,4,5),)
    f,q,a=param(p,ells); b,reg,top=best_profiles(p,d,gs,a)
    assert b==14 and window(p,d,top)==16
    assert (b+1)*2**d-window(p,d,top)==944
    exact_coeff(p,d,ells,gs,triv,reg,'regular');exact_coeff(p,d,ells,gs,triv,top,'top')
    print('length 1,2,3,3 example PASS',b,top,window(p,d,top))

if __name__=='__main__':
    test_assignments()
    test_witnesses()
