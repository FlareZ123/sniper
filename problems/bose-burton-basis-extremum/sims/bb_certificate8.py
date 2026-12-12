#!/usr/bin/env python3
"""Exact scalar certificate for dense binary/prime-power flat-complement extremality.
No external dependencies. All arithmetic is rational. The proof of the
combinatorial reduction is in the companion manuscript. This script checks
only the scalar inequalities, not the finite-field combinatorics itself.
"""
from fractions import Fraction as F
from math import comb,prod

def coefficient_weights(q,r,k,ell):
    m=q**k; N=q**r
    C={3:F(1)}
    for j in range(4,ell+1):
        C[j]=C[j-1]*F(ell-j+1,j*(N-q**(j-1)))
    J=min(ell,k+(k%2)); J-=J%2
    W={j:C[j]*(1 if j%2 else -1) for j in range(3,J+1)}
    for j in reversed(range(5,J+1)):
        W[j-1]+=W[j]*(m-q**(j-1))
    H={l:F(0) for l in range(2,J)}
    for j in range(4,J):
        w=W[j+1]
        for l in range(2,j+1):
            ext=prod(max(0,(m-q**i+q-1) if w>0 else (m-1-i*(q-1))) for i in range(l,j))
            H[l]+=w*comb(j,l)*(q-1)**(l-2)*ext
    # The discarded high-order tail is a sum of nonnegative odd-even pairs,
    # and possibly one positive odd term. Check each scalar pairing factor.
    for j in range(J+1,ell,2):
        assert j>k and C[j+1]*max(0,m-1-j*(q-1))<=C[j]
    return W,H,J

def poly(q,r,k,ell,t):
    m=q**k; W,H,J=coefficient_weights(q,r,k,ell)
    if ell<=3:return [F(1)]
    const=F(1)+W[4]*(4*m-q**3-q*q-2*q-q*(q-1)*t)
    T={l:F(0) for l in H};T[3]+=W[4]*(q-1)
    const+=H[2]-H[3]*((q-3)*t+q+3);T[3]+=H[3]
    for l,w in H.items():
        if l<=3:continue
        T[l]+=w
        if q==2 and l==4:
            T[3]-=4*w;const-=(6*m-20)*w
        elif q==2 and l==5:
            T[4]-=5*w;T[3]-=(10*m-40)*w;const+=(30*m-100)*w
            if w>0:const-=10*(m*m-3*m+2)*w
        elif w>0:
            # Canonical nonzero relation: first nonzero coefficient is 1.
            # z additional ones make z free variables vanish from the total sum.
            for z in range(l-2):
                n=l-1-z
                number=sum(comb(h,z)*(q-1)**(h-z) for h in range(z,l))
                T[n]-=w*number*m**z
    const+=T.pop(2,0)
    p=[const]+[F(0)]*(max(T)-2)
    for l,w in T.items():
        for i in range(l-1):p[i]+=w*m**(l-2)
    return p

def val(p,x):
    a=F(0)
    for c in reversed(p):a=a*x+c
    return a

def bernstein(p,a,b):
    n=len(p)-1
    # p(a+(b-a)*t) in power basis.
    c=[sum(p[j]*comb(j,i)*a**(j-i)*(b-a)**i for j in range(i,n+1)) for i in range(n+1)]
    return [sum(c[i]*F(comb(j,i),comb(n,i)) for i in range(j+1)) for j in range(n+1)]

def certify(p,a,b,depth=0):
    # Positive Bernstein coefficients imply strict positivity.
    B=bernstein(p,a,b)
    if min(B)>0:return True
    if max(B)<=0 or val(p,a)<=0 or val(p,b)<=0 or depth>=12:return False
    mid=(a+b)/2
    return certify(p,a,mid,depth+1) and certify(p,mid,b,depth+1)

def find_bound(q,r,k,ell):
    m=q**k
    # all nonzero spectral weights have x between these endpoints.
    a=F(q-m,(q-1)*m); b=F(m-q,m)
    P=[poly(q,r,k,ell,t) for t in (2,q)]
    # sample only for choosing a rational supporting line; actual certificate
    # uses exact Bernstein positivity over the entire interval.
    X=[a+(b-a)*F(i,64) for i in range(65)]
    vals=[(x,min(val(p,x) for p in P)) for x in X]
    best=None
    for s0 in range(-400,1):
        slope=F(s0,1000)
        z=min(y-slope*(x-F(1,2)) for x,y in vals)
        if best is None or z>best[0]:best=z,slope
    z,slope=best
    if z<=0:return None, z, slope
    margin=z/2
    for p in P:
        p=p[:]
        p[0]-=margin-slope/2
        if len(p)<2:p.append(F(0))
        p[1]-=slope
        if not certify(p,a,b):return None,z,slope
    return margin,z,slope

def prior(q,r,k,ell):return ell<=3 or q*q**k*(ell-3)<=q**r-q**3

if __name__=='__main__':
    import sys
    K=int(sys.argv[1]) if len(sys.argv)>1 else 7
    bad=[];count=0
    for k in range(4,K+1):
        for q in range(2,k+2):
            for r in range(k+2,k+10):
                if prior(q,r,k,r):break
                for ell in range(4,r+1):
                    if prior(q,r,k,ell):continue
                    margin,z,slope=find_bound(q,r,k,ell)
                    count+=1
                    if margin is None:bad.append((q,r,k,ell,float(z)))
                    print(q,r,k,ell,'PASS' if margin is not None else 'FAIL',f'{float(z):.8f}',slope,flush=True)
    print('total',count,'bad',bad,flush=True)
