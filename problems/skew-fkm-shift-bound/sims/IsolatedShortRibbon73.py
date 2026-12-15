"""Exact finite-profile diagnostics for the isolated-short / local-comparability theorem.
Uses the earlier exact cut helpers; this does not enumerate all profiles or prove
the all-m theorem. The analytic proof handles that quantifier.
"""
from UniversalComparableRibbon73 import (F, lam, intervals, endpoints, cube_masks, subsets, adddiff)
from math import comb, factorial, prod
from itertools import accumulate
from collections import defaultdict
from functools import lru_cache

C=[None,F(1,2),F(3,8),F(5,16),F(9,32),F(1,4)]
fac=lru_cache(None)(factorial)

def parameters(a,short):
    m=len(a);assert m>=4
    assert 0 not in short and m-1 not in short
    assert all(0<=i<m and i+1 not in short for i in short)
    assert all(x>=0 for x in a)
    pos=[]
    for i,x in enumerate(a):
        if i in short:pos.append(0)
        elif i and i-1 not in short and max(x,a[i-1])<2*min(x,a[i-1]):
            pos.append(pos[-1]+1)
        else:pos.append(1)
    H=max(8,max(pos));L=max(96*H*H,40*m);B=((m+1)//2)*L
    assert all(100*(x+1)<=L if i in short else x>=L for i,x in enumerate(a))
    return L,B,H,pos

def literal_test(a):
    # Direct weak-map transfer along each row, then the downward edge;
    # independently compare inclusion-exclusion by interval chain counts.
    m=len(a)
    for t in (1,2,3):
        v=[1]*t
        for i,k in enumerate(a):
            for _ in range(k):v=list(accumulate(v))
            if i+1<m:v=list(reversed(list(accumulate(reversed(v)))))
        cut=sum((-1)**(m-1-mask.bit_count())*prod(comb(t+sum(a[i:j]),sum(a[i:j])+j-i) for i,j in intervals(mask,m)) for mask in range(1<<(m-1)))
        assert sum(v)==cut
    print("PASS literal weak-map/cut counts",m,flush=True)

def check_constants():
    assert F(401,400)*F(983,1000)<F(79,80)
    assert F(2,9)*F(101,100)**3<F(79,320)
    assert F(3,100)*(1+F(1,128))<F(1,25)
    assert F(1,25)<F(1,8) and F(1,25)<F(1,6)
    for m in (4,5,8,9,16,154,201,1000,100000):
        for H in {8,max(8,m)}:
            L=max(96*H*H,40*m);B=((m+1)//2)*L;q=m-1
            assert H<=2*m and B<=384*m**3
            # This exponent inequality is the logarithmic conductor comparison.
            assert 19*q+8<20*m<=L//2
    print("PASS new scalar and conductor constants",flush=True)

def label(D,a,B,w,L,H,pos):
    m=len(a);r=D.bit_count();ell=r+1;groups=intervals(D,m)
    sizes=[j-i for i,j in groups];spans=[sum(a[i:j]) for i,j in groups]
    cuts=[1<<(j-1) for i,j in groups[:-1]]
    omega={}; alpha=1+F(1,20*H*H)
    for i in range(ell):
        for j in range(i+1,ell+1):
            pref=list(accumulate(sizes[i:j]));k=pref[-1];s=sum(spans[i:j])
            omega[i,j]=F(factorial(k-1)*L**k,prod(s+h for h in range(1,k+1))*prod(pref[:-1]))*prod(1+F(h,B) for h in pref[:-1])
    omega0=omega[0,ell];omegaf=prod(omega[i,i+1] for i in range(ell))
    assert omega0==w[0]*prod(j for j in range(1,m) if not D>>(j-1)&1)*prod(1+F(j,B) for j in range(1,m) if D>>(j-1)&1)
    for i in range(ell):
        for k in range(i+1,ell):
            for j in range(k+1,ell+1):
                u=sum(sizes[i:k]);v=sum(sizes[k:j])
                assert omega[i,j]<=alpha*lam(u,v)*omega[i,k]*omega[k,j]
    assert omega0<=omegaf
    cubes=defaultdict(F);singles=defaultdict(F)
    for C_sub in range(1,1<<r):
        atoms=intervals(C_sub,ell);Cmask=sum(cuts[j] for j in range(r) if C_sub>>j&1)
        sel=tuple(cuts[j-2] for i,j in atoms if (j-i)%2==0)
        v=prod(omega[i,j] for i,j in atoms);z0=z1=F(1)
        for h,((i,j),(i2,j2)) in enumerate(zip(atoms,atoms[1:]),1):
            edge=F(0);u=sum(sizes[i:j]);vv=sum(sizes[i2:j2]);assert j==i2
            if (j-i)%2 and j2-i2==1:
                edge=omega[i,j2]/(omega[i,j]*omega[j,j2])
                assert edge<=alpha*lam(u,vv)
            cu=C[min(u,5)]-(F(pos[groups[i][0]],20*H*H) if u==1 else 0)
            cv=C[min(vv,5)]-(F(pos[groups[i2][0]],20*H*H) if vv==1 else 0)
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

def certificate(a,short,round_integer=False):
    m=len(a);q=m-1;L0,B,H,pos=parameters(a,short);L=L0;A=sum(a)
    eps=F(1,8*8**q);gamma=eps/2**(q+2)
    assert A>=B
    w={mask:F(L**m,prod(prod(sum(a[i:j])+h for h in range(1,j-i+1)) for i,j in intervals(mask,m))) for mask in range(1<<q)}
    cubes=[defaultdict(F) for _ in range(m)];res=[defaultdict(F) for _ in range(m)];K=0
    for D in range(1,1<<q):
        r=D.bit_count();cc,ss=label(D,a,B,w,L,H,pos)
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
    assert K<=4*m*3**q and K*(2*B)**q<gamma*m**(L0//2)
    if round_integer:
        T=F(factorial(A+m),L**m)
        mus={Cmask:prod(fac(sum(a[i:j])) for i,j in intervals(Cmask,m)) for Cmask in range(1<<q)}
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
    print('PASS isolated-short certificate',m,'K',K,'L',L,'H',H,'short',sorted(short),'ratio',F(max(a),L),flush=True)


if __name__=="__main__":
    check_constants()
    for m in range(4,9):
        L=max(96*max(8,m)**2,40*m)
        certificate([L]*m,set(),round_integer=(m<=5))
        short=set(range(1,m-1,2))
        a=[0 if i in short else L for i in range(m)]
        certificate(a,short,round_integer=(m<=6))
        if m<=6:literal_test(a)
        certificate([L//100-1 if i in short else L*(1+10**i) for i in range(m)],short)
        certificate([L*(1+(i%2)) for i in range(m)],set())
    print("PASS all local-comparability / isolated-short diagnostics",flush=True)
