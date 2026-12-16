"""Exact diagnostics for A30 all-odd alignment and split-primary target collapse."""
from math import comb, gcd, isqrt
from fractions import Fraction
from itertools import product


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def prime_geometry():
    checks = 0
    for p in (3, 5, 7, 11, 13, 17, 19, 23, 31, 43):
        for r in range(p):
            for T in range(p):
                P = [sum((T-i*e) % p <= r-i for i in range(1, r+1)) for e in range(p)]
                W = [sum((T-i*e) % p <= p+r-i for i in range(r+1, p)) for e in range(p)]
                if (2*T-r) % p == 0:
                    assert P[(p+1)//2] == (r+1)//2
                for z in (Fraction(1), Fraction(7, 5), Fraction(3), Fraction(8)):
                    v = [z*a-b for a,b in zip(P,W)]
                    if (r,T) == (p-1,(p-1)//2):
                        assert max(v) == min(v)
                    else:
                        assert max(v)-min(v) >= 1
                    checks += 1
    return checks


def margins():
    checks = [0,0]
    for p in (3,5,7,11,17,31,53,101,251):
        m0 = 16*p+1
        for m in (m0,m0+2,m0+10,2*m0+1,3*m0):
            for s in sorted({3,4,5,6,7,8,9,10,13,17,(m-1)//2}):
                if not 3 <= s <= (m-1)//2:
                    continue
                k=min(p*(s+1)-1,(m*p-3)//2)
                B=C(m-2,s-1)
                if s==3:
                    # B > 4pm/3 + 7k sqrt(m), squared with exact integers.
                    assert 3*B>4*p*m
                    assert (3*B-4*p*m)**2>441*k*k*m
                else:
                    U=C(m//3,s//3)
                    assert B*B>49*k*k*m*U*U
                checks[0]+=1
        m=1
        while m**3 < 1600*p**4:
            m+=1
        m|=1
        for M in (m,m+2,m+10,2*m+1,3*m):
            for s in sorted({2,3,4,5,6,7,8,9,10,13,17,(M-1)//2}):
                if not 2 <= s <= (M-1)//2:
                    continue
                A=C(M-2,s); U=C(M//3,s//3)
                assert A*A>9*p**4*(s+1)**2*M*U*U
                checks[1]+=1
    return checks


def terminal():
    P=[]
    for t in (4,13,22):
        a=[sum(i%3!=0 and (t-i*e)%27<=17-i for i in range(1,18)) for e in (5,14,23)]
        W=[sum(i%3!=0 and (t-i*e)%27<=44-i for i in range(18,27)) for e in (5,14,23)]
        assert len(set(x+y for x,y in zip(a,W)))==1
        P.append(a)
    assert P==[[4,3,5],[5,3,4],[3,6,3]]
    bounds=[]
    for f,d in ((1,5),(1,25),(3,1),(3,5),(9,1),(27,1)):
        M=1 if d==1 else d+d//5
        bounds.append(f*M*sum(v%3!=0 and f*d*v<=44 for v in range(1,27)))
    assert bounds==[36,30,30,36,27,27] and sum(bounds)==186
    return bounds


def raw_coefficient(n,Q,k,i):
    if i>k: return 0
    return sum((-1)**l*C(n//Q-1,l)*(k-i-Q*l+1) for l in range((k-i)//Q+1))


def hinge_diagnostics():
    checks=0;stationary=0; targets=0
    for p,A,D in product((3,5,7,11),(1,2,3),(3,5,7,9,15,21,25,35)):
        if gcd(p,D)!=1: continue
        E=p**A;n=E*D
        for j in range(1,A+1):
            q=p**j;h=q//p;m=n//q
            # Exact aligned sizes, sample endpoints as well as a broad range.
            ks=sorted({D*l-1 for l in range(1,min(31,E//2+1))}|{D*(E//2)-1,D*max(1,E//3)-1})
            for k in ks:
                if not 2<=k<=(n-3)//2: continue
                s,r=divmod(k,q);w=r+1
                a=C(m-2,s);b=C(m-2,s-1);c=C(m-3,s-1)
                H=[]
                for rho in range(1,p):
                    total=0
                    for v in range(rho,q,p):
                        want=a*max(w-v,0)+b*max(v-w,0)-q*c
                        got=(-1)**s*raw_coefficient(n,q,k,v)
                        assert want==got,(p,A,D,j,k,v,want,got)
                        total+=want;checks+=1
                    H.append(total)
                L,a0=divmod(w-1,p);a0+=1
                for rho in range(1,p-1):
                    expected=-(L+(rho<a0))*a+(h-L-(rho<a0))*b
                    assert H[rho]-H[rho-1]==expected
                assert any(H), (p,A,D,j,k,H)
                if len(set(H))==1:
                    J=L if a0==1 else L+1
                    assert a0 in (1,p-1,p) and J*(m-1)==h*s
                    assert j==A and a0==p
                    assert 2*(D-1)*H[0]==-p*h*h*c*D<0
                    stationary+=1
                # Nonzero primary targets of valuation j-1 all have exactly
                # these pure-order-q fiber coefficients; higher roots miss fiber.
                targets+=p-1
    return checks,stationary,targets


def field_root(n):
    l=2
    while True:
        P=l*n+1
        if prime(P):
            for x in range(2,P):
                z=pow(x,l,P)
                if z!=1 and all(pow(z,n//d,P)!=1 for d in range(2,n+1) if n%d==0 and prime(d)):
                    return P,z
        l+=1


def raw_moment(E,D,k,z,t,gamma,alpha,P,root):
    """Independent full-product character formula in a prime field."""
    n=E*D; ze=pow(root,D,P);zd=pow(root,E,P)
    ans=0
    for a in range(E):
        for b in range(D):
            Q=(E//gcd(a,E))*(D//gcd(b,D))
            for L in range(k//Q+1):
                for i in range(1,k-L*Q+1):
                    if (a*i+gamma)%E or (b*i+alpha)%D: continue
                    phase=pow(ze,(-a*z)%E,P)*pow(zd,(-b*t)%D,P)%P
                    width=k-L*Q-i+1
                    series=sum(pow(zd,b*j%D,P) for j in range(width))%P
                    ans=(ans+(-1)**L*C(n//Q,L)*phase*series)%P
    return ans


def field_diagnostics():
    checks=0
    for E,D in ((3,5),(5,9),(9,5),(9,7),(25,3),(25,7),(27,5),(7,15)):
        n=E*D;P,root=field_root(n);ze=pow(root,D,P);zd=pow(root,E,P)
        for k in (D-1,2*D-1,min(3,E//2)*D-1):
            if not 2<=k<=(n-3)//2:continue
            for z,t in ((0,0),(1,1),(E//(3 if E%3==0 else 5) or 1,(D-1)//2)):
                # Pure primary moments: mixed foreign orders vanish exactly.
                for gamma in (1,E//(3 if E%3==0 else (5 if E%5==0 else 7))):
                    expected=0
                    for a in range(1,E):
                        Q=E//gcd(a,E)
                        for i in range(1,Q):
                            if (a*i+gamma)%E==0:
                                expected+=pow(ze,(-a*z)%E,P)*raw_coefficient(n,Q,k,i)
                    assert raw_moment(E,D,k,z,t,gamma,0,P,root)==expected%P
                    checks+=1
                # Average normalized primitive-active moments equals its conjugate.
                pos=sum(raw_moment(E,D,k,z,t,g,1,P,root) for g in range(E))%P
                neg=sum(raw_moment(E,D,k,z,t,g,D-1,P,root) for g in range(E))%P
                assert (pos*(1-pow(zd,D-1,P))-neg*(1-zd))%P==0
                checks+=1
    return checks


if __name__=='__main__':
    print('prime weighted geometry',prime_geometry(),flush=True)
    print('all-odd margin profiles',margins(),flush=True)
    print('3/5 terminal bounds',terminal(),flush=True)
    print('split hinge direct coefficients, stationary profiles, target residue classes',hinge_diagnostics(),flush=True)
    print('independent exact full-product moment/average identities',field_diagnostics(),flush=True)
    print('PASS',flush=True)
