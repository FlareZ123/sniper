"""Exact diagnostics for short endpoints and isolated short interior rows.
Imports the previous checker only for literal weak-map evaluations and helpers.
The endpoint debt elimination and restricted matching are checked anew.
"""
from IsolatedShortRibbon73 import (F, lam, intervals, endpoints, cube_masks, subsets, adddiff, C, fac, literal_test)
from math import comb, factorial, prod
from itertools import accumulate
from collections import defaultdict

def parameters(a,short):
    m=len(a);assert m>=4
    assert all(0<=i<m and i+1 not in short for i in short)
    assert all(x>=0 for x in a)
    pos=[]
    for i,x in enumerate(a):
        if i in short:pos.append(0)
        elif i and i-1 not in short and max(x,a[i-1])<2*min(x,a[i-1]):
            pos.append(pos[-1]+1)
        else:pos.append(1)
    H=max(8,max(pos));L=max(96*H*H,60*m);B=(m//2)*L
    assert all((1000 if i in (0,m-1) else 100)*(x+1)<=L if i in short else x>=L for i,x in enumerate(a))
    return L,B,H,pos

def good(mask,E):return bool(mask&~E)

def local_indices(mask,m):
    return {1<<k:k-i+1 for i,j in intervals(mask,m) for k in range(i,j-1)}

def mul(P,Q):
    R=[F(0)]*(len(P)+len(Q)-1)
    for i,p in enumerate(P):
        for j,q in enumerate(Q):R[i+j]+=p*q
    return R

def debt_coords(cb,S,m,B):
    Cmask=cb|S;P=[F(2**S.bit_count())]
    for bit,j in local_indices(cb,m).items():
        if not Cmask&bit:P=mul(P,[F(j),1-F(j,B)])
    return [F(0)]*Cmask.bit_count()+P

def expected(Cmask,m,B,w,E):
    p=[w[Cmask]*x for x in endpoints(Cmask,m,B)[0]]
    for cb in subsets(E&Cmask):
        S=Cmask^cb
        if S.bit_count()%2:
            p=[a-w[cb]*b for a,b in zip(p,debt_coords(cb,S,m,B))]
    return p

def check_bad(w,m,E):
    # Every incoming bad-mask debt is a single endpoint split. Check exact
    # cost (left endpoint needs q-|C|+1 copies; right endpoint one).
    q=m-1
    for cb in subsets(E):
        cost=sum(2*w[cb^bit]*(q-cb.bit_count()+1 if bit==1 else 1)
                 for bit in (1,1<<(q-1)) if cb&bit)
        assert cost<=w[cb]
        # Independently check all signed subset expansions in ordinary y.
        p=[F(1)]
        for j in local_indices(cb,m).values():p=mul(p,[F(j),-1])
        p=[F(0)]*cb.bit_count()+p
        z=[F(0)]*m
        for S in subsets(((1<<q)-1)^cb):
            P=[F(2**S.bit_count())]
            for bit,j in local_indices(cb,m).items():
                if not S&bit:P=mul(P,[F(j),1])
            P=[F(0)]*(cb|S).bit_count()+P
            z=[a+(-1)**S.bit_count()*b for a,b in zip(z,P)]
        assert p==z

def check_constants():
    d=F(1,250)
    assert F(3,1000)*(1+F(1,128))<d
    assert F(4,5)*(1+F(7,2)*d)**2<F(9,10)*(1-4*d)**2
    for g in range(1,30):
        S=lambda k:(3**k-(-1)**k)//2
        assert S(g+1)<=F(7,2)*S(g)
    for m in (4,5,7,8,9,16,154,201,1000,100000):
        assert (m//2)**3>=m and 19*(m-1)+11<20*m
    print("PASS endpoint debt and conductor scalars",flush=True)

def label(D,a,B,w,L,H,pos,E):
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
        if not good(Cmask,E):continue
        sel=tuple(cuts[j-2] for i,j in atoms if (j-i)%2==0)
        v=prod(omega[i,j] for i,j in atoms);z0=z1=F(1)
        for h,((i,j),(i2,j2)) in enumerate(zip(atoms,atoms[1:]),1):
            edge=F(0);u=sum(sizes[i:j]);vv=sum(sizes[i2:j2]);assert j==i2
            if (j-i)%2 and j2-i2==1 and not (good(Cmask,E) and (Cmask&~E).bit_count()==1 and cuts[j-1]&~E):
                edge=omega[i,j2]/(omega[i,j]*omega[j,j2])
                assert edge<=alpha*lam(u,vv)
            cu=C[min(u,5)]-(F(pos[groups[i][0]],20*H*H) if u==1 else 0)
            cv=C[min(vv,5)]-(F(pos[groups[i2][0]],20*H*H) if vv==1 else 0)
            assert edge<=cu*(1-cv)
            z0,z1=z1,z1-edge*z0
            assert z1>=cv*z0>0
        v*=z1
        if sel:cubes[Cmask,sel]+=v
        else:singles[Cmask]+=v
    for cb in subsets(D&E):
        idx=local_indices(cb,m)
        for S in subsets(D^cb):
            Cmask=cb|S
            if S.bit_count()%2 and good(Cmask,E):
                debt=w[cb]*2**S.bit_count()*prod(v for bit,v in idx.items() if not D&bit)*prod(1-F(v,B) for bit,v in idx.items() if D&bit and not Cmask&bit)
                adddiff(cubes,Cmask,D,debt);singles[D]-=debt
    assert singles[D]>omegaf*F(1,10*4**r)
    reserve=singles[D];singles[D]=F(0)
    goodsubs=[s for s in subsets(D) if good(s,E)]
    share=reserve/len(goodsubs)
    for Cmask in goodsubs:
        singles[Cmask]+=share;adddiff(cubes,Cmask,D,share)
    return cubes,singles

def certificate(a,short,round_integer=False):
    m=len(a);q=m-1;L0,B,H,pos=parameters(a,short);L=L0;A=sum(a)
    E=(1 if 0 in short else 0)|((1<<(q-1)) if m-1 in short else 0)
    eps=F(1,16*8**q);gamma=eps/2**(q+2)
    assert A>=B
    w={mask:F(L**m,prod(prod(sum(a[i:j])+h for h in range(1,j-i+1)) for i,j in intervals(mask,m))) for mask in range(1<<q)}
    check_bad(w,m,E)
    cubes=[defaultdict(F) for _ in range(m)];res=[defaultdict(F) for _ in range(m)];K=0
    for D in range(1,1<<q):
        if not good(D,E):continue
        r=D.bit_count();cc,ss=label(D,a,B,w,L,H,pos,E)
        for k,v in cc.items():cubes[r][k]+=v
        for Cmask,v in ss.items():res[r][Cmask]+=v
    for r in range(1,m):
        v={Cmask:expected(Cmask,m,B,w,E)[r]
           for Cmask in range(1,1<<q) if good(Cmask,E) and Cmask.bit_count()<=r}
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
    assert K<=16*m*3**q and K*(2*B)**q<gamma*m**(L0//3)
    if round_integer:
        T=F(factorial(A+m),L**m)
        mus={Cmask:prod(fac(sum(a[i:j])) for i,j in intervals(Cmask,m)) for Cmask in range(1<<q)}
        # Original exact residual in the integral U_C H_(s,1) coordinates.
        rational={Cmask:[T/mus[Cmask]*x for x in expected(Cmask,m,1,w,E)] for Cmask in range(1,1<<q) if good(Cmask,E)}
        assert all(x.denominator==1 for xs in rational.values() for x in xs)
        residual={Cmask:list(map(int,xs)) for Cmask,xs in rational.items()}
        for cb in subsets(E):
            for bit in (1,1<<(q-1)):
                if cb&bit:
                    cp=cb^bit
                    assert (2*T*w[cp]/mus[cb]).denominator==1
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
    print('PASS endpoint-short certificate',m,'K',K,'L',L,'H',H,'short',sorted(short),'ratio',F(max(a),L),flush=True)



if __name__=="__main__":
    check_constants()
    for m in range(4,9):
        L=max(96*max(8,m)**2,60*m)
        left=set(range(0,m-1,2))
        both=(left-{m-2})|{m-1}
        right={m-1-i for i in left}
        for short in (left,right,both):
            a=[0 if i in short else L for i in range(m)]
            certificate(a,short,round_integer=(m<=5))
            if m<=5:literal_test(a)
            a=[(L//(1000 if i in (0,m-1) else 100)-1) if i in short else L*(1+10**i) for i in range(m)]
            certificate(a,short)
        if m<=6:
            a=[(L//(1000 if i in (0,m-1) else 100)-1) if i in both else L for i in range(m)]
            certificate(a,both,round_integer=True)
    print("PASS all short-endpoint exact diagnostics",flush=True)
