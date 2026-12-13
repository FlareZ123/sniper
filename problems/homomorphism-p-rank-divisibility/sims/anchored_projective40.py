#!/usr/bin/env python3
"""Finite diagnostics for anchored projective interpolation.
Checks literal cyclic-chain counts, projective incidence identities, and
CRT correction for artificial weighted quotient-state profiles (including
nonunits).  The unbounded graph/group realization proof is analytic.
"""
from itertools import product
from math import gcd
from random import Random
from collections import Counter


def projective(p,d):
    return [tuple([0]*i+[1]+list(z)) for i in range(d)
            for z in product(range(p),repeat=d-i-1)]


def dot(x,y,p):
    return sum(a*b for a,b in zip(x,y))%p


def incidence(p,d):
    pts=projective(p,d); hyp=pts
    if d==1:
        return 2
    k=(p**(d-1)-1)//(p-1); lam=(p**(d-2)-1)//(p-1)
    hit=[{i for i,v in enumerate(pts) if dot(L,v,p)==0} for L in hyp]
    zero_num=len(hyp)-k
    assert zero_num==p**(d-1)
    for i in range(len(pts)):
        assert sum(i in row for row in hit)==k
    for i in range(len(pts)):
        for j in range(len(pts)):
            n=sum(i in row and j in row for row in hit)
            assert n-lam==(p**(d-2) if i==j else 0)
    return len(pts)**2+len(pts)+1


def chain(p,s,bs):
    n=0
    for k in range(1,s+1):
        c=0
        for vals in product(range(p),repeat=k+sum(bs[:k])):
            t=sum(vals[:k])%p
            x=vals[k+sum(bs[:k-1]):]
            if any(a*(t-a)%p for a in x): continue
            if any(a*(t-b)%p for a,b in zip(x,x[1:])): continue
            c+=1
        expected=p**(k-1+sum(bs[:k-1]))*(1+(bs[k-1]+1)*(p-1))
        assert c==expected,(p,s,bs,k,c,expected)
        n+=p**(k+sum(bs[:k]))
    return n


def subgroup(p,q):
    b=[1]; x=p%q
    while x!=1:
        b.append(x);x=x*p%q
    return b


def correction(p,s,ell,a,d,rng):
    q=ell**a; pts=projective(p,d); h=len(pts)
    anchors=[tuple(int(i==j) for i in range(d)) for j in range(s)]
    ax=[pts.index(v) for v in anchors]
    heights=[i+1 for i in range(s)]+[1]*(d-s)
    top=[max(heights[i] for i,x in enumerate(v) if x) for v in pts]
    cyc=[tuple([p%q]*k+[1]*(s-k)) for k in range(s+1)]
    cyc_cluster={tuple(x%ell for x in z):k for k,z in enumerate(cyc)}
    coeff=[[rng.randrange(q) for _ in range(s+1)] for _ in pts]
    zero=[rng.randrange(q) for _ in range(s)]
    def contributions(z):
        c0=(1+sum(a*(x-1) for a,x in zip(zero,z)))%q
        terms=[]
        for i,v in enumerate(pts):
            value=z[top[i]-1]-1
            if i not in ax:
                value*=coeff[i][0]+sum(c*(x-1) for c,x in zip(coeff[i][1:],z))
            terms.append(value%q)
        return c0,terms
    # F-P vanishes on all exact cyclic tuples; can be nonzero in their
    # residue clusters at higher prime-power precision.
    def diff(z):
        ans=1
        for k,cy in enumerate(cyc):
            # one linear form vanishing at the exact tuple, chosen
            # deterministically and differently at the various tuples.
            i=k%s
            ans=ans*(z[i]-cy[i])%q
        return ans
    grid=list(product(subgroup(p,q),repeat=s))
    n=Counter()
    for z in grid:
        z0,terms=contributions(z); P=(z0+sum(terms))%q
        F=(P+diff(z))%q
        cluster=tuple(x%ell for x in z)
        if p%ell==1:
            assert gcd(P,q)==1
            result=P*(F*pow(P,-1,q))%q
            n['compatible']+=1
        elif cluster in cyc_cluster:
            k=cyc_cluster[cluster]
            if k==0:
                W=(1+(F-P)*pow(z0,-1,q))%q
                assert W%ell==1
                result=(z0*W+sum(terms))%q
                n['zero_cluster']+=1
            else:
                c=terms[ax[0]]
                assert c==(z[0]-1)%q and gcd(c,q)==1
                W=(1+(F-P)*pow(c,-1,q))%q
                assert W%ell==1
                result=(P+c*(W-1))%q
                n['cyclic_cluster']+=1
                if F%ell==0: n['nonunit_cyclic_target']+=1
            if z in cyc: assert W==1
        else:
            k=next(i for i,v in enumerate(z) if v%ell!=1)
            v=anchors[k]; selected=ax[k]
            # literal detector construction: each other point is killed
            # by a hyperplane not containing v, and zero is killed too.
            det=[L for L in pts if dot(L,v,p)!=0]
            assert det
            for i,u in enumerate(pts):
                if i!=selected: assert any(dot(L,u,p)==0 for L in det)
                else: assert all(dot(L,u,p)!=0 for L in det)
            surviving=terms[selected]
            assert surviving==(z[k]-1)%q and gcd(surviving,q)==1
            result=surviving*(F*pow(surviving,-1,q))%q
            n['other_clusters']+=1
        assert result==F,(p,s,q,z,P,F,result)
        if z0%ell==0: n['nonunit_zero_weight']+=1
        n['states']+=1
    return n


def main():
    incid=sum(incidence(p,d) for p,d in [(3,1),(3,2),(3,3),(3,4),(3,5),(5,2),(5,3),(5,4),(7,3)])
    print('projective incidence identities',incid,flush=True)
    cyc=sum(chain(p,s,bs) for p,s,bs in [(3,1,[0]),(3,1,[4]),(3,2,[2,1]),(3,3,[1,1,1]),(5,2,[1,2]),(7,1,[3])])
    print('literal cyclic row assignments',cyc,flush=True)
    rng=Random(4013); counts=Counter()
    for p,s,ell,a,d in [(3,1,2,5,3),(3,2,5,2,3),(3,2,7,2,3),
                         (3,3,5,1,3),(5,2,2,4,3),(5,2,3,3,3),(5,2,7,2,3),
                         (7,2,3,3,3),(7,2,5,2,3),(7,2,2,4,3)]:
        ans=correction(p,s,ell,a,d,rng)
        print('correction',p,s,ell,a,d,dict(ans),flush=True);counts+=ans
    print('PASS',dict(counts),flush=True)

if __name__=='__main__': main()
