#!/usr/bin/env python3
"""Exact diagnostics for high-primary-mass singleton exclusion.
All unbounded inequalities and character reductions are analytic.
"""
from math import comb


def prime_triangle(p,r,t,e):
    P=sum((t-i*e)%p<=r-i for i in range(1,r+1))
    W=sum((t-i*e)%p<=p+r-i for i in range(r+1,p))
    return P,W


def prime_geometry():
    count=0
    for p in (5,7,11,13,17,19,23,29,31):
        for r in range(p):
            for t in range(p):
                PW=[prime_triangle(p,r,t,e) for e in range(p)]
                for z in (p,p+1,2*p,80*p*p):
                    vals=[z*P-W for P,W in PW]
                    diameter=max(vals)-min(vals)
                    assert (diameter==0)==(r==p-1 and t==(p-1)//2)
                    assert diameter==0 or diameter>=1
                    count+=1
    return count


def digit_geometry():
    interior=outer=0
    for p in (3,5,7,11,13,17,19):
        for h in (p,p*p):
            if p>=17 and h>p: continue
            q=p*h
            Cs=list(range(1,2*p,2))
            for c in range(1,p):
                r=c*h-1
                for ell in range(p):
                    t=ell*h+(h-1)//2
                    pairs=[]
                    for C in Cs:
                        E=(C*h+1)//2
                        P=sum((t-i*E)%q<=r-i for i in range(1,r+1) if i%p)
                        W=sum((t-i*E)%q<=q+r-i for i in range(r+1,q) if i%p)
                        pairs.append((P,W))
                    assert len({P+W for P,W in pairs})==1
                    z=pairs[Cs.index(p)][0]
                    L=sum(min(d,2*c-d) for d in range(1,2*c) if d%p==(2*ell+1)%p)
                    observed=p*z-sum(P for P,W in pairs)
                    assert 2*p*observed==(p-1)*h*(p*L-c*c)
                    assert observed!=0
                    assert any(2*p*abs(P-z)>=h for P,W in pairs)
                    interior+=1
            for ell in range(p):
                t=ell*h+(h-1)//2
                P=lambda e:sum((t-i*e)%q<=q-1-i for i in range(1,q) if i%p)
                assert P(0)-P(h)==h*((p-1)//2-ell)
                outer+=1
    return interior,outer


def margin_diagnostics():
    tests=0
    for p in (5,7,11,13,17,19,23,31,101,1009):
        for m in (80*p*p+1,100*p*p+1,256*p*p+1):
            assert (m-3)*(m-4)*9>400*p*p*m
            assert m*m>72*p*p*(m+6)
            assert m**3>1344*p*p*(m+14)
            assert (m-2)>13*(p*(p-1)+1)
            for l in range(4,14):
                R=m-3-m//3; T=l-1-l//3
                assert min(T,R-T)>=(2 if l<6 else 3)
                if l<6: assert 6*comb(R,2)>m*m
                else: assert 48*comb(R,3)>m**3
                tests+=1
    for p in (3,5,7,13,31,101,1009):
        for m in (80*p*p+1,100*p*p+1):
            for s in range(2,15):
                R=m-2-m//3; T=s-s//3
                c=2 if s<=3 else (3 if s<=7 else 6)
                assert min(T,R-T)>=c
                # The small quotient uses the linear-in-s tail bound.
                if s<=7: assert comb(R,c)>4*p*p*(s+1)*m
                else: assert comb(R,c)>4*p*p*m*m
                tests+=1
    return tests


def boundary_checks():
    # The only two-prime truncation remainder has d_p,d_q bounded by
    # twice the opposite prime. Enumerate small abstract residues, not group types.
    primes=(3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97)
    count=0
    for p in primes:
        for q in primes:
            if not p<q<2*p: continue
            for k in range(3*q+1,2*q*q):
                dp=p; dq=q
                while dp*p<=k//2: dp*=p
                while dq*q<=k//2: dq*=q
                if dp>2*q or dq>2*p or (k+1)%(dp*dq): continue
                if p>=5:
                    assert dp==p and dq==q and k+1==p*q
                    h=p; Q=p*p; c=(k+1)//h-p
                    assert 1<=c<p and k//Q==1
                    # All higher supporting f,d cohorts in the q=p^2 lift.
                    pairs=[]
                    f=1
                    while f<=k:
                        d=1
                        while f*d<=k:
                            if f*d>1: pairs.append((f,d))
                            d*=q
                        f*=p
                    assert set(pairs)=={(p,1),(p*p,1),(1,q)}
                    J=sum(f*(k//(f*d))*(1 if d==1 else d+d//q) for f,d in pairs)
                    assert J<5*p*p
                else:
                    assert (p,q,k,dp,dq)==(3,5,44,9,5)
                    assert 44//27==1 and (45//9)-3==2
                    assert 6*53<3*(2000-1)//2
                count+=1
    return count


if __name__=='__main__':
    print('prime coefficient diameters',prime_geometry())
    print('digit interior/outer',digit_geometry())
    print('margin diagnostics',margin_diagnostics())
    print('two-prime boundary profiles',boundary_checks())
    print('PASS')
