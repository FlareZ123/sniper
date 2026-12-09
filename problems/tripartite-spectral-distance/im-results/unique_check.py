"""Exact arithmetic certificate for Conjecture 20 after rank reduction.
Run: python3 unique_check.py. No external dependencies; do not use -O.
"""
from itertools import product
from math import comb

# Monic characteristic polynomials of the nonzero adjacency spectrum,
# descending coefficients. t=0 triangle, 1 paw, 2 triangle with two leaves,
# 3 triangle with a four-cycle sharing the edge AC.
def coeff(t, w):
    a,b,c=w[:3]
    m=a*b+a*c+b*c
    q=2*a*b*c
    if t==0: return (1,0,-m,-q)
    d=w[3];m+=a*d
    if t==1: r=a*b*c*d
    else:
        e=w[4];m+=c*e
        if t==2:r=a*c*(b*d+b*e+d*e)
        else:
            m+=d*e;r=b*(a*c*d+a*c*e+a*d*e+c*d*e)
    return (1,0,-m,-q,r)

def eval_scaled(p,num,den):
    """den^degree p(num/den)."""
    v=p[0];d=1
    for c in p[1:]:
        d*=den;v=v*num+c*d
    return v

def gt(p,num,den):
    """Exact number of roots strictly greater than num/den, real-rooted p."""
    p=p[::-1];n=len(p)-1
    prev=0;s=0
    for k in range(n,-1,-1):
        v=sum(p[j]*den**(n-j)*comb(j,k)*num**(j-k) for j in range(k,n+1))
        if v:
            if prev*v<0:s+=1
            prev=v
    return s

def interval(p,k,R,D):
    """Integer lower and upper numerators of a root enclosure, kth largest."""
    lo=-R*D;hi=R*D
    while hi-lo>1:
        m=(hi+lo)//2
        if gt(p,m,D)>=k:lo=m
        else:hi=m
    return lo,hi

def distances(p,n,D):
    """Integer lower/upper bounds on sigma_1*D and sigma_2*D^2."""
    ref=[2*n,-n,-n] if len(p)==4 else [2*n,0,-n,-n]
    l1=u1=l2=u2=0
    for k,r in enumerate(ref,1):
        a,b=interval(p,k,3*n,D);r*=D
        lo=max(0,a-r,r-b);hi=max(abs(a-r),abs(b-r))
        l1+=lo;u1+=hi;l2+=lo*lo;u2+=hi*hi
    return l1,u1,l2,u2

def positive_tuples(s,k):
    """All positive k-tuples summing to at most s."""
    if k==0:yield ();return
    for a in range(1,s-k+2):
        for tail in positive_tuples(s-a,k-1):yield (a,)+tail

def small():
    D=100000
    for n in range(3,13):
        cand=coeff(1,(n-1,n,n,1));_,u1,_,u2=distances(cand,n,D)
        counts=[0]*4;surv=[0]*4;strict=[0]*4
        for t,k in enumerate((3,4,5,5)):
            for w in positive_tuples(3*n,k):
                a,b,c=w[:3]
                # symmetry reductions only for triangle or paw.
                if t==0 and not a<=b<=c:continue
                if t==1 and b>c:continue
                if (t==0 and w==(n,n,n)) or (t==1 and w==(n-1,n,n,1)):continue
                counts[t]+=1
                # For either prospective minimizer, extremes have absolute errors <1,
                # and all triangles arise from the three original triangle parts.
                if 6*a*b*c<=(2*n-1)**3-2*(n+1)**3:continue
                p=coeff(t,w)
                # Necessary for closeness in either distance: two negative roots
                # in (-n-1,-n+1), Perron root >2n-2/3, small positive root <.77.
                if gt(p,-n-1,1)!=len(p)-1 or gt(p,-n+1,1)!=len(p)-3:continue
                if gt(p,6*n-2,3)<1:continue
                if len(p)==5 and gt(p,77,100)>1:continue
                surv[t]+=1
                l1,_,l2,_=distances(p,n,D)
                assert l1>u1 and l2>u2,(n,t,w,(l1,l2),(u1,u2))
                strict[t]+=1
        print('small',n,'tested',counts,'survived filters',surv,'strictly excluded',strict)

def nonnegative_differences(f,degree):
    vals=[f(n) for n in range(13,14+degree)]
    assert vals[0]>0
    while len(vals)>1:
        vals=[b-a for a,b in zip(vals,vals[1:])]
        assert vals[0]>=0

def large():
    # Induced small weighted graphs exclude d>=2 or extra vector types,
    # and supply a lower bound on the small positive eigenvalue.
    for t,w in [(1,(5,5,5,2)),(2,(5,5,5,1,1)),(3,(5,5,5,1,1))]:
        assert gt(coeff(t,w),77,100)==2
    assert gt(coeff(1,(3,3,3,1)),2,5)==2
    c3=c4=ci=0
    for x,y,z in product(range(-10,12),repeat=3):
        S=x+y+z;w=(x,y,z)
        W=lambda n:tuple(n+j for j in w)
        if S==0 and w!=(0,0,0):
            for t in (-11,11):
                nonnegative_differences(lambda n:eval_scaled(coeff(0,W(n)),-20*n+t,20),1)
                c3+=1
        if S==-1 and w!=(-1,0,0):
            for t in (-1,1):
                nonnegative_differences(lambda n:-eval_scaled(coeff(1,W(n)+(1,)),-2*n+t,2),2)
                c4+=1
        if S<=-2:
            nonnegative_differences(lambda n:eval_scaled(coeff(1,W(n)+(1,)),6*n-2,3),3)
            ci+=1
    print('large n>=13: positive Newton coefficients verified:',c3,c4,ci)

if __name__=='__main__':
    large();small()
