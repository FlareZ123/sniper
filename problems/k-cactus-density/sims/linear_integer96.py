#!/usr/bin/env python3
"""Exact bounded-small-hub forest keys and eventual rational thresholds.
N=m-1, K=N-b*, q is the number of small hubs. All comparison keys are exact
integers; the structural theorem and eventual threshold are analytic.
"""
from math import comb, factorial, floor, isqrt
from fractions import Fraction
from phase96 import E, alpha, compare_key, branch, meso_cap, star_cap


def ff(n,k):
    if n<k:return 0
    z=1
    for i in range(k):z*=n-i
    return z


def vector(q,s,K):
    """A18 L_q(s)=sum a_j E(N-1-j), independent of N except via K."""
    t=K+q*(q+1)//2-q*s
    a=[0]*(2*q+2);a[1]=t-1
    for k in range(1,q+1):
        for c in range(1,k+1):
            v=ff(q,k)*ff(s,k+c)*comb(k-1,c-1)
            den=factorial(c);assert v%den==0;v//=den
            if not v:continue
            for j in range(c+1):a[k+1+j]+=v*(t-1-k-c)*(-1)**j*comb(c,j)
            for j in range(c):a[k+1+j]+=v*c*(-1)**j*comb(c-1,j)
    return a


def vector_key(N,a):
    L=len(a)-1
    assert N>L+1
    return sum(a[j]*ff(N-1-j,L-j) for j in range(1,L+1))


def vector_cap(N,a):
    return sum(a[j]*E(N-1-j) for j in range(1,len(a)))


def delta_vector(q,s,K):
    return [b-a for a,b in zip(vector(q,s,K),vector(q,s+1,K))]


def family_vector(q,s,K):
    a=vector(q,s,K);a[1]-=K-1;return a


def family_center(q,N):
    return Fraction(N-1,2*q)+Fraction(q*q+4*q+7,4)


def degree_center(q,s,N):
    return Fraction(2*N+(4*q+2)*s*s+(q+1)*(5-2*q)*s-(q+1),4*s)


def independent(q,N,K):
    """Family decision near rho_q (q>=3)."""
    return K<=family_center(q,N)


def larger_degree(q,s,N,K):
    """Degree s+1 beats s near u=1/(2s), eventual for fixed q,s."""
    c=degree_center(q,s,N)
    return K<c or (K==c and q==2 and s>=14)


def test_families(qmax=16):
    count=0;ties=0
    for q in range(3,qmax+1):
        # Sample every residue mod 4q, including exact rational-center hits.
        for z in range(4*q):
            N=10**5*q**4+z
            C=family_center(q,N)
            for K in range(floor(C)-1,floor(C)+3):
                ds=[vector_key(N,family_vector(q,s,K)) for s in (q,q+1)]
                winner=min(ds)<0
                assert min(ds)!=0 and winner==independent(q,N,K),(q,N,K,C,ds)
                if winner:assert ds[1]<ds[0],(q,N,K,ds)
                ties+=int(K==C);count+=1
    print('family key tests',count,'integral centers',ties,flush=True)


def test_degrees(qmax=10,smax=30):
    count=0;hits=0;exception=0
    for q in range(2,qmax+1):
        for s in range(max(3,q),smax+1):
            for z in range(2*s):
                N=10**4*(q*s)**4+z
                C=degree_center(q,s,N)
                for K in (floor(C),floor(C)+1):
                    d=vector_key(N,delta_vector(q,s,K));expected=larger_degree(q,s,N,K)
                    assert d!=0 and (d<0)==expected,(q,s,N,K,C,d)
                    hits+=int(K==C);exception+=int(K==C and q==2 and s==13);count+=1
    print('degree key tests',count,'integral centers',hits,'s=13 hits',exception,flush=True)


def test_exception():
    # q=2,s=13, exactly integral center K=(N+863)/26.
    for N in range(21,2000,26):
        K=(N+863)//26
        assert vector_key(N,delta_vector(2,13,K))==12*(1003*N-5939)
    print('q=2,s=13 exact polynomial identity: PASS',flush=True)


def fixed_r_center(r,b,h,p):
    """q=2 alpha crossover, fixed total deletion r. Returns real m center.
    h,p are current triangular parameters of b*, not frozen across a jump.
    """
    a=alpha();u=1-a;H=h+int(p==h)
    f=0 if p==0 else 1 if p==1 else min(2,1+4*a*p/h)
    return (r-2)/(2+a)-u*H/(2+a)+2+u*(2*a-2*a*a/3+f-(12*u-3)/u)/((2+a)*(2*a-1))


def test_fixed_r(lo=12,hi=25):
    a=alpha();count=0;windows=0;rollovers=0;maxerror=0
    for h in range(lo,hi+1):
        for p in sorted(set([0,1,2,h//2,h-1,h])):
            b=h*(h+1)//2+p
            m0=floor(b/a)+2
            r=b+2*(m0-1)
            old=None;prevH=None
            qcenter=fixed_r_center(r,b,h,p)
            found=[]
            for m in range(floor(qcenter)-3,floor(qcenter)+5):
                b=r-2*(m-1)
                g=(isqrt(8*b+1)-1)//2;z=b-g*(g+1)//2
                gg,pp,kind=branch(g,z,m)
                v=meso_cap(gg,pp,m,kind);l=star_cap(m,b)
                sign=(l>v)-(l<v);assert sign==compare_key(g,z,m) and sign!=0
                if old is not None:assert l*old[1]>old[0]*v,(r,m,b,g,z)
                old=(l,v)
                H=g+int(z==g)
                if prevH is not None:rollovers+=int(prevH!=H)
                prevH=H
                found.append(sign);count+=1
                if sign>0 and (len(found)==1 or found[-2]<0):
                    maxerror=max(maxerror,abs(m-fixed_r_center(r,b,g,z)))
            assert found[0]<0 and found[-1]>0,(r,found)
            windows+=1
    print('fixed-r exact checks',count,'windows',windows,'effective-clique rollovers',rollovers,'max current-center difference at first meso',maxerror,flush=True)


if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--family',type=int);p.add_argument('--degree',nargs=2,type=int);p.add_argument('--exception',action='store_true');p.add_argument('--fixed-r',nargs=2,type=int);a=p.parse_args()
    if a.family:test_families(a.family)
    if a.degree:test_degrees(*a.degree)
    if a.exception:test_exception()
    if a.fixed_r:test_fixed_r(*a.fixed_r)
