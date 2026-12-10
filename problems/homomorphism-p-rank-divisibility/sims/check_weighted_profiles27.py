#!/usr/bin/env python3
"""Finite quotient-profile lower bound and cyclic witness upper bound.
Input groups by prime: each group lists the primary length tuples of the
independent source types. All counts are exact Python integers.
"""
from itertools import product,combinations_with_replacement
from math import comb,prod,perm
from functools import lru_cache
from random import Random
from fractions import Fraction
from check_repeated_simple_tags27 import vp
from check_uniform_isotypes27 import quotient_shapes
from check_cyclic_height27 import param,rank_p,stab,slots_and_params

rng=Random(2706)

@lru_cache(None)
def epi(q,g,hs):
    g=tuple(sorted(g,reverse=True)); hs=tuple(sorted(hs,reverse=True))
    if len(hs)>len(g) or any(x>y for x,y in zip(hs,g)):return 0
    M=[sum(x>=h for x in g) for h in hs]
    dim=sum(min(x,h) for x in g for h in hs)
    return q**(dim-sum(M))*prod(q**m-q**i for i,m in enumerate(M))


def weighted_injections(vecs,k):
    dp={0:1}
    for v in vecs:
        nd={}
        for mask,a in dp.items():
            for i,b in enumerate(v):
                if b and not mask>>i&1:nd[mask|1<<i]=nd.get(mask|1<<i,0)+a*b
        dp=nd
    return sum(dp.values())


def local_profiles(p,q,gs,cyclic=False):
    shapes=sorted(set(h for g in gs for h in quotient_shapes(g) if not cyclic or len(h)==1))
    vs={h:tuple(epi(q,g,h)//p**(len(h)-1) for g in gs) for h in shapes}
    yield (),0,0,False
    for j in range(1,len(gs)+1):
        for D in combinations_with_replacement(shapes,j):
            x=weighted_injections([vs[h] for h in D],len(gs))
            if x:
                a=vp(x,p);m=sum(len(h)-1 for h in D)
                assert a>=j
                yield D,a,m,len(set(D))<j


def window(p,d,j,pair):
    if p==2 and pair:return 2**(d-j+2)+j-4
    return p**(d-j+1)-1+(j-1)*(p-1)


def profiles(p,d,ells,gs,cyclic=False):
    _,q,_=param(p,ells)
    for tup in product(*(list(local_profiles(p,z,g,cyclic)) for z,g in zip(q,gs))):
        D=tuple(t[0] for t in tup);j=sum(map(len,D))
        if j<3:continue
        B=comb(d,2)-comb(j,2)+sum(t[1] for t in tup)
        m=sum(t[2] for t in tup)
        Q=window(p,d,j,any(t[3] for t in tup))
        yield B,Q-m,D,m


def envelope(p,d,ells,gs,cyclic=False):
    """Returns b, residue window, a minimizer. Baseline correction is included."""
    n=p**d;c=comb(d,2);best=(c,0,None,0)
    for B,Q,D,m in profiles(p,d,ells,gs,cyclic):
        k,s=divmod(Q,n)
        b=B-k
        if (b,-s)<(best[0],-best[1]):best=(b,s,D,m)
    return best


def nu_from_envelope(r,n,b,Q):
    return min(r,r-r//n+b-int(bool(Q) and r%n>=n-Q))


def cyclic_choices(p,d,ells,gs):
    opts=list(profiles(p,d,ells,gs,True))
    c=comb(d,2)
    if not opts:return c,0,None,None
    b=min(B for B,Q,D,m in opts)
    if b>c:return c,0,None,None
    opts=[(B,Q,D) for B,Q,D,m in opts if B==b]
    reg=min(opts,key=lambda x:(sum(map(len,x[2])),sum(sum(h[0] for h in D) for D in x[2])))
    top=min(opts,key=lambda x:(-x[1],sum(sum(h[0] for h in D) for D in x[2])))
    return b,top[1],reg[2],top[2]


def exact_coeff(p,d,ells,gs,triv,D,kind):
    f,q,_=param(p,ells)
    heights=tuple(tuple(h[0] for h in Ds) for Ds in D)
    slots,labels=slots_and_params(p,d,heights,kind); labels=list(map(tuple,labels))
    j=len(slots);pair=int(kind=='top' and p==2 and len(set(slots))<j)
    T=[sum(min(g,h) for g in triv[i]) for i,h in slots]
    A=[Fraction(q[i])**(h-t) for (i,h),t in zip(slots,T)]
    total=Fraction(0)
    for mask in range(1<<j):
        idx=[t for t in range(j) if mask>>t&1]; counts=[[] for _ in ells]
        for t in idx:
            i,h=slots[t];counts[i].append(h)
        weight=stab(p,d,len(idx))*prod(f[slots[t][0]] for t in idx)
        for g,hs,z in zip(gs,counts,q):
            vecs=[tuple(z**sum(min(a,h) for a in si)-1 for si in g) for h in hs]
            weight*=weighted_injections(vecs,len(g))
        if not weight:continue
        label_weight=sum(prod(A[t] for t in range(j) if row[t])
                         for row in labels if rank_p((row[t] for t in idx),p,d)==len(idx))
        total+=weight*label_weight
    b=comb(d,2)-comb(j,2)+sum(vp(weighted_injections([tuple(epi(z,si,h) for si in g) for h in Ds],len(g)),p) for z,g,Ds in zip(q,gs,D))
    val=vp(total.numerator,p)-vp(total.denominator,p)
    assert val==b+pair,(p,d,ells,gs,D,kind,val,b,pair)
    return val


def test_examples():
    p=3;d=3;ells=(7,);gs=(((1,),(1,),(1,1)),)
    low=envelope(p,d,ells,gs);up=envelope(p,d,ells,gs,True)
    assert low[:2]==(3,5) and up[:2]==(3,0),(low,up)
    assert (low[0]+1)*p**d-low[1]==103 and (up[0]+1)*p**d==108
    print('noncyclic obstruction:',low,up,'first strict saving interval [103,108]')
    p=2;d=5;ells=(3,7,11);gs=(((1,),(1,2)),((1,),),((1,),))
    low=envelope(p,d,ells,gs);up=envelope(p,d,ells,gs,True)
    assert low[:2]==up[:2]==(8,6)
    print('mixed shapes example:',low,up)
    return low,up


def test_random(trials=180):
    counts=[0,0,0];exact=0;gap=0;both=0;examples=[]
    for _ in range(trials):
        p=rng.choice((2,2,2,3,5));d=rng.randrange(3,6)
        k=rng.randrange(3,d+1);ng=rng.randrange(1,k+1)
        ks=[1]*ng
        for i in range(k-ng):ks[rng.randrange(ng)]+=1
        ells=tuple(rng.sample([l for l in (2,3,5,7,11,13,17,19) if l!=p],ng))
        gs=tuple(tuple(tuple(sorted(rng.randrange(1,4) for u in range(rng.randrange(1,4)))) for i in range(k0)) for k0 in ks)
        triv=tuple(tuple(rng.randrange(1,5) for i in range(rng.randrange(3))) for _ in ks)
        low=envelope(p,d,ells,gs);up=envelope(p,d,ells,gs,True)
        assert (low[0],-low[1])<=(up[0],-up[1])
        if low[:2]==up[:2]:
            exact+=1
            if low[1] and any(len(set(g))>1 and any(len(s)>1 for s in g) for g in gs):
                both+=1
                if len(examples)<3:examples.append((p,d,ells,gs,low[:2]))
        else:gap+=1
        b,Q,reg,top=cyclic_choices(p,d,ells,gs)
        assert (b,Q)==up[:2]
        if b<comb(d,2):exact_coeff(p,d,ells,gs,triv,reg,'regular');counts[0]+=1
        if top is not None:
            exact_coeff(p,d,ells,gs,triv,top,'top')
            pair=p==2 and any(len(set(D))<len(D) for D in top)
            counts[2 if pair else 1]+=1
    print('random bounds exact/gap:',exact,gap,'mixed nonuniform exact:',both,examples)
    print('exact coefficients regular/symmetric/paired:',counts)

if __name__=='__main__':
    test_examples();test_random()
