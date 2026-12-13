#!/usr/bin/env python3
"""Exact scalar and polynomial certificate for Sokal RR exponent on -1<q<=-1/2.
No external libraries; integer polynomials and rational arithmetic only.
"""
from fractions import Fraction as Q
from math import comb, factorial, isqrt

R=Q(12,25)

def e(j): return (j-1)*(j-2)//2

def fall(j,r): return factorial(j)//factorial(j-r)

def tail(s,u,r=0):
    # Upper bound for the j>=5 terms, including r derivatives in u.
    ratio=Q(6,6-r)*(s/2)**4*u
    assert 0<=ratio<1
    return fall(5,r)*(s/2)**6*u**(5-r)/(1-ratio)

def pert(s,u,r=0):
    # j>=3 terms, c_3<=1/3, c_4<=1/15, c_j<=2^-e(j) thereafter.
    return Q(1,3)*fall(3,r)*s*u**(3-r)+Q(1,15)*fall(4,r)*s**3*u**(4-r)+tail(s,u,r)

def check_scalar():
    checks={}
    def lt(name,a,b):
        a,b=Q(a),Q(b)
        assert a<b,(name,a,b)
        checks[name]=(a,b)
        print(name, 'upper', float(a), '<',float(b))
    # Count exactly two roots and one critical point on |u|<2 for |z|<=R.
    lt('two_roots',R+pert(R,2),2)
    lt('one_critical',pert(R,2,1),3)
    # Critical point in |u-.5|<.15 uniformly, <.1 for |z|<=.34.
    lt('critical_local',pert(R,Q(13,20),1),Q(3,10))
    lt('critical_value_rouche',Q(3,20)**2+pert(R,Q(13,20)),R-Q(1,4))
    lt('critical_tight',pert(Q(17,50),Q(3,5),1),Q(1,5))
    lt('critical_value_tight',Q(1,10)**2+pert(Q(17,50),Q(3,5)),Q(7,200))
    # H(.3)> .3-.25-.035 > 0. On [.32,.33], H>.035.
    lt('critical_sign',Q(1,4)+Q(7,200),Q(3,10))
    # Exclude roots on rays arg(u)=+/- pi/3, real 0<=z<=R.
    lt('ray_radius',Q(1,15)*R**3*2**3+tail(R,2)/2,Q(7,100))
    a,b=Q(93,100),Q(107,100)
    lt('ray_real',R+Q(1,3)*R*b**3+Q(1,15)*R**3*b**4+tail(R,b),a/2+a*a/2)
    # Inner pair lies in |u-.5|<.5 for real z in [.32,.33].
    s=Q(33,100)
    lt('cut_local',s-Q(1,4)+pert(s,1),Q(1,4))
    lt('cut_realpart',pert(s,1,1),Q(7,20))
    lt('cut_angle_margin',Q(9,100),4*Q(13,40)**2-Q(13,40))
    lt('cut_second_derivative',2+pert(s,1,2),3)
    lt('cut_imagpart',Q(3,2)*Q(1,10)**2,Q(7,100)-Q(7,200))
    # Lower mass of -Im(r^3)/(pi z) on [.32,.33], using pi<4,z<.5.
    lt('cut_mass',Q(1,10**6),Q(1,100)*Q(8,25)**3*Q(1,10)*Q(9,100)/2)
    # On outer circle |u|>.3 so |r^3|<5.
    u=Q(3,10)
    lt('outer_root_lower',u+u*u+pert(R,u),R)
    lt('outer_bound',(R/u)**3,5)
    lt('tail_42',5,Q(1,10**6)*(R/s)**42)
    return checks

# Integer polynomials in the Mobius parameter X, ascending coefficients.
def add(a,b):
    r=[0]*max(len(a),len(b))
    for i,c in enumerate(a): r[i]+=c
    for i,c in enumerate(b): r[i]+=c
    return r

def scale(a,c): return [c*v for v in a]

def mul(a,b):
    r=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        if c:
            for j,d in enumerate(b): r[i+j]+=c*d
    return r

def pw(a,n):
    p=[1]
    for _ in range(n): p=mul(p,a)
    return p

def D(j):
    # A=X+2, B=X+1; q=-B/A; c_k = prod D_j^-1, j=2..k.
    A,B=[2,1],[1,1]
    r=[0]
    if j%2==0:
        for i in range(j//2): r=add(r,mul(pw(B,2*i),pw(A,j-2-2*i)))
    else:
        for i in range(j): r=add(r,scale(mul(pw(B,i),pw(A,j-1-i)),(-1)**i))
    return r

def tri(j): return j*(j-1)//2

def numerator(n,P):
    # n! prod_j D_j^floor(n/tri(j)) times [z^n](1-r(z)^3), via Lagrange.
    k=(1+isqrt(1+8*n))//2
    E=[0]*(k+1)
    for j in range(3,k+1): E[j]=n//tri(j)
    counts=[0]*(k+1)
    fac=[factorial(i) for i in range(n+1)]
    total=[0]
    terms=0
    def rec(j,rem,m,l,den,sign):
        nonlocal total,terms
        if j==2:
            m+=rem; l+=rem; den*=fac[rem]
            # [w^(m-1)] (1-w)^(2-l), n>=3. For l=2,m=1 it is 1.
            if m==1: binom=1
            else:
                assert l>=3 and m>=2
                binom=comb(l+m-4,m-1)
            num=3*fac[m-1]*binom*sign*fac[n]
            assert num%den==0
            p=[num//den]; acc=0
            for i in range(k,2,-1):
                acc+=counts[i]
                assert E[i]>=acc
                p=mul(p,P[i][E[i]-acc])
            total=add(total,p);terms+=1
            return
        for a in range(rem//tri(j)+1):
            counts[j]=a
            rec(j-1,rem-tri(j)*a,m+a,l+(j-1)*a,den*fac[a],sign*(-1)**(j*a))
    rec(k,n,0,0,1,1)
    return total,terms

def check_finite(N=41):
    k=(1+isqrt(1+8*N))//2
    ds=[None,None]+[D(j) for j in range(2,k+1)]
    assert ds[2]==[1] and ds[3]==[3,3,1] and ds[4]==[5,6,2]
    assert all(min(d)>0 for d in ds[2:])
    P=[None,None,None]+[[pw(ds[j],i) for i in range(N//tri(j)+1)] for j in range(3,k+1)]
    for n in range(3,N+1):
        coeff,count=numerator(n,P)
        if n==3:
            assert coeff==[0,18,6] # 3! D_3 (1-3/D_3) = 6X(X+3)
        else:
            assert min(coeff)>0,(n,min(coeff))
        print('finite n=%d degree=%d terms=%d positive=%d zero=%d'%(n,len(coeff)-1,count,sum(c>0 for c in coeff),sum(c==0 for c in coeff)))

if __name__=='__main__':
    check_scalar()
    check_finite()
