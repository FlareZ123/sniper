#!/usr/bin/env python3
"""Uniform primary-shape surplus and exact faithful coefficients."""
from itertools import product,combinations_with_replacement
from math import comb,prod,perm
from fractions import Fraction
from random import Random
from check_repeated_simple_tags27 import vp
from check_cyclic_height27 import param,rank_p,stab,slots_and_params

rng=Random(2705)


def shape_scalar(q,p,g):
    M=[sum(x>=h for x in g) for h in range(1,max(g)+1)]
    a=min(vp(q**m-1,p) for m in M)
    H=next(h for h,m in enumerate(M,1) if vp(q**m-1,p)==a)
    S=sum(M[:H]); assert vp(q**S-1,p)==a
    return a,H,S


def quotient_shapes(g):
    g=sorted(g,reverse=True)
    for t in range(1,len(g)+1):
        for h in combinations_with_replacement(range(1,g[0]+1),t):
            hs=tuple(reversed(h))
            if all(x<=y for x,y in zip(hs,g)):yield hs


def test_surplus():
    count=0; heightchecks=0
    for p,q in ((2,3),(2,5),(2,7),(2,9),(3,4),(3,7),(3,19),(5,11),(5,16)):
        for k in range(1,7):
            for g in combinations_with_replacement(range(1,5),k):
                a,H,S=shape_scalar(q,p,g);heightchecks+=1
                for hs in quotient_shapes(g):
                    weights=[q**sum(x>=h for x in g)-q**i for i,h in enumerate(hs)]
                    assert all(weights)
                    assert sum(vp(w,p) for w in weights)-(len(hs)-1)>=a
                    count+=1
    print('first-height checks:',heightchecks,'surplus quotient checks:',count)


def cost(p,d,ks,aa,J):
    j=sum(J)
    return comb(d,2)-comb(j,2)+sum(a*t+vp(perm(k,t),p) for k,a,t in zip(ks,aa,J))


def win(p,d,J):
    j=sum(J);assert j>=3
    if p==2 and max(J)>=2:return 2**(d-j+2)+j-4
    return p**(d-j+1)-1+(j-1)*(p-1)


def best(p,d,ks,aa):
    Js=[J for J in product(*(range(k+1) for k in ks)) if sum(J)]
    b=min(cost(p,d,ks,aa,J) for J in Js)
    opts=[J for J in Js if cost(p,d,ks,aa,J)==b]
    reg=min(opts,key=sum)
    top=max(opts,key=lambda J:win(p,d,J)) if b<=comb(d,2) else None
    return b,reg,top


def coeff(p,d,ells,ks,shapes,triv,J,kind):
    f,q,_=param(p,ells)
    aa,H,S=zip(*(shape_scalar(z,p,g) for z,g in zip(q,shapes)))
    D=tuple((h,)*j for h,j in zip(H,J))
    slots,labels=slots_and_params(p,d,D,kind); labels=list(map(tuple,labels))
    j=sum(J); pair=int(kind=='top' and p==2 and max(J)>=2)
    T=[sum(min(g,h) for g in triv[i]) for i,h in slots]
    A=[Fraction(q[i])**(h-t) for (i,h),t in zip(slots,T)]
    total=Fraction(0)
    for mask in range(1<<j):
        idx=[t for t in range(j) if mask>>t&1]; counts=[0]*len(ells)
        for t in idx:counts[slots[t][0]]+=1
        weight=stab(p,d,len(idx))*prod((perm(k,l)*(f0*(z**s-1))**l) for k,l,f0,z,s in zip(ks,counts,f,q,S))
        if not weight:continue
        labels_weight=sum(prod(A[t] for t in range(j) if row[t])
                          for row in labels if rank_p((row[t] for t in idx),p,d)==len(idx))
        total+=weight*labels_weight
    val=vp(total.numerator,p)-vp(total.denominator,p)
    assert val==cost(p,d,ks,aa,J)+pair,(p,d,ells,ks,shapes,triv,J,kind,val)
    return val


def test_witnesses(trials=500):
    checks=[0,0,0]; high=0; mixed=0
    for _ in range(trials):
        p=rng.choice((2,2,2,3,3,5));d=rng.randrange(3,8 if p==2 else 6)
        k=rng.randrange(3,d+1); groups=rng.randrange(1,k+1)
        ks=[1]*groups
        for i in range(k-groups):ks[rng.randrange(groups)]+=1
        ells=rng.sample([l for l in (2,3,5,7,11,13,17,19,23,29,31) if l!=p],groups)
        shapes=[tuple(rng.randrange(1,5) for i in range(rng.randrange(1,6))) for _ in ks]
        triv=[tuple(rng.randrange(1,6) for i in range(rng.randrange(0,5))) for _ in ks]
        _,q,_=param(p,ells);aa,H,S=zip(*(shape_scalar(z,p,g) for z,g in zip(q,shapes)))
        b,reg,top=best(p,d,ks,aa)
        if b>comb(d,2):continue
        if b<comb(d,2):coeff(p,d,ells,ks,shapes,triv,reg,'regular');checks[0]+=1
        coeff(p,d,ells,ks,shapes,triv,top,'top')
        pair=p==2 and max(top)>=2; checks[2 if pair else 1]+=1
        high+=any(a>1 for a in aa); mixed+=any(h>1 for h in H)
    print('exact coefficients regular,symmetric,paired:',checks,'scalar>1 cases:',high,'chosen height>1 cases:',mixed)
    p=2;d=7;ells=(3,);ks=(6,);shapes=((1,2),);triv=((1,4,5),)
    aa,H,S=zip(*(shape_scalar(q,p,g) for q,g in zip(param(p,ells)[1],shapes)))
    b,reg,top=best(p,d,ks,aa); assert b==16 and win(p,d,top)==10
    assert (b+1)*2**d-win(p,d,top)==2166
    coeff(p,d,ells,ks,shapes,triv,reg,'regular');coeff(p,d,ells,ks,shapes,triv,top,'top')
    print('six repeated multicyclic types example PASS',b,top,win(p,d,top))

if __name__=='__main__':
    test_surplus();test_witnesses()
