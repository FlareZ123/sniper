#!/usr/bin/env python3
"""Exact degree-capped universal-tree orders for R=p^b.
All DP states are marked-component skeletons, not an enumeration of trees.
"""
from itertools import product


def ceildiv(a,b):
    return -((-a)//b)


def cost(k,z,rm,rp):
    return max(1,1-z,ceildiv(z-1+rm,k),ceildiv(-(k+1)*z-1+rp,k))


def valuation(z,p):
    if not z:return None
    z=abs(z);i=0
    while z%p==0:z//=p;i+=1
    return i


def exact(p,b,D,verbose=False):
    assert p>=2 and b>=1 and D>=3
    q=p**b;k=D-2;m=b-1;M=(1<<m)-1
    X=ceildiv(q-1,k)
    U=min(3*q-2,q+2*(X+m))
    k=min(k,U-3)  # D<=U-1 is enough for trees of order <=U
    # F[mask][tau]: total signed imbalance -> min smaller-sign count.
    # tau=-1,0,+1 is the root component's external parent stub.
    F=[];G=[None]*(M+1);A=[]
    zs=range(-U//p*p,U+1,p)
    zs=[z for z in zs if abs(z)<=U]
    for mask in range(M+1):
        if mask==0:
            agg={(0,0,0):0}
        else:
            opts={-1:{},1:{}}
            for z in zs:
                i=valuation(z,p)
                if i is None or not 1<=i<=m or not (mask>>(i-1)&1):continue
                sub=mask^(1<<(i-1))
                for sigma in (-1,1):
                    if z in F[sub][-sigma]:opts[sigma][z]=F[sub][-sigma][z]
            G[mask]=opts
            agg={};lo=mask&-mask;block=mask
            while block:
                if block&lo:
                    rest=mask^block
                    for (rm,rp,s),x in A[rest].items():
                        for sigma in (-1,1):
                            nm=rm+(sigma==-1);np=rp+(sigma==1)
                            for z,c in G[block][sigma].items():
                                ss=s+z;xx=x+c
                                if ss+2*xx>U:continue
                                key=(nm,np,ss)
                                if xx<agg.get(key,U+1):agg[key]=xx
                block=(block-1)&mask
        A.append(agg)
        state={-1:{},0:{},1:{}}
        for (rm,rp,s),x in agg.items():
            for z in zs:
                for tau in (-1,0,1):
                    xx=x+cost(k,z-s,rm+(tau==-1),rp+(tau==1))
                    if z+2*xx<=U and xx<state[tau].get(z,U+1):state[tau][z]=xx
        F.append(state)
        if verbose:print('mask',mask,'aggregate',len(agg),'root',len(state[0]))
    x=F[M][0][q]
    y=min(F[I][0][q]+F[M^I][0][q] for I in range(M+1))
    return q+2*x,2*q+2*y


def main():
    cases=0
    for p,b in ((2,1),(2,2),(2,3),(2,4),(2,5),(3,1),(3,2),(3,3),(5,1),(5,2)):
        q=p**b
        for D in (3,4,5,6,7,9,12,20):
            u,v=exact(p,b,D)
            base=q+2*ceildiv(q-1,D-2)
            if D<=6:
                e=int(D==5 and p==2 and b%2==0 or D==6 and (p==2 and b>=2 or p==3 and b%2==0))
                assert (u,v)==(base+2*e,2*base+2*e),(p,b,D,u,v,base,e)
            assert u>=q+2*max(b,ceildiv(q-1,D-2))
            assert v>=2*base and v<=u+base
            cases+=1
    print('PASS',cases,'exact DP comparisons and bounds')
    for p,b,D in ((2,6,9),(2,7,12),(3,4,7),(3,4,9)):
        u,v=exact(p,b,D)
        print('exact',p,b,D,u,v)

if __name__=='__main__':main()
