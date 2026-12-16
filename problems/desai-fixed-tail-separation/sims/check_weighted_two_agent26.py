#!/usr/bin/env python3
"""Exact certificates and effective cutoff for the weighted two-residual-cycle theorem."""
from fractions import Fraction as F
from math import comb, prod, lcm, ceil


def parts(n,m):
    if n==0:
        yield ()
    else:
        for k in range(m,n+1):
            for tail in parts(n-k,k):
                yield (k,)+tail


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): c[i+j]+=x*y
    return c


def prof_poly(a):
    p=[1]
    for l in a:
        p=mul(p,[2*comb(l,j) if (l+j)%2==1 else 0 for j in range(l+1)])
    return p


def numerator(diff,par):
    terms=[(j,v) for j,v in enumerate(diff) if v]
    p=[0]*len(terms)
    for j,v in terms:
        q=[v]
        for h,_ in terms:
            if h!=j: q=mul(q,[h+par+2,2])
        for i,x in enumerate(q): p[i]+=x
    return p


def nonpure_certificate():
    assert F(10,23)+F(5,23)+2*F(3,4)**8<1
    assert F(11,26)+F(132,26*25)+F(3,4)**9+3*F(10,13)**10<1
    cases=profiles=comparisons=0
    for L,N0 in [(2,14),(3,18),(4,19),(5,23),(6,25),(7,29)]:
        d=L+1; R=lambda j:F(comb(N0,d),comb(N0,d+j))
        assert R(1)+R(2)+R(L)+(R(L) if L%2==0 else F(N0-L,d)*R(d))<1
        assert N0>=3*L+3
        for N in range(4*L,N0):
            cases+=1
            for a in parts(N,L):
                if len(a)<4 or len(a)%2 or a[0]!=L: continue
                if a.count(L)==1 and all(l==L+1 for l in a[1:]): continue
                profiles+=1
                pa=prof_poly(a)
                for B in range(L+2,N//2+1,2):
                    beta=(B,N-B)
                    if set(a)&set(beta): continue
                    comparisons+=1
                    pb=prof_poly(beta); sg=(-1)**(L+1)
                    diff=[sg*(x-y) for x,y in zip(pa,pb)]
                    par=1-(N%2)
                    p=numerator(diff,par)
                    assert p[0]>0 and min(p)>=0,(a,beta,p)
    assert (cases,profiles,comparisons)==(20,42,61)
    print('PASS arbitrary-tail nonpure:',cases,profiles,comparisons)


def polyval(p,x):
    v=F(0)
    for c in reversed(p): v=v*x+c
    return v


def W_poly(rho):
    assert sum(l%2==0 for l in rho)%2==0
    return [F(0)]+[F(c,2**sum(rho)) for c in prof_poly(rho)]


def derivative(p): return [j*c for j,c in enumerate(p) if j]


def expect(p,n,h):
    """E[p(1-2X)] for X~Beta(h+1,n-h+1), exact recurrence."""
    assert 0<=h<=n
    ms=[F(1),F(n-2*h,n+2)]
    for k in range(1,len(p)-1):
        ms.append(((n-2*h)*ms[k]+k*ms[k-1])/(n+2+k))
    return sum(c*m for c,m in zip(p,ms))


def tmul(a,b): return (mul(a,b)+[0,0,0])[:3]


def tdiv(a,b):
    assert b[0]
    c=[]
    for j in range(3): c.append((a[j]-sum(b[i]*c[j-i] for i in range(1,j+1)))/b[0])
    return c


def expectation_series(p,r,a,s):
    """First three terms of E[p(1-2X)], first shape=d+a, total=rd+s."""
    out=[F(0)]*3
    for k,w in enumerate(p):
        if not w: continue
        z=[F(1),F(0),F(0)]
        for j in range(k+1):
            for i in range(3): out[i]+=w*comb(k,j)*(-2)**j*z[i]
            z=tmul(z,tdiv([F(1),F(a+j),F(0)],[F(r),F(s+j),F(0)]))
    return out


def k_series(b,e,W):
    r=b+1
    V=expectation_series(W,r,e,1)
    U=expectation_series(derivative(W),r,1,2)
    ratio=tdiv([x/U[0] for x in U],tmul([F(1),F(1,r),F(0)],[x/V[0] for x in V]))
    s=F(e*(e-1),2); h=F(e*(e-1)*(2*e-1),6)
    g1=-(1+F(1,b))*s
    g2=g1*g1/2+(1-F(1,b*b))*h/2
    return tmul([F(1),g1,g2],ratio)


def interpolate(values):
    """Newton interpolation on 0,1,...; coefficient order ascending."""
    v=list(values); basis=[F(1)]; p=[F(0)]*len(v)
    for j in range(len(values)):
        for i,c in enumerate(basis): p[i]+=v[0]*c
        v=[y-x for x,y in zip(v,v[1:])]
        basis=[F(c,j+1) for c in mul(basis,[-j,1])]
    return p


def cutoff(b,rho):
    """Return a fully computable (very coarse) upper bound on residual d."""
    assert b>=3 and b%2==1
    W=W_poly(rho); Wp=derivative(W); m=len(W)-1; r=b+1
    # Trim zero high coefficients to reduce constants.
    while m and not W[m]: m-=1
    W=W[:m+1]; Wp=derivative(W)
    z=F(b-1,r); V0=polyval(W,z); U0=polyval(Wp,z); Umin=polyval(Wp,z/2)
    assert V0>0 and U0>0 and Umin>0
    kappa=2*U0/(r*V0); c=3*Umin/(2*(r+1))
    K=ceil(64*(m+1)**3*3**m*max(F(1),1/V0,1/U0))
    D0=8
    while sum(Wp)/Umin*F(b*(b-2),2)*F(2,b)**D0*D0**3>1 or c*F(5,3)**(D0//2)<=D0+1:
        D0+=2
    k1=interpolate([k_series(b,e,W)[1] for e in range(3)])
    k2=interpolate([k_series(b,e,W)[2] for e in range(5)])
    for e in (5,8,13):
        assert k_series(b,e,W)==[1,polyval(k1,e),polyval(k2,e)]
    A=[x-y for x,y in zip(k2,mul(k1,k1))]
    a=(1+F(1,b))**2/8
    assert A[4]==-a
    Q=lcm(kappa.denominator,*(x.denominator for x in k1))
    e0=max(12,ceil(2*sum(map(abs,A[:4]))/a)+1)
    # 5^e/3^e versus polynomial; avoid constructing huge fractions when e0
    # itself is large by using exact integer comparison.
    while c.numerator*5**e0<=3000*Q*K**3*(e0+1)**6*c.denominator*3**e0:
        e0+=1
    bound=max(D0,100*K*(e0+1)**2,ceil(15*kappa*b**e0))
    return bound,(D0,K,Q,e0,k1,k2)


def moment(profile):
    return sum(F(c,2**sum(profile)*(j+2)) for j,c in enumerate(prof_poly(profile)))


def exact_identity(b,d,e,rho):
    r=b+1; N=r*d-1; L=d-1; B=L+e
    W=W_poly(rho); Wp=derivative(W)
    V=expect(W,N,B); U=expect(Wp,r*d,d)
    a=lambda q:F(comb(r,q),comb(r*d,q*d))
    sig=(-1)**(d+1)
    eps=sum((1 if q==r//2 else 2)*sig**(q-1)*a(q)/a(1)*expect(Wp,r*d,q*d)/U
            for q in range(2,r//2+1))
    P=prod(F(d+j,b*d-j) for j in range(e))
    H=(r*d+1)*P*V/U
    scale=F(2*(-1)**d,r*d*(r*d+1)*comb(N,L))*U
    alpha=(L,)+(d,)*b+rho; beta=(B,N-B)+rho
    assert moment(beta)-moment(alpha)==scale*(H-2-eps),(b,d,e,rho)
    Umin=polyval(Wp,F(b-1,2*r))
    assert abs(eps)<=F(b*(b-2),2)*F(2,b)**d*sum(Wp)/Umin


if __name__=='__main__':
    nonpure_certificate()
    count=0
    for rho in [(),(3,),(2,2),(4,6),(3,5)]:
        for b in (3,5,7):
            bound,data=cutoff(b,rho)
            print('cutoff',rho,b,'D0,K,Q,e0=',data[:4],'bound bits=',bound.bit_length())
            for d in (3,4,7,10):
                for e in range(2,((b-1)*d+1)//2+1,2):
                    exact_identity(b,d,e,rho); count+=1
    print('PASS weighted beta identity:',count)
