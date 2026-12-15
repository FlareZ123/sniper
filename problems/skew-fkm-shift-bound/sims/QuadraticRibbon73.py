"""Exact scalar and formal-cut checker for the quadratic minimum-row theorem.
The finite scalar tests plus the analytic proof establish arbitrary m/profiles.
--rows m ... checks exact finite-B cube identities, --round m ... performs
unscaled integer rounding in compressed cut coordinates for moderate profiles.
"""
from UniversalComparableRibbon73 import (F, pu, lam, upper, S, intervals,
    endpoints, cube_masks, subsets, adddiff, weights)
from math import comb, factorial, prod
from itertools import accumulate
from collections import defaultdict
import argparse

INFL=F(401,400)
C=[None,F(1,2),F(3,8),F(5,16),F(9,32),F(1,4)]
def check_scalar():
    assert sum(F(1,factorial(i)) for i in range(10))>F(271828,100000)
    for u in range(1,6):
        for v in range(1,6):
            bound=upper(u,v,5)
            if (u,v)==(1,1):assert bound==F(1,4)
            else:assert bound<=F(983,1000)*C[u]*(1-C[v])
    assert INFL*F(983,1000)<F(79,80)
    assert 2*F(201,200)*pu(1)<F(4,5)
    counts=[0]*10; maxrat=[F(0)]*10
    def walk(n,last,prefix,z0,z1,rho):
        r=n-1
        if r>=2:
            assert z1>0
            R=rho*S(r)/z1
            assert R<F(4,5)
            if r==9:assert R<F(1,39)
            counts[r]+=1;maxrat[r]=max(maxrat[r],R)
        if n==10:return
        for v in (1,2,3):
            z=z1-INFL*upper(last,v,3)*z0
            assert z>0
            walk(n+1,v,prefix+v,z1,z,rho*INFL*upper(prefix,v,3))
    for u in (1,2,3):walk(1,u,u,F(1),F(1),F(1))
    product=F(1);maxprod=F(1)
    for n in range(10,25):
        product*=F(301,25)*INFL*pu(n)
        maxprod=max(maxprod,product);assert product<13
    assert F(301,25)*INFL*pu(25)<1 and sum(counts)==88560
    print('PASS inflated scalar checks',sum(counts),'maxima',[float(x) for x in maxrat[2:]],'tail',float(maxprod))

def constants(m):
    q=m-1;L0=200*m*m;B=m*L0;eps=F(1,5*8**q);gamma=eps/2**(q+2)
    return L0,B,eps,gamma

def label(D,a,B,w):
    m=len(a);r=D.bit_count();ell=r+1;groups=intervals(D,m)
    sizes=[j-i for i,j in groups];spans=[sum(a[i:j]) for i,j in groups]
    cuts=[1<<(j-1) for i,j in groups[:-1]]
    omega={};L=min(a)
    for i in range(ell):
        for j in range(i+1,ell+1):
            pref=list(accumulate(sizes[i:j]));k=pref[-1];s=sum(spans[i:j])
            omega[i,j]=F(factorial(k-1)*L**k,prod(s+h for h in range(1,k+1))*prod(pref[:-1]))*prod(1+F(h,B) for h in pref[:-1])
    omega0=omega[0,ell];omegaf=prod(omega[i,i+1] for i in range(ell))
    assert omega0==w[0]*prod(j for j in range(1,m) if not D>>(j-1)&1)*prod(1+F(j,B) for j in range(1,m) if D>>(j-1)&1)
    cubes=defaultdict(F);singles=defaultdict(F)
    for C_sub in range(1,1<<r):
        atoms=intervals(C_sub,ell);Cmask=sum(cuts[j] for j in range(r) if C_sub>>j&1)
        sel=tuple(cuts[j-2] for i,j in atoms if (j-i)%2==0)
        v=prod(omega[i,j] for i,j in atoms);z0=z1=F(1)
        for h,((i,j),(i2,j2)) in enumerate(zip(atoms,atoms[1:]),1):
            edge=F(0);u=sum(sizes[i:j]);vv=sum(sizes[i2:j2]);assert j==i2
            if (j-i)%2 and j2-i2==1:
                edge=omega[i,j2]/(omega[i,j]*omega[j,j2])
                assert edge<=(1+F(1,50*m*m))*lam(u,vv)
            cu=C[min(u,5)]-(F(h,20*m*m) if u==1 else 0)
            cv=C[min(vv,5)]-(F(h+1,20*m*m) if vv==1 else 0)
            assert edge<=cu*(1-cv)
            z0,z1=z1,z1-edge*z0
            assert z1>=cv*z0>0
        v*=z1
        if ell%2==0 and atoms==[(0,ell-1),(ell-1,ell)]:v+=omega0
        if sel:cubes[Cmask,sel]+=v
        else:singles[Cmask]+=v
    for Cmask in subsets(D):
        if Cmask.bit_count()%2:
            debt=w[0]*2**Cmask.bit_count()*prod(j for j in range(1,m) if not D>>(j-1)&1)*prod(1-F(j,B) for j in range(1,m) if (D^Cmask)>>(j-1)&1)
            assert debt<=omega0*2**Cmask.bit_count()
            adddiff(cubes,Cmask,D,debt);singles[D]-=debt
    assert singles[D]>omegaf*F(1,5*4**r)
    reserve=singles[D];singles[D]=F(0);share=reserve/(2**r-1)
    for Cmask in subsets(D):
        if Cmask:
            singles[Cmask]+=share;adddiff(cubes,Cmask,D,share)
    return cubes,singles

def certificate(a,round_integer=False):
    m=len(a);q=m-1;L0,B,eps,gamma=constants(m);L=min(a);A=sum(a)
    assert L>=L0;w=weights(a,actual=True)
    cubes=[defaultdict(F) for _ in range(m)];res=[defaultdict(F) for _ in range(m)];K=0
    for D in range(1,1<<q):
        r=D.bit_count();cc,ss=label(D,a,B,w)
        for k,v in cc.items():cubes[r][k]+=v
        for Cmask,v in ss.items():res[r][Cmask]+=v
    for r in range(1,m):
        v={Cmask:w[Cmask]*endpoints(Cmask,m,B)[0][r]-w[0]*endpoints(Cmask,m,B)[1][r]
           for Cmask in range(1,1<<q) if Cmask.bit_count()<=r}
        for (Cmask,sel),z in cubes[r].items():
            assert z>=0 and Cmask and sel and (Cmask|sum(sel)).bit_count()<=r
            blocks=[((1<<(j-i-1))-1)<<i for i,j in intervals(Cmask,m)]
            ids=[next(i for i,b in enumerate(blocks) if d&~b==0) for d in sel]
            assert len(set(ids))==len(ids)
            for D,s in cube_masks(Cmask,sel):v[D]-=s*z
        assert v==res[r]
        for Cmask,z in v.items():
            assert z>eps*abs(w[Cmask]*endpoints(Cmask,m,B)[0][r])
            cost=gamma*w[Cmask]*sum(comb(q-s,r-s)*F(B-1,B)**(r-s) for s in range(Cmask.bit_count(),r+1))
            res[r][Cmask]-=cost;assert res[r][Cmask]>0
        K+=len(cubes[r])+len(v)
    assert K<=4*m*3**q and K*(2*B)**q<gamma*2**L0
    if round_integer:
        T=F(factorial(A+m),L**m)
        mus={Cmask:prod(factorial(sum(a[i:j])) for i,j in intervals(Cmask,m)) for Cmask in range(1<<q)}
        # Original exact residual in the integral U_C H_(s,1) coordinates.
        residual={Cmask:[int(x) for x in [T/mus[Cmask]*(w[Cmask]*p-w[0]*d) for p,d in zip(*endpoints(Cmask,m,1))]] for Cmask in range(1,1<<q)}
        # Assert integrality rather than relying on truncation.
        for Cmask,coords in residual.items():
            assert [F(x) for x in coords]==[T/mus[Cmask]*(w[Cmask]*p-w[0]*d) for p,d in zip(*endpoints(Cmask,m,1))]
        records=0
        def subtract(Cmask,sel,z,r):
            nonlocal records
            mult=(T*z/(mus[Cmask]*B**(q-r))).__floor__()
            assert mult>=0
            if not mult:return
            records+=1
            for D,sign in cube_masks(Cmask,sel):
                assert mus[Cmask]%mus[D]==0
                for s in range(r,q+1):
                    residual[D][s]-=mult*sign*(mus[Cmask]//mus[D])*comb(q-r,s-r)*B**(q-s)*(-(B-1))**(s-r)
        for r in range(1,m):
            for (Cmask,sel),z in cubes[r].items():subtract(Cmask,sel,z,r)
            for Cmask,z in res[r].items():subtract(Cmask,(),z,r)
        assert all(min(xs)>=0 and not any(xs[:Cmask.bit_count()]) for Cmask,xs in residual.items())
        print('PASS actual unscaled compressed integer residual',m,'records',records,'A',A)
    print('PASS exact quadratic certificate',m,'K',K,'L',L,'ratio',F(max(a),L),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--rows',nargs='*',type=int,default=[]);ap.add_argument('--round',nargs='*',type=int,default=[]);args=ap.parse_args()
    check_scalar()
    for m in args.rows:
        L=constants(m)[0];certificate([L]*m);certificate([L*(1+10**i) for i in range(m-1)]+[L])
    for m in args.round:
        L=constants(m)[0];certificate([L+i for i in range(m)],round_integer=True)
