#!/usr/bin/env python3
"""Exact diagnostics for weighted-near-r-support-agent26.md; stdlib only.
These tests corroborate the written uniform theorem; they are not an exhaustive
collision search or a substitute for the asymptotic/connected-cumulant proof.
"""
from fractions import Fraction as Q
from math import comb, factorial, lcm, gcd
from itertools import combinations
from random import Random

ORDER = 5

def const(c): return [Q(c)] + [Q(0)]*ORDER

def add(a,b): return [x+y for x,y in zip(a,b)]
def scale(a,c): return [x*c for x in a]
def sub(a,b): return add(a,scale(b,-1))
def mul(a,b): return [sum((a[i]*b[k-i] for i in range(k+1)),Q(0)) for k in range(ORDER+1)]
def shift(a): return [Q(0)]+a[:-1]
def div(a,b):
    z=const(0)
    for k in range(ORDER+1):
        z[k]=(a[k]-sum((b[i]*z[k-i] for i in range(1,k+1)),Q(0)))/b[0]
    return z

def log(a):
    assert a[0]==1
    deriv=[(k+1)*a[k+1] for k in range(ORDER)]+[Q(0)]
    z=div(deriv,a)
    return [Q(0)]+[z[k-1]/k for k in range(1,ORDER+1)]

def poly_mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z

def weight(tail):
    w=[0,1]
    for ell in tail:
        w=poly_mul(w,[comb(ell,k) if (ell-k)%2 else 0 for k in range(ell)])
    return w

def normalized_taylor(w,y):
    z=[sum((Q(c)*comb(i,k)*y**(i-k) for i,c in enumerate(w) if i>=k),Q(0)) for k in range(len(w))]
    return [x/z[0] for x in z]

def moments(p,a,j):
    s=p+1; y=Q(p-1,s); D=Q(2*(a-p+1),s)-2*j; v=1-y*y
    m=[const(1)]
    for k in range(1,2*ORDER+1):
        num=scale(m[k-1],D-2*y*(k-1))
        if k>=2: num=add(num,scale(m[k-2],(k-1)*v))
        den=const(s);den[1]=a+k+1
        m.append(div(shift(num),den))
        assert all(m[-1][i]==0 for i in range((k+1)//2))
    return m

def beta_series(p,a,j,taylor):
    ans=const(0)
    for c,m in zip(taylor,moments(p,a,j)): ans=add(ans,scale(m,c))
    return ans

def ratio(p,a,j,taylor,P0):
    R=div(beta_series(p,a,j,taylor),P0)
    for i in range(1,j+1):
        num=const(1);num[1]=i
        den=const(1);den[1]=Q(a-i+1,p)
        R=mul(R,div(num,den))
    return R

def q_formula(p,a,j,K):
    return Q(j,p)*(Q((p+1)*(j+1),2)-(a+1)-K)

def logsecond(p,a,j,l1,l2,l3):
    s=p+1; d0=Q(2*(a-p+1),s*s); v1=Q(4*p,s**3)
    w2=l1*l1+l2
    beta=Q(2*j*(a+2),s*s)*l1+Q(2*(p-1)*j,s**3)*w2+l2*(-Q(2*j,s)*d0+Q(2*j*j,s*s))-Q(j,s)*v1*(l3+2*l1*l2)
    binom=sum((-Q(i*i,2)+Q((a-i+1)**2,2*p*p) for i in range(1,j+1)),Q(0))
    return beta+binom

def fixed_units(n,base):
    while True:
        g=gcd(n,base)
        if g==1:return n==1
        n//=g

def raw_G(p,a,L,h,w):
    N=(p+1)*L+a
    # Full beta integral, normalized by 2/(N+1); common factor cancels.
    alpha=h+1; S=N+2
    raw=[Q(1)]
    for k in range(1,len(w)):
        raw.append(raw[-1]*Q(alpha+k-1,S+k-1))
    P=sum((Q(c)*sum((Q(comb(k,i)*(-2)**i)*raw[i] for i in range(k+1)),Q(0)) for k,c in enumerate(w)),Q(0))
    return P/comb(N,h)

def test_exact(p,e,L,tail):
    r=p+1; a=2*p+e; N=r*L+a; w=weight(tail)
    alpha=[L]+[L+1]*(r-2)+[L+e+r];beta=[L+2]*(r-1)+[L+e]
    assert sum(alpha)==sum(beta)==N
    delta=(-1)**sum(x%2==0 for x in alpha)
    if (-1)**(1+sum(x%2==0 for x in tail)) != delta:return False
    G0=raw_G(p,a,L,L,w); assert G0>0
    cache={}
    def G(h):
        if h not in cache:cache[h]=raw_G(p,a,L,h,w)/G0
        return cache[h]
    def folded(parts):
        total=Q(0); non=Q(0)
        # One representative per pair: the subset not containing index 0,
        # then complement to the smaller mass if necessary.
        for mask in range(1,1<<(r-1)):
            ids=[i+1 for i in range(r-1) if mask>>i&1]
            h=sum(parts[i] for i in ids)
            if 2*h>N:
                ids=[i for i in range(r) if i not in ids];h=N-h
            term=(-1)**(sum(parts[i]%2==0 for i in ids))*G(h)
            total+=term
            if len(ids)>=2:non+=term
        return total,non
    al,an=folded(alpha);be,bn=folded(beta)
    sigma=(-1)**(L+1);eta=sigma*(an-bn)
    B=1-(p-1)*G(L+1)-p*G(L+2)
    assert sigma*(al-be)==B+(-1)**r*G(L+e+r)-G(L+e)+eta
    assert abs(eta)<=2**r*Q(2,p)**L
    A=a-p+Q(p-1,p)*(sum(tail)+2)
    assert B>Q(A,p*(L+1)+A)
    return True

def main():
    rng=Random(261207)
    n_rat=n_grid=n_beta=n_crit=0
    for p in range(3,10):
        s=p+1;r=s;y=Q(p-1,s);sign=(-1)**(r+1);kap=1+sign*Q(1,p)**r
        for _ in range(35):
            e=2*rng.randint(1,10);a=e+2*p
            tail=[rng.randint(2,12) for _ in range(rng.randint(0,5))]
            W=weight(tail);taylor=normalized_taylor(W,y)
            tr=(taylor+[Q(0)]*(ORDER+1))[:ORDER+1]
            ell=log(tr)
            l1,l2,l3=ell[1],2*ell[2],6*ell[3]
            K=Q(2*p,s)*l1
            K2=Q(2*p,p-1)+sum((Q(l)*(1-Q((p+1)*(-1)**(l+1),p**l+(-1)**(l+1))) for l in tail),Q(0))
            assert K==K2
            assert K<=Q(p,p-1)*(sum(tail)+2)
            P0=beta_series(p,a,0,taylor)
            R={j:ratio(p,a,j,taylor,P0) for j in {1,2,e,e+r}}
            for j,Rj in R.items():
                ls=log(Rj)
                assert ls[1]==q_formula(p,a,j,K)
                assert ls[2]==logsecond(p,a,j,l1,l2,l3)
                n_rat+=1
            B=sub(const(1),add(scale(R[1],Q(p-1,p)),scale(R[2],Q(1,p))))
            b1=Q(p+1,p*p)*(e+p-1+K)
            assert B[0]==0 and B[1]==b1
            g=[z/b1 for z in B[1:]]+[Q(0)]
            f=scale(add(R[e],scale(R[e+r],sign*Q(1,p)**r)),1/kap)
            h=div(g,f);c=h[1];D2=h[2]-c*c
            assert D2==g[2]+g[1]*f[1]-g[1]**2-f[2]
            A=lcm(*(p**l+(-1)**(l+1) for l in set(tail)))
            H=e+p-1+K;HI=(p-1)*A*H;assert HI.denominator==1
            Z=b1*Q(p)**e/kap+c
            # Remove the fixed-p factors (all rational coefficient denominators
            # use p, p+1, 2, small factorials, and p^r+sign; (p-1) covers y0).
            units=p*(p-1)*s*(p**r+sign)*factorial(2*ORDER+2)
            assert fixed_units((A*A*HI*Z).denominator,units)
            assert fixed_units((A**4*HI**2*D2).denominator,units)
            n_grid+=1
            L=e+r+rng.randint(1,12)
            if test_exact(p,e,L,tail):n_beta+=1
        # exact critical homogeneous coefficient; ell2/e arbitrary, cancels.
        for u in [Q(-5,3),Q(0),Q(8,7),Q(13)]:
            k=Q((p+1)*(p-1),4*p)
            beta=Q(2,s*s)*k+Q(2*(p-1),s**3)*k*k+u*(-Q(4,s**3)+Q(2,s*s))-Q(8*p,s**4)*k*u
            assert beta==Q(p*p-1,8*p*p)
            assert beta-Q(p*p-1,6*p*p)==-Q(p*p-1,24*p*p)
            n_crit+=1
    print(f'PASS {n_rat} exact first/second log coefficients; {n_grid} center/correction grid tests; {n_beta} literal folded-subset and common-mass bounds; {n_crit} critical cubic identities')
if __name__=='__main__':main()
