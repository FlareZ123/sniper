#!/usr/bin/env python3
"""Exact replay of fixed-tail pole bands and the single-block full classification.

The general denominator is checked using the original A29 hook expansion,
not the moment-polynomial reduction. The predicted universal LCM is compared
with the LCM attained by the k explicit compositions (b,1^(k-b)).
"""
from fractions import Fraction as F
from math import comb,factorial,prod
from functools import lru_cache
from check_single_block_agent56 import parts, tail_coeff, principal, direct


def gc(n,r):
    if r<0:return 0
    if n>=0:return comb(n,r) if r<=n else 0
    return (-1)**r*comb(r-n-1,r)


def fall(n,r):return prod(n-i for i in range(r))


def coeff(alpha):
    k=sum(alpha); c=[1]+[0]*k
    for b in alpha:
        for i in range(k,b-1,-1):c[i]-=c[i-b]
    return c


def diffs(v):
    r=[]
    while v:
        r.append(v[0]);v=[b-a for a,b in zip(v,v[1:])]
    return r


@lru_cache(None)
def U_coefs(n,alpha):
    k=sum(alpha);c=coeff(alpha)
    v=[(c[0]+c[1])*gc(n-1,k-1)]
    for i in range(2,k+1):
        v.append(v[-1]+sum(c[b]*gc(i-2,b-2)*gc(n-i,k-b) for b in range(2,k+1)))
    return diffs(v)


def U(n,j,alpha):return sum(c*gc(j-1,r) for r,c in enumerate(U_coefs(n,alpha)))


def moments(rho):
    a=sum(rho);b=tail_coeff(rho);ell=len(rho)
    T=[(-1)**(ell-1)*sum(bj*gc(j,r) for j,bj in enumerate(b)) for r in range(a)]
    assert all(t==0 for t in T[:ell-1]) and all(t>0 for t in T[ell-1:])
    return T


def new_formula(n,alpha,rho,eta):
    k=sum(alpha);ell=len(rho);T=moments(rho);c=coeff(alpha)
    G=sum((-1)**b*cb*gc(n-1,k-b) for b,cb in enumerate(c))
    d=k-1-(eta==(-1)**k)
    V=diffs([U(n,j,alpha)+eta*U(n,n-1-j,alpha) for j in range(k)])
    assert not any(V[d+1:])
    sm=F(0)
    for r in range(d+1):
        for p in range(r,len(T)):
            sm+=F(V[r]*(-1)**(ell-1+p)*T[p]*fall(p,r),prod(n-p+i for i in range(r+1)))
    return F(prod(factorial(b-1) for b in alpha),fall(n,k))*(G+n*sm)


def original_terms(alpha,rho,eta):
    # Polynomial root multiset for each summand in the pinned A29 formula.
    k=sum(alpha);a=sum(rho);b=tail_coeff(rho);c=coeff(alpha)
    P=prod(factorial(d-1) for d in alpha);eps=eta*(-1)**(len(alpha)-1)
    for j in range(a):
        w=P*(-1)**j*b[j]*factorial(j)
        if not w:continue
        for i in range(min(k,j)+1):
            if not c[i]:continue
            for r in range(j-i+1):
                f=F(w*c[i]*(-1)**r*gc(1-i,r),factorial(k-i))
                if f:yield list(range(k,k+r)),list(range(i+r))+list(range(1,j+1)),f
        for i in range(min(k-2,j)+1):
            if not c[i]:continue
            for r in range(j-i+1):
                f=F(eps*w*c[i]*comb(i+r,i),factorial(k-i-2))
                if f:yield list(range(k,k+r)),list(range(i+r+2))+list(range(1,j+1)),f


def old_eval(n,terms):
    return sum(c*F(prod(n-i for i in ns),prod(n-i for i in ds)) for ns,ds,c in terms)


def old_principal(terms,a):
    ans=[]
    for h in range(a+1):
        z=[principal(ns,ds,c,h) for ns,ds,c in terms]
        ans.append(tuple(sum(x) for x in zip(*z)))
    return ans


def exp2(z):return 2 if z[0] else 1 if z[1] else 0


def bands(k,a,ell,eta):
    d=k-1-(eta==(-1)**k);L=max(0,ell-1-d)
    return [min(1 if h in (0,a) else 2,(1<=h<k)+(L<=h<a)) for h in range(a+1)]


def low_residue(k,rho,eta,h):
    # Only for a low pole with no possible double. Derive from the fixed-point
    # expansion; omit the identically zero highest term before evaluating.
    R=k-1;ell=len(rho);m=k-h;delta=eta*(-1)**R;T=moments(rho)
    v=F(0)
    for p,t in enumerate(T):
        if not t:continue
        w=(-1)**(ell-1+p)*t
        z=F(1)
        for r in range(k):
            c=1+delta*(-1)**(R-r)*gc(m,R-r)
            if c:z+=F(c*h*fall(p,r),fall(p-h,r+1))
        v+=w*z
    return (-1)**h*comb(k-1,h)*v


def high_residue(k,rho,eta,h):
    a=sum(rho);ell=len(rho);T=moments(rho);d=k-1-(eta==(-1)**k)
    w=diffs([U(h,h+j,(k,))+eta*U(h,-1-j,(k,)) for j in range(k)])
    assert not any(w[d+1:])
    return F((-1)**(h+ell-1)*factorial(k-1),fall(h,k)*factorial(h-1))*sum(w[r]*factorial(h+r)//factorial(r)*T[h+r] for r in range(d+1) if h+r<a)


def fixedpoint_classification(k,a,eta):
    if k>a:return [1]+[2]*(a-1)+[1]
    z=[int(a==k and eta!=(-1)**k)]
    for h in range(1,k):
        z.append(2 if a<=h+k-1 or (a==h+k and eta!=(-1)**k) else 1)
    for h in range(k,a):
        r=a-1-h
        z.append(int(r<k and ((r==0 and not(k%2 and h==k+1)) or (r>0 and (eta!=(-1)**k or (r<k-1 and h!=k+1))))))
    return z+[0]


def main():
    count=0;lcms=0;single=0;fixed=0
    for k in range(2,7):
        for a in range(1,7):
            for rho in parts(a):
                for eta in [1,-1]:
                    predicted=bands(k,a,len(rho),eta);mx=[0]*(a+1)
                    for b in range(1,k+1):
                        alpha=(b,)+(1,)*(k-b)
                        terms=list(original_terms(alpha,rho,eta))
                        act=old_principal(terms,a);es=list(map(exp2,act))
                        assert all(x<=y for x,y in zip(es,predicted)),(alpha,rho,eta,es,predicted)
                        mx=list(map(max,zip(mx,es)))
                        n=max(a+1,k)+2
                        assert old_eval(n,terms)==new_formula(n,alpha,rho,eta),(n,alpha,rho,eta)
                        count+=1
                        if b==k:
                            for h in range(1,min(k,a)):
                                assert es[h]>=1
                                if predicted[h]==1:
                                    assert act[h][1]==low_residue(k,rho,eta,h),(k,rho,eta,h,act[h])
                                    assert act[h][1]*(-1)**h>0
                            for h in range(k,a):
                                assert act[h][1]==high_residue(k,rho,eta,h),(k,rho,eta,h,act[h],high_residue(k,rho,eta,h))
                            single+=1
                    assert mx==predicted,(k,rho,eta,mx,predicted)
                    lcms+=1
    for k in range(2,13):
        for a in range(1,21):
            for eta in [1,-1]:
                actual=list(map(exp2,direct(k,(1,)*a,eta)))
                assert actual==fixedpoint_classification(k,a,eta),(k,a,eta,actual,fixedpoint_classification(k,a,eta))
                fixed+=1
    print('PASS',count,'literal hook polynomial/Laurent cases;',lcms,'universal LCM cases;',single,'single-block general tail cases;',fixed,'complete fixed-point single-block cases')
if __name__=='__main__':main()
