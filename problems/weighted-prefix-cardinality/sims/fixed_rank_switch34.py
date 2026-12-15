#!/usr/bin/env python3
"""Exact finite replays of the general fixed-rank reset and norm inversion.
Uses only stdlib and the companion A34 rank-three arithmetic helpers.
Synthetic signed histograms exercise overloads but are NOT asserted to be UD.
Per-profile constants in the switch replay are finite-test parameters, not
claims of an absolute norm bound (the latter is analytic).
"""
from collections import Counter
from fractions import Fraction as F
from random import Random
from math import comb
from rank_three_switch34 import (
    P,Q,val,mass,clean,sub,add,interval,expand,pools,floor,ceil,take,
    improve,protect,choose_protected,lowmass,diagonal,source
)
rng=Random(341215)

def integer_reset(lo,S,d,R):
    u=val(d-1)
    assert interval(lo) and max(lo)>=d and min(lo)<=R
    assert 0<S<=mass(lo) and (S/u).denominator==1
    if S>=2:
        res=choose_protected(lo,S)
    else:
        tail=Counter({b:n for b,n in lo.items() if b>=d-1})
        if mass(tail)>=S:
            if S==u and tail[d-1]:
                res=Counter({d-1:1})
            else:
                res=choose_protected(tail,S)
        else:
            r=max(b for b in lo if b<d-1 and mass(Counter({j:n for j,n in lo.items() if j>=b}))>=S)
            hi=Counter({j:n for j,n in lo.items() if j>r})
            H=mass(hi)
            assert H<S and hi[r+1]>=2
            x=ceil((S-H)/val(r)); tau=x*val(r)+H-S
            assert 0<x<=lo[r] and 0<=tau<val(r)
            res=sub(hi,take(hi,tau)); res[r]=x
    assert mass(res)==S and interval(res) and min(res)<=R and max(res)>=d-1
    paid=sub(lo,res)
    for j in range(R,R+d):
        if any(b<=j for b in paid):
            assert lowmass(res,j)>=S*val(R+3)
    return res

def generic(c,W,d,T,keep,discard):
    av=expand(c); lo,hi=pools(av,T)
    H=mass(hi)
    if H>=W:
        paid=take(hi,W)
        return sub(av,paid),paid,F(0),True
    assert lo and interval(lo) and max(lo)>=d
    u=val(max(lo)); h=floor(H/u)*u
    if hi: assert max(lo)==T-1
    paidhi=take(hi,h); paidlo=W-h
    assert (paidlo/u).denominator==1 and paidlo<=mass(lo)
    S=mass(lo)-paidlo
    if keep:
        assert S>=2
        reslo=choose_protected(lo,S)
    else:
        reslo=sub(lo,take(lo,paidlo))
    rem=sub(hi,paidhi)
    assert mass(rem)<u
    res=add(reslo,Counter() if discard else rem)
    paid=add(paidhi,sub(lo,reslo))
    assert mass(paid)==W
    assert mass(res)+mass(paid)+(mass(rem) if discard else 0)==mass(av)
    if reslo:
        assert interval(reslo) and max(reslo)>=d-1
        if rem and not discard: assert max(reslo)==T-1
    return res,paid,mass(rem) if discard else F(0),False

def poly_add_monomial(poly,k,j,n):
    for i in range(j+1): poly[k-j+i]+=n*(-1)**i*comb(j,i)
def stock_poly(g,k,j0=0,j1=None):
    a=Counter()
    for j,n in g.items():
        if j>=j0 and (j1 is None or j<j1):
            poly_add_monomial(a,k,j,n)
    return {i:x for i,x in a.items() if x}
def norm(a): return sum((abs(x)*P**i for i,x in a.items()),F(0))
def coeffs(v,bound,K):
    D=diagonal(v)
    return [sum(D.get(i,0)*comb(s-i+bound-1,bound-1) for i in range(s+1)) for s in range(K+1)]
def high_poly(f,k,d,exception):
    a=Counter()
    if exception:
        if k>=d and f[k-d]: poly_add_monomial(a,k,d,f[k-d])
        for s in range(k-d): poly_add_monomial(a,s+d+1,d+1,f[s])
    else:
        for s in range(k-d+1): poly_add_monomial(a,s+d,d,f[s])
    return {i:x for i,x in a.items() if x}

def analytic_replay(v,d,exception):
    out,delta,e=source(v); K=len(out)-1
    start=d+1 if exception else 0
    f=coeffs(v,d+int(exception),K)
    ch=C=F(0)
    for k,(ds,g,W) in enumerate(out):
        if k<start: continue
        H=stock_poly(g,k,d)
        assert H==high_poly(f,k,d,exception),(d,exception,k,H)
        L=stock_poly(g,k,0,d)
        Dk=diagonal({(j,b):n for (j,b),n in v.items() if j<=k})
        assert Dk==stock_poly(g,k)
        if ds:
            C=max(C,norm(L)/ds)
        else:
            assert not L
        h=abs(sum((n*val(b) for b,n in g.items() if b>=d),F(0)))
        if delta:
            ch=max(ch,h*P**k/delta)
        else:
            assert h==0
        if e is None or k<=e+d-1:
            assert not H and (mass(g)/val(d-1)).denominator==1
    # Uniform triangular inversion with the measured finite-profile norm constant.
    A=[F(0)]*d
    for j in reversed(range(d)):
        A[j]=C*P**j+sum(comb(i,i-j)*A[i] for i in range(j+1,d))
    A=max([F(1)]+A)
    for k,(ds,g,W) in enumerate(out):
        if k>=start:
            assert all(abs(g[j])<=A*ds/P**k for j in range(d))
    return out,delta,e,A,ch,start

def replay(v,d,exception):
    out,delta,e,A,ch,start=analytic_replay(v,d,exception)
    R=d+1 if exception else d-1; T=R+2*d+1
    rho=val(R+3); C=F(4,3)*A
    eta=[min(val(R),rho/C)]
    for i in range(1,d-1): eta.append(min(rho/C,eta[-1]/2))
    theta=min(rho,min(eta)/(d-1))
    Ac=5*ch+1
    if delta:
        c=delta/P**e
        M=max(F(2),2*Ac+1,F(1,4)+8/c)
        L=d+1
        while 2*P**L>c/4: L+=1
    else:
        M=F(2); L=d+1
    stock=Counter({0:1}); disc=F(0); escaped=switched=False
    nneg=nhigh=nreset=0; prevB=[0]*(d-1); prevS=F(1); prevZ=delta
    K=len(out)-1
    for k,(ds,g,W) in enumerate(out[1:],1):
        z=delta/P**k
        B=[max(0,g[j]) for j in range(d-1)]
        av=expand(stock); old=stock.copy()
        S=(ds-disc)/P**k
        assert mass(av)-W==S
        if not escaped:
            paid=take(av,W); stock=sub(av,paid)
            if k>=start and stock and max(stock)>=d-1:
                escaped=True; assert interval(stock) and max(stock)<=R
                switched=bool(delta and ds<=M*delta)
                if not switched:
                    assert all(lowmass(stock,R+i)>=eta[i]*B[i] for i in range(d-1))
                    assert lowmass(stock,R+d-1)>=theta*(mass(stock)-Ac*z)
        elif switched:
            stock,paid,dd,high=generic(old,W,d,T,False,False); assert dd==0
        else:
            lo,hi=pools(av,T); crossing=bool(delta and ds<=M*delta)
            integer=e is None or k<=e+d-1
            if mass(hi)>=W:
                paid=take(hi,W); stock=sub(av,paid); nhigh+=1
            elif integer:
                assert disc==0
                stock=integer_reset(lo,S,d,R) if S else Counter()
                paid=sub(av,stock); nreset+=1
            else:
                do_discard=bool(k>e+L and not crossing)
                stock,paid,dd,high=generic(old,W,d,T,not crossing,do_discard)
                assert not high
                disc+=dd*P**k; nreset+=int(do_discard)
            S=mass(stock)
            if integer and any(g[j]<0 for j in range(d)): nneg+=1
            if not crossing and stock:
                low,hi=pools(stock,T)
                assert interval(low) and min(low)<=R and max(low)>=d-1
                if hi: assert max(low)==T-1
                assert lowmass(stock,R)>=val(R)
                assert all(B[i]<=C*S for i in range(d-1))
                for i in range(1,d-1):
                    assert B[i]<=prevB[i]+prevB[i-1]
                assert S-prevS<=F(sum(prevB),2)+F(5,2)*ch*prevZ
                for j in range(R,R+d):
                    if any(b<=j for b in paid):
                        assert lowmass(stock,j)>=rho*S
                    else:
                        assert lowmass(stock,j)==lowmass(old,j)+lowmass(old,j-1)/2
                assert all(lowmass(stock,R+i)>=eta[i]*B[i] for i in range(d-1))
                assert lowmass(stock,R+d-1)>=theta*(S-Ac*z)
                assert lowmass(stock,R+d-1)*P**k>=theta*ds/4
            switched|=crossing
        assert mass(paid)==W and mass(stock)*P**k==ds-disc
        assert disc<=delta/4
        if v.get((k,k),0): assert paid[k]==1
        prevB=B; prevS=mass(stock); prevZ=z
        if not stock: assert ds==0 and k==K
    return nneg,nhigh,nreset

def synthetic(d,h,overload,complete):
    # All low A-degree series close exactly (complete), or leave a positive
    # top stock at h (incomplete). Pure b^d provides a feasible marker.
    cut=2*overload+3
    assert d>=3 and h>cut+overload+1
    u=[0]*d; v=Counter()
    for s in range(h+1):
        u[0]=int(not complete or s<h)
        if complete and s==h: v[h,0]=1
        for j in range(1,d):
            new=u[j]+u[j-1]
            pay=0
            if j==1 and s==cut: pay=new+overload
            if complete and s==h: pay=new
            assert pay>=0
            if pay: v[s+j,j]+=pay
            u[j]=new-pay
        assert u[d-1]>=0
        if s<h and u[d-1]: v[s+d,d]=u[d-1]
    assert v[d,d]==1
    D=diagonal(v)
    assert (not D) if complete else min(D)==h
    return v

def prefix_profile(d,depth):
    c=Counter({0:1}); v=Counter()
    for k in range(1,depth+1):
        av=expand(c); pay=Counter()
        for b,n in av.items():
            assert b<=d
            m=n if b==d or k==depth else rng.randrange(n+1)
            if m: v[k,b]+=m; pay[b]=m
        c=sub(av,pay)
        if not c: break
    assert not diagonal(v)
    return v

def exceptional(v,d):
    assert v[d,d]==1
    z=v.copy(); z[d,d]-=1
    if not z[d,d]: del z[d,d]
    z[d+1,d]+=1; z[d+1,d+1]+=1
    assert diagonal(v)==diagonal(z)
    return z

def main():
    resets=0
    for d in range(2,8):
        for R in (d-1,d+1):
            T=R+2*d+1
            for _ in range(350):
                a=rng.randrange(R+1); m=rng.randrange(max(a,d-1),T)
                c=Counter({j:rng.randrange(1,15) for j in range(a,m+1)})
                if not a: c[0]=1
                lo,_=pools(expand(c),T)
                units=floor(mass(lo)/val(d-1))
                if units:
                    S=rng.randrange(1,units+1)*val(d-1)
                    integer_reset(lo,S,d,R); resets+=1
    replays=negative=high=rs=0
    def trial(v,d,ex):
        nonlocal replays,negative,high,rs
        a,b,c=replay(v,d,ex)
        replays+=1; negative+=a; high+=b; rs+=c
    for d in range(2,7):
        for _ in range(35):
            v=prefix_profile(d,rng.randrange(d,18))
            trial(v,d,False)
            if v.get((d,d))==1: trial(exceptional(v,d),d,True)
            if len(v)>1:
                w=v.copy(); z=rng.choice(list(w)); w[z]-=1
                if not w[z]: del w[z]
                trial(w,d,False)
        if d>=3:
            for n in (1,3,7):
                for h in (3*n+9,4*n+25):
                    for complete in (False,True):
                        v=synthetic(d,h,n,complete)
                        trial(v,d,False); trial(exceptional(v,d),d,True)
    assert negative>0 and high>0
    print("integer-reset cases",resets,"profile replays",replays,
          "negative integer-regime layers",negative,"high-only layers",high,"resets",rs)
    print("PASS exact general rank resets, signed high identities, triangular norm inversion, exceptional marker and low-mass induction")
if __name__=="__main__": main()
