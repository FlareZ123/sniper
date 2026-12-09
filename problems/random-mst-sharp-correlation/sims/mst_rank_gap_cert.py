"""Exact rational interval certificate for the random-MST upper bound 1.966."""
from fractions import Fraction as Q
from functools import lru_cache

SCALE=10**9

@lru_cache(None)
def exp_interval(x):
    """Odd/even Taylor polynomials bound exp(-x) for x>=0; round outward."""
    assert x>=0
    term=Q(1);total=term
    for n in range(1,41):
        term *= -x/n
        total += term
        if n==39:lo=total
    hi=total
    return Q(lo.numerator*SCALE//lo.denominator,SCALE),Q(-(-hi.numerator*SCALE//hi.denominator),SCALE)


def cert(e,l,u,B,k):
    r=1-e;kap=e/r
    lo=exp_interval(u)[0];hi=exp_interval(l)[1]
    delta=e*u*exp_interval(r*l)[1]
    G=hi+(delta+B)/2
    q=1-lo+e/2
    if not (0<G<1 and 0<=q<1):return False
    C=1+q/(2*(1-q))
    H=(1+kap/2)*lo-kap
    T=(1+kap/2)*exp_interval(k*u)[0]-kap
    if T<=0:return False
    if G**k<T:return True
    def no_mix(M):return 2*(G-M)**k-(G-2*M)**k
    if no_mix(G/2)>=T:return False
    scale=100000
    a=0;b=int(G*scale/2)
    if no_mix(Q(b,scale))>=T:
        M=G/2
    else:
        while a+1<b:
            mid=(a+b)//2
            if no_mix(Q(mid,scale))<T:b=mid
            else:a=mid
        M=Q(b,scale)
    assert 0<M<=G/2 and no_mix(M)<T
    A=(G-M)**(k-1);D=(G-2*M)**(k-1)
    d0=1+D/(2*(A-D))
    V=M+max(Q(0),C-d0)*min(B,G-H)
    s0=H-M;s1=G
    if not (0<s0<=s1<1 and 0<=V<=1):return False
    lhs=min(s0*(1-s0),s1*(1-s1))
    rhs=V*(1+max(Q(0),2*s1-1)/3)+V*V/9-(2*V/3)**2/(2*s1+V)
    return lhs>rhs


def run(e=Q(17,500),step=Q(1,1000),grid=1000,kmax=12):
    certs=[]
    total=Q(0)
    for i in range(1,int(Q(2)/step)):
        l=i*step;u=l+step
        best=0;bk=0
        for k in range(2,kmax+1):
            if not cert(e,l,u,Q(best+1,grid),k):continue
            low=best+1;high=grid//2
            while low+1<high:
                m=(low+high)//2
                if cert(e,l,u,Q(m,grid),k):low=m
                else:high=m
            best=low;bk=k
        if best:
            assert cert(e,l,u,Q(best,grid),bk)
            certs.append((l,u,Q(best,grid),bk))
            total+=step*Q(best,grid)
    print('epsilon',e,'intervals',len(certs),'area',total,'budget',2*e/(1-e),flush=True)
    return total,certs


if __name__=='__main__':
    total,certs=run()
    assert len(certs)==1101 and total==Q(2839,40000)
    assert total>Q(34,483)
    print('PASS: contradiction',flush=True)
