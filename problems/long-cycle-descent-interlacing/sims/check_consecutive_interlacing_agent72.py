#!/usr/bin/env python3
"""Exact finite certificate for long-cycle ordinary-descent interlacing.
All decisions use integers or fractions, no floating point or external packages.
Proof and every connection to the infinite range: ../results/consecutive-interlacing-agent72.md.
"""
import argparse
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, factorial, gcd
from itertools import permutations

RHO=Q(4,5)
ANCHOR=220
J=300
CUTOFF=70
FIRST=37

@lru_cache(None)
def divisor_table(N):
    d=[[] for _ in range(N+1)]
    for i in range(1,N+1):
        for j in range(i,N+1,i): d[j].append(i)
    mu=[0]*(N+1)
    mu[1]=1
    for i in range(2,N+1):
        mu[i]=-sum(mu[j] for j in d[i][:-1])
    return d,mu

def kernel(k,N):
    """K_j(s) = sum_{i|j,i<k} sum_{d|i} mu(d) s^(j-i/d)."""
    div,mu=divisor_table(max(k,N))
    z=[{} for _ in range(N+1)]
    for i in range(1,k):
        for d in div[i]:
            if mu[d]:
                for j in range(i,N+1,i):
                    r=j-i//d
                    z[j][r]=z[j].get(r,0)+mu[d]
    return [tuple((a,v) for a,v in c.items() if v) for c in z]

def rows(k,N,K):
    """U_n=n![y^n]H_k and B_n=n![y^n]H_k/(1-y), ascending s coefficients."""
    U=[[1]]
    B=[[1]]
    for n in range(1,N+1):
        v=[0]*(n+1)
        fac=1
        for j in range(1,n+1):
            # fac=(n-1)!/(n-j)!
            for a,c in K[j]:
                c=-c*fac
                for m,w in enumerate(U[n-j]):
                    if w: v[m+a]+=c*w
            fac*=n-j
        U.append(v)
        B.append([u+n*b for u,b in zip(v,B[-1]+[0])])
    return U,B

def norm_nums(c):
    """Numerators of sum |c_j| rho^j and sum j|c_j| rho^j; common denominator 5^degree."""
    N=len(c)-1
    w=5**N
    a=b=0
    for j,x in enumerate(c):
        y=abs(x)*w
        a+=y
        b+=j*y
        if j<N: w=w*4//5
    return a,b,5**N

def norms(c,scale=1):
    a,b,w=norm_nums(c)
    return Q(a,scale*w),Q(b,scale*w)

def adjacent(A,B):
    """Certified upper bound of ||(A_{n+1}-A_n)/A_n||_*,
    A and B here the scaled integer rows n!L_n and (n+1)!L_{n+1}.
    """
    p,q=A[0],B[0]
    assert p>0 and q>0
    assert A[1]==B[1]==0 and A[2]<=0 and B[2]<=0
    a,b,w=norm_nums([0]+A[1:])
    w*=p
    assert a<w
    u,v,z=norm_nums([x*p-y*q for x,y in zip(B,A+[0])])
    return Q((u+v)*w*(w-a)+u*b*w,p*q*z*(w-a)**2)

def weighted_sparse(K):
    return sum((Q((r+1)*abs(c)*4**r,5**r) for r,c in K),Q(0))

def kernel_tail(k):
    # For j>J>=k, b_j <= k^2(j+1)rho^(j-k+1).
    return k*k*RHO**(J+2-k)*(Q(J+2)/(1-RHO)+RHO/(1-RHO)**2)

def tail_bound(k,U,B,K):
    """Bound for the same adjacent-ratio norm simultaneously for n>=ANCHOR."""
    assert len(U)==len(B)==ANCHOR+1 and len(K)==J+1
    b=[weighted_sparse(x) for x in K]
    bs=[Q(0)]*(J+1)
    bs[J]=kernel_tail(k)
    for j in range(J,0,-1): bs[j-1]=bs[j]+b[j]
    assert bs[0]<ANCHOR+1
    hs=[sum(norms(c,factorial(i))) for i,c in enumerate(U)]
    tail=sum(h*bs[ANCHOR-i] for i,h in enumerate(hs))/(ANCHOR+1-bs[0])
    A=B[-1]
    a,b=norms([0]+A[1:],A[0])
    eta=(2*k-1)*tail*(2+a+b)
    aa,bb=a+eta,b+eta
    assert aa<1
    return 2*eta/(1-aa)+2*eta*bb/(1-aa)**2

def large_cutoffs():
    # Bound sum_{j>=70} 2j B_j for all possible proper divisor kernels.
    M=500
    div,_=divisor_table(M)
    p=[(j+1)*RHO**j for j in range(M+1)]
    s=sum((2*p[j-i//d] for j in range(CUTOFF,M+1)
           for i in div[j][:-1] for d in div[i]),Q(0))
    # For j>=501, 2jB_j <= 4 j^3 (9/10)^j, successive ratio <=91/100.
    assert Q(9,10)*Q(M+2,M+1)**3 < Q(91,100)
    s+=4*(M+1)**3*Q(9,10)**(M+1)/Q(9,100)
    assert s<Q(9,50)
    # S_k <= s/(2k-1), so a=(2k-1)S_k/(1-S_k)<1/5.
    assert Q(9,50)/(1-Q(9,50)/(2*CUTOFF-1))<Q(1,5)
    print("PASS: all k>=70; global majorant < 9/50",flush=True)

def small_thresholds():
    # Algebraic constants for the six starting quadratic insertions.
    for d in range(6):
        v=Q(6-d,4)
        threshold=Q(d+4)-Q(d+v)**2/(d+4)
        M=(Q(25,4)+v*v-threshold)/(2*v)
        c=(Q(2)+Q(25,16)*d)/(15-d)
        assert v>0 and v<4 and M>=0
        assert max(Q(0),2*M*M-2*v*M)<threshold-v*v-4*c
        # The degree-30/-4 moment generalization is no weaker.
        assert (Q(4)+Q(25,16)*d)/(30-d)<=(Q(2)+Q(25,16)*d)/(15-d)
    assert Q(8)-Q(16,10)>Q(25,4)
    print("PASS: six exact spectral insertion inequalities",flush=True)

def primitive(p):
    z=0
    for a in p:z=gcd(z,abs(a))
    return tuple(a//z for a in p) if z else ()

def neg_prem(g,f):
    """Negative rational remainder up to positive scaling; descending coefficients."""
    r=tuple(g)
    while r and len(r)>=len(f):
        assert f[0]>0
        a,b=f[0],r[0]
        r=tuple(a*x-b*y for x,y in zip(r,f+(0,)*(len(r)-len(f))))
        i=0
        while i<len(r) and r[i]==0:i+=1
        r=primitive(r[i:])
    return tuple(-x for x in r)

def strict_interlace(f,g):
    if len(g)!=len(f)+1 or not f or f[0]<=0 or g[0]<=0:return False
    while len(f)>1:
        h=neg_prem(g,f)
        if len(h)!=len(f)-1 or h[0]<=0:return False
        g,f=f,h
    return True

def descent(n,row):
    """Get D_{n,k}(t)/t in descending order from n!s^n F_{n,k}(1/s)."""
    assert len(row)==n+1
    vals=[]
    den=factorial(n)
    for q in range(1,n):
        s=0
        for c in row:s=s*q+c
        val,rem=divmod(s,den)
        assert rem==0 and val>=0
        vals.append(val)
    c=[sum((-1)**i*comb(n+1,i)*vals[j-i] for i in range(j+1))
       for j in range(n-1)]
    assert c[0]==0 and c[-1]>0 and all(x>=0 for x in c)
    # The descent degree is at most n-2 for k>=3: decreasing permutation has cycles <=2.
    return tuple(c[:0:-1])

def brute_descents(n,k):
    counts=[0]*n
    for pi in permutations(range(n)):
        seen=set()
        ok=True
        for i in range(n):
            if i in seen:continue
            j=i;d=0
            while j not in seen:
                seen.add(j);j=pi[j];d+=1
            if d<k:
                ok=False;break
        if ok:counts[sum(pi[i]>pi[i+1] for i in range(n-1))]+=1
    assert counts[0]==counts[-1]==0
    return tuple(counts[-2:0:-1])

def finite_pairs():
    P={}
    for k in range(3,FIRST):
        K=kernel(k,FIRST)
        _,B=rows(k,FIRST,K)
        for n in range(k,FIRST+1):
            p=descent(n,B[n])
            P[n,k]=p
            if n<=6:assert p==brute_descents(n,k)
    expected={(4,3),(4,4),(5,3),(5,4),(5,5)}
    failure=set()
    seen={}
    for n in range(3,FIRST):
        for k in range(3,n+1):
            f,g=P[n,k],P[n+1,k]
            if (f,g) not in seen:seen[f,g]=strict_interlace(f,g)
            if not seen[f,g]:failure.add((n,k))
    assert failure==expected
    for k in (3,4):
        assert P[4,k]==(3,3) and P[5,k]==(6,12,6)
    assert P[6,3]==(12,68,68,12) # 4(t+1)(3t^2+14t+3)
    for k in (4,5):
        assert P[5,k]==(6,12,6) and P[6,k]==(11,47,53,9)
        assert -11+47-53+9==-8 # divided by t, nonzero at -1
    # quadratic 3t^2+14t+3 has roots on opposite sides of -1
    assert 3-14+3<0
    print("PASS: all n=3..36, 3<=k<=n; exact strict failures",sorted(failure),
          "distinct pairs",len(seen),flush=True)

def finite_and_tails(kmin,kmax):
    assert 3<=kmin<=kmax<CUTOFF
    for k in range(kmin,kmax+1):
        K=kernel(k,J)
        U,B=rows(k,ANCHOR,K)
        for n in range(max(k,FIRST),ANCHOR):
            assert adjacent(B[n],B[n+1])<=Q(2,5),(k,n)
        t=tail_bound(k,U,B,K)
        assert t<=Q(7,200),(k,t)
        if k%10==0 or k==kmax:print("PASS: finite ratio and infinite tail through k",k,flush=True)
    print("PASS: cutoffs",kmin,"..",kmax,"; adjacent <=2/5 before 220, tail <=7/200 thereafter",flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--part",choices=("all","finite","tails","constants"),default="all")
    parser.add_argument("--k-min",type=int,default=3)
    parser.add_argument("--k-max",type=int,default=CUTOFF-1)
    a=parser.parse_args()
    if a.part in ("all","constants"):
        small_thresholds()
        large_cutoffs()
    if a.part in ("all","finite"):finite_pairs()
    if a.part in ("all","tails"):finite_and_tails(a.k_min,a.k_max)

if __name__=="__main__":main()
