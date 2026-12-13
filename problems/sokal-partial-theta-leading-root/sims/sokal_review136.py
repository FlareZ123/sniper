#!/usr/bin/env python3
"""Independent exact certificates for Sokal 1.4--1.6.
No external libraries. Root Taylor coefficients use direct degree induction
in the literal partial theta equation, not Newton series. Root separation
uses the bilateral Jacobi product, and the discriminant boundary uses
Bernstein coefficients of the squared modulus in cos(theta).
"""
from fractions import Fraction as Q
from math import comb, isqrt


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                out[i+j]+=x*y
    return out


def theta_branch(const, n):
    """t=z*xi or the other branch at t=1, through degree n inclusive."""
    e=lambda j:(j-1)*(j-2)//2
    J=2
    while e(J+1)<=n: J+=1
    p=[[0]*(n+1) for _ in range(J+1)]
    p[0][0]=1
    for j in range(1,J+1): p[j][0]=const**j
    for k in range(1,n+1):
        # Temporarily [z^k]t=0. Powers at degree k computed in increasing j.
        for j in range(2,J+1):
            p[j][k]=const*p[j-1][k]+sum(p[1][i]*p[j-1][k-i] for i in range(1,k))
        f=(k==1)+sum((-1)**j*p[j][k-e(j)] for j in range(2,J+1) if e(j)<=k)
        # F contains -t, and the only other t_k contribution is 2 const*t_k.
        p[1][k]=f*(1-2*const)
        if const:
            for j in range(2,J+1): p[j][k]+=j*p[1][k]
        # Exact identity on the coefficient after update.
        assert (k==1)-p[1][k]+sum((-1)**j*p[j][k-e(j)] for j in range(2,J+1) if e(j)<=k)==0
    return p[1]


def primitive_euler(a):
    # Coefficient by coefficient from f * (z log f)' = z f'.
    b=[0]*len(a); c=[0]*len(a)
    for k in range(1,len(a)):
        b[k]=k*a[k]-sum(b[i]*a[k-i] for i in range(1,k))
        c[k],r=divmod(b[k]-sum(i*c[i] for i in range(1,k) if k%i==0),k)
        assert r==0
    return c


def fourth(a,n):
    return sum((-1)**j*comb(4,j)*a[n-j] for j in range(5))


def convex_checks(a):
    c=primitive_euler(a[:28])
    p=primitive_euler([2**k for k in range(28)])
    assert c[1:13]==[1,1,2,4,10,23,61,157,426,1163,3253,9172]
    assert [fourth(c,n) for n in range(5,13)]==[3,0,15,15,82,180,590,1591]
    assert all(fourth(p,n)>0 for n in range(13,28))
    bounds=[]
    for n in range(5,20):
        R=sum(Q(comb(4,j)*(1+(n-j)//d), (n+1)*2**(n-(n-j)//d))
              for d in range(2,n+1) for j in range(5) if (n-j)%d==0)
        assert R<1; bounds.append(R)
    assert 16*19<2**10 and 16*20<2**11
    assert Q(3,4)**3<Q(1,2)
    assert 2**14==32*512
    print('C1.4 finite corrections:',len(bounds),'max',max(bounds),'; binary:',15,'; original:',8)
    # Independent first c'_n via inverse series and Euler recursion.
    inv=[1]+[0]*12
    for k in range(1,13): inv[k]=-sum(a[i]*inv[k-i] for i in range(1,k+1))
    cp=primitive_euler([1]+[-x for x in inv[1:]])
    assert cp[1:6]==[1,0,0,1,2]
    assert all(cp[i+1]>=2*cp[i] for i in range(2,12))
    print('C1.5 prefix:',cp[1:13])


def product(xs):
    v=Q(1)
    for x in xs: v*=x
    return v


def separation(q=Q(2,5),r=Q(9,5)):
    # Bilateral sum B=-t*(z;z)_inf*(t;z)_inf*(z/t;z)_inf.
    # For 0<=|z|<=q, |t|=r, use |1-u|>=1-|u| and
    # product(1-u_j)>=1-sum u_j in each tail after j=3.
    L=r*(r-1)
    for c in (Q(1),r,1/r):
        L*=product(1-c*q**k for k in range(1,4))*(1-c*q**4/(1-q))
    U=(q**3/r)/(1-q**3/r)
    assert L>U>0
    print('bilateral separation exact: lower >',float(L),'; tail <',float(U))


def cheby(n):
    T=[[1],[0,1]]
    for k in range(2,n+1):
        out=[0]+[2*x for x in T[-1]]
        for i,x in enumerate(T[-2]): out[i]-=x
        T.append(out)
    return T[:n+1]


def boundary_poly(p, R, lower):
    """|p(R e^it)|^2-lower^2 in cos(t), exact real power basis."""
    a=[Q(v)*R**k for k,v in enumerate(p)]
    b=[sum(v*v for v in a)-lower**2]+[Q(0)]*(len(a)-1)
    for k,T in enumerate(cheby(len(a)-1)[1:],1):
        ck=2*sum(a[i]*a[i+k] for i in range(len(a)-k))
        for i,x in enumerate(T): b[i]+=ck*x
    return b


def bernstein(p,l,r):
    # power basis of p(l+(r-l)y), then coefficients in degree-d Bernstein basis.
    d=len(p)-1
    a=[sum(p[j]*comb(j,k)*l**(j-k)*(r-l)**k for j in range(k,d+1)) for k in range(d+1)]
    return [sum(a[k]*Q(comb(i,k),comb(d,k)) for k in range(i+1)) for i in range(d+1)]


def positive_interval(p,l,r):
    stack=[(l,r,0)]; cells=0; mincoef=None; maxdepth=0
    while stack:
        l,r,d=stack.pop(); cells+=1; maxdepth=max(maxdepth,d)
        B=bernstein(p,l,r)
        if min(B)>0:
            mincoef=min(B) if mincoef is None else min(mincoef,min(B))
        else:
            assert d<20
            mid=(l+r)/2
            stack.extend([(l,mid,d+1),(mid,r,d+1)])
    return cells,maxdepth,mincoef


def schur_count(p,R):
    # Count roots in |z|<R via Rouché / reciprocal polynomial recursion.
    a=[Q(v)*R**k for k,v in enumerate(p)]; count=0
    while len(a)>1:
        while len(a)>1 and a[-1]==0:a.pop()
        if len(a)==1:break
        if a[0]==0:
            count+=1;a=a[1:];continue
        assert abs(a[0])!=abs(a[-1])
        if abs(a[0])>abs(a[-1]):
            a=[a[0]*x-a[-1]*y for x,y in zip(a,a[::-1])][:-1]
        else:
            a=[a[-1]*x-a[0]*y for x,y in zip(a,a[::-1])][1:]
            count+=1
        # Normalize to avoid excessive integer growth.
        v=next(x for x in a if x)
        a=[x/v for x in a]
    return count


def polynomial_upper(d,l,r):
    return sum(x*(r if x>0 else l)**k for k,x in enumerate(d))


def polynomial_lower(d,l,r):
    return sum(x*(l if x>0 else r)**k for k,x in enumerate(d))


def discriminant_checks(t0,t1):
    R=Q(9,25); Rs=Q(2,5); rt=Q(9,5); N=120
    d=mul([x-y for x,y in zip(t0[:N+1],t1[:N+1])],[x-y for x,y in zip(t0[:N+1],t1[:N+1])])[:N+1]
    p=d[:7]
    assert p==[1,-2,-1,-4,-7,-16,-29]
    # Cauchy tail at R, uniform on whole disk.
    tail=lambda r:4*rt**2*(r/Rs)**(N+1)/(1-r/Rs)
    rem=sum(abs(d[k])*R**k for k in range(7,N+1))+tail(R)
    assert rem<Q(1,5)
    B=boundary_poly(p,R,Q(1,4))
    cells,depth,margin=positive_interval(B,Q(-1),Q(1))
    assert schur_count(p,R)==1
    print('discriminant: Bernstein cells',cells,'depth',depth,'minimum positive coefficient',float(margin),'remainder',float(rem))
    assert polynomial_lower(d,Q(3,10),Q(3,10))-tail(Q(3,10))>0
    assert polynomial_upper(d,Q(31,100),Q(31,100))+tail(Q(31,100))<0
    for l,r in [(Q(311,1000),Q(312,1000)),(Q(313,1000),Q(314,1000))]:
        assert polynomial_upper(d,l,r)+tail(r)<-Q(1,100)
    # Original author inequalities reproduced, and a stronger adaptive choice.
    r0=Q(3,10);U=Q(312,1000)*Q(314,1000);B=R*r0/U
    assert Q(1,1000)*Q(1,10)/(2*Q(22,7)*Q(314,1000)**2)>Q(1,10000)
    assert 1/Q(312,1000)-1/Q(313,1000)>Q(1,100)
    assert 5*(r0/R+R/r0+2)+50<500
    assert Q(1,10**12)*U*B**500>500
    # Tighten r0 and interval selection by certified evaluation, not numerical roots.
    r0=Q(309,1000)
    assert polynomial_lower(d,r0,r0)-tail(r0)>0
    assert polynomial_upper(d,Q(31,100),Q(31,100))+tail(Q(31,100))<0
    best=None
    # intervals aligned to 1/2000 grid just to the right of .31.
    # For each interval, mass lower bound using a rational square root bound.
    candidates=[]
    for i in range(620,639):
        for j in range(i+1,min(i+9,641)):
            l,r=Q(i,2000),Q(j,2000)
            ub=polynomial_upper(d,l,r)+tail(r)
            if ub>=0:continue
            v=-ub
            s=Q(isqrt((v*10**8).numerator//(v*10**8).denominator),10000)
            if not s:continue
            mass=(r-l)*s/(2*Q(22,7)*r*r)
            candidates.append((l,r,mass,s))
    E=5*(r0/R+R/r0+2)+50
    # Total cut mass <= rt/pi*(1/r0-1/R)<1 still, using pi>3.
    assert rt*(1/r0-1/R)/3<1
    for l1,r1,m1,s1 in candidates:
        for l2,r2,m2,s2 in candidates:
            if r1>=l2:continue
            U=r1*r2
            B=R*r0/U
            if B<=1:continue
            C=m1*m2*(1/r1-1/l2)**2
            # Exact exponent bound using binary search, with a known upper bound 500.
            if C*U*B**500<=E:continue
            lo,hi=0,500
            while hi-lo>1:
                k=(hi+lo)//2
                if C*U*B**k>E:hi=k
                else:lo=k
            if best is None or hi<best[0]:best=(hi,l1,r1,l2,r2,s1,s2,C,U,B,E)
    assert best is not None
    n,*rest=best
    print('improved cutoff',n,'intervals/sqrt bounds',rest[:6])
    return n


if __name__=='__main__':
    t0=theta_branch(0,501)
    t1=theta_branch(1,120)
    a=t0[1:]
    assert a[:10]==[1,1,2,4,9,21,52,133,351,948]
    assert all(a[n-1]*a[n+1]>=a[n]**2 for n in range(1,500))
    assert [n for n in range(1,500) if a[n-1]*a[n+1]==a[n]**2]==[2]
    print('literal direct-coefficient logconvex checks: 499, only equality 2',flush=True)
    convex_checks(a)
    separation()
    discriminant_checks(t0,t1)
