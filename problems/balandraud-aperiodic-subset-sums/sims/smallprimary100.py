#!/usr/bin/env python3
"""Exact scalar certificate for arbitrary p-primary exponents p=5,7.
Structural line bounds in D<=9 are inherited from exponent25/49 proofs.
All larger D, and all integer interval claims, are proved analytically.
"""
from fractions import Fraction as R
from math import isqrt
from collections import Counter


def F(m): return 1+(m+1)**2//4

def T(s): return s*(s+1)//2

def Q(c,L):
    assert c>=0 and L>=1
    q,r=divmod(c,L)
    return 1+(L-r)*(F(q)-1)+r*(F(q+1)-1)

def origin(M,N,m):
    B=min(N-1,(F(m)-1)//(M//N))
    assert B>=1
    return isqrt(4*B-1)-1

def rows(M):
    return (m for m in range(1,isqrt(4*M-1)+1) if 2*F(m)>M+1)


def tail_line():
    # If N>=p^3, N>=125 and loss a+b<=2sqrt(N)+12<=N/2.
    assert (125-24)**2>=16*125
    assert 125>64
    for p in (5,7):
        N=p*p;l=4*p-2;m=4375
        assert N-l-1>0
        assert 4*N+(m-l)**2+2*N*(m-l)>=m*m+2*m+4
    # N=p, each inequality is periodic-quadratic in m. Shift 2L
    # increments Delta by (p-L)m+p(2L-a-b)-L(L+1).
    cases=[]
    for a in range(3):
        cases.append((5,a,2,5,a==2))
        k=next(k for k in (1,2) if k*(4-k)>=5-F(a))
        cases.append((5,a,2*k,4,False))
        if a==2:cases.append((5,a,2,3,False))
        cases.append((5,a,2*(5-F(a)),2 if a==2 else 3,False))
    for a in range(4):
        cases.append((7,a,4 if a<=1 else 2,7,False))
        cap=(4,4,3,2)[a]
        if cap<4:
            n=cap+1
            k=next(k for k in range(1,n//2+1) if k*(n-k)>=7-F(a))
            cases.append((7,a,2*k,4,False))
        cases.append((7,a,2*(7-F(a)),cap,False))
    n=0
    for p,a,b,L,repair in cases:
        m0=4000;l=a+b
        assert p>=L and (p-L)*m0+p*(2*L-l)-L*(L+1)>=0
        for m in range(m0,m0+2*L):
            c=m-l;d=Q(c,L)
            if repair and c%10==0:d+=1
            assert p*d>=F(m),(p,a,b,L,m)
            n+=1
    # Unbounded D>=10, N>X, endpoints of convex log(q) function.
    assert R(1001,1000)*R(9,20)+R(5,7*5**4)<R(1,2)
    assert R(1001,1000)/25+R(9,28)<R(1,2)
    # N<=X, X>=3125, s>=.7X-2; ratio loss <=3/50.
    assert R(2,55)+R(5,3125)<R(3,50)*(R(7,10)-R(2,3125))
    assert R(5,8)*R(47,50)**2>R(1,2)+R(1,4000)+R(1,2000**2)
    # Endpoint s>=X-2: full projection after <=5 deletions.
    assert 1-R(2,55)-R(7,3125)>R(24,25)
    assert R(5,4)*R(24,25)**2>1
    # Global signed envelope prime line, ell>=5, p>=5.
    assert 16*25>20*(4*5-3)
    return len(cases),n


# Small orders. Cyclic groups have nested subgroup balance; C125xC5
# admits the laminar split in the manuscript. At m=2k, D=3,
# use unrestricted halves for the nonsymmetric imbalance.
def balanced_kind(p,D,m,force=False):
    k=isqrt(p**D)
    if not force and m==2*k:return 0
    if D==3:return 1
    if p==5 and D==4:return 2
    return 0

def cap(p,D,m,j,kind=0):
    M=p**D;A=origin(M,p**j,m)
    if not kind:return A
    return min(A,(A+1)//2+(kind==2 and j>1))

def lower(p,D,m,j,s,kind=0):
    M=p**D;N=p**j;a=cap(p,D,m,j,kind)
    c=max(0,s-a);e=min(c,p-2)
    return max(c+1,Q(c,N//p+p-2),Q(c-e,N//p)+e)

def tri_exact(p,D,m,s,j,kind):
    M=p**D;N=p**j;q=M//N
    z=lower(p,D,m,j,s,kind)
    if z>=q or (N+1)//2*z>=T(s)+1:return 0
    count=0
    for a in range(min(s,cap(p,D,m,j,kind))+1):
        c=s-a;e=min(c,p-2)
        if j==1:
            aS=max(a,2*a-1) if kind else a
            e=min(c,p-2-aS*aS//4)
            if e<0:continue
        z=max(c+1,Q(c,N//p+p-2),Q(c-e,N//p)+e)
        if z>=q:continue
        for h in range(1,j+1):
            H=p**h
            ah=min(a,cap(p,D,m,h,kind))
            for b in ([a] if h==j else range(ah+1)):
                B=max(F(b),(H+1)//2,4 if b>=2 else 1)
                if B>=H or 2**b<B:continue
                count+=1
                assert B*(N//H)*z>=T(s)+1,(p,D,m,s,j,a,h,b,B,z)
    return count


def triangle_interval(p,D,m,j,lo,hi):
    """Prove product >=T(s)+1 on a whole integer interval or fall back.
    Continuous sufficient quadratics; endpoints/vertex evaluated exactly.
    """
    if lo>hi:return True
    M=p**D;N=p**j;q=M//N;a=origin(M,N,m);B=(N+1)//2
    if lower(p,D,m,j,lo)>=q:return True
    # Uniform linear c+1: concave difference, min at endpoints.
    if min(B*(s-a+1)-T(s)-1 for s in (lo,hi))>=0:return True
    # Exact coefficients after multiply by 4L for Q continuous bound.
    for L,e in ((N//p+p-2,0),(N//p,p-2)):
        l=a+e
        if lo<l:continue
        # 4L*(B*(1+(s-l)^2/(4L)+(s-l)/2+e)-T(s)-1)
        aa=B-2*L;bb=B*(2*L-2*l)-2*L
        cc=B*(l*l-2*L*l+4*L*(1+e))-4*L
        pts=[lo,hi]
        if aa>0:
            v=(-bb)//(2*aa)
            pts.extend(x for x in (v,v+1) if lo<=x<=hi)
        if min(aa*s*s+bb*s+cc for s in pts)>=0:return True
    return False


def projected(p,D,m,h,s,kind):
    M=p**D;H=p**h;q=M//H
    return min([q]+[p**(j-h)*min(M//p**j,lower(p,D,m,j,s,kind)) for j in range(h,D)])


def finite_checks():
    counts=Counter()
    for p in (5,7):
        for D in range(3,10):
            M=p**D;k=isqrt(M)
            d=Counter()
            for m in rows(M):
                d['m']+=1;lo=m//2-1;hi=k-1
                kind=balanced_kind(p,D,m)
                assert lo>cap(p,D,m,D-1,kind)
                for j in range(1,D):
                    if not kind and triangle_interval(p,D,m,j,lo,hi):
                        d['interval']+=1;continue
                    for s in range(lo,hi+1):
                        d['triangle']+=1
                        d['refined']+=tri_exact(p,D,m,s,j,kind)
                # m=36 at p=7,D=3 is handled by strong even-size
                # bound on balanced halves, not by KST or NL.
                if (p,D,m)==(7,3,36):
                    for j in range(1,D):
                        d['exception']+=1
                        d['exception_refined']+=tri_exact(p,D,m,k,j,balanced_kind(p,D,m,True))
                    continue
                if m==2*k-1:ps=((k-1,k),)
                elif m==2*k:ps=((k,k),(k-1,k+1))
                else:ps=()
                for s,t in ps:
                    for h in range(1,D):
                        d['endpoint']+=1
                        assert projected(p,D,m,h,s,kind)+projected(p,D,m,h,t,kind)>=M//p**h+2,(p,D,m,h,s,t,kind)
            print('p',p,'D',D,dict(d),flush=True);counts.update(d)
    return counts


if __name__=='__main__':
    print('tail line stages/residue rows',tail_line())
    print('finite totals',dict(finite_checks()))
    print('PASS: no p=5,7 residual')
