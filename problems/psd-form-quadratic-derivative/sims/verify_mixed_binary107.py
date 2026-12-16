"""Exact five-bit reserve envelopes and mixed-skew scalar budgets."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb, prod


def elementary(xs):
    p=[F(1)]
    for x in xs:
        q=p+[F(0)]
        for i,v in enumerate(p):q[i+1]+=x*v
        p=q
    return p


def envelope(s,ordinates,rmin,rho,a,cap_margin,reserve_margin):
    n=5
    H=[F(h,1000) for h in ordinates]
    J=len(H)-1
    X=[(1-s)*F(j,J) for j in range(J+1)]
    assert J%2==0 and min(H)>0 and 0<s<=1
    def cap(x,hr,hd):
        return (hr+s)*(hd+s)-(x+s)*(hd+s)-(1-x)*(hr+s)
    count=0
    for j in range(J//2):
        left=(X[j],H[j],H[J-j]);right=(X[j+1],H[j+1],H[J-j-1])
        u,v=cap(*left),cap(*right)
        mid=cap(*[(x+y)/2 for x,y in zip(left,right)])
        for w in (u,2*mid-(u+v)/2,v):
            assert w>=cap_margin
            count+=1
    assert s*(H[0]+s)/(H[J]+s)<=rmin
    theta=s/(1+s)
    m=[F(0)]*(n+1)
    m[n]=(n*(n-1)*theta*theta-2*a*n*theta+a*(a+1))/((n-a)*(n-a-1))
    m[a+1]=n*theta-a-(n-a)*m[n]
    m[a]=1-m[n]-m[a+1]
    assert min(m)>=0 and sum(m)==1
    assert sum(i*m[i] for i in range(n+1))==n*theta
    assert sum(i*(i-1)*m[i] for i in range(n+1))==n*(n-1)*theta*theta
    nr=0
    for inds in combinations_with_replacement(range(J+1),n):
        ef=elementary([X[i] for i in inds]);eh=elementary([H[i] for i in inds])
        val=sum(m[i]*(16*ef[n-i]-eh[n-i])/comb(n,i) for i in range(n+1))
        val-=rho*prod((H[i]+s)/(1+s) for i in inds)
        assert val>=reserve_margin
        nr+=1
    assert nr==comb(J+n,n)
    return count,nr


def verify():
    # Every five-bit product with all ratios at least 1/5: reserve 1/10.
    low=envelope(F(33,100),(611,777,905,1005,1088,1161,1224),F(1,5),F(1,10),0,F(9,10000),F(19,1000))
    # Every five-bit product with all ratios at least 4/5: reserve 101/100.
    high=envelope(F(81,100),(986,994,1001,1007,1013),F(4,5),F(101,100),1,F(1,1000),F(1,1000))
    assert low==(9,462) and high==(6,126)
    # Mixed-skew cost: base reserve 1/10, new-axis coefficient 3/10,
    # target reserve 1/200 in n=1+a^2 normalization.
    rho0=F(1,10);a=F(3,10);rho=F(1,200)
    assert rho+a*a<rho0 and 15*a*a>1+rho
    assert 16*(1+a*a)/(1+a*a+rho)<16
    # The high-reserve case combines two slices at total cost below 16.
    assert 2*16/(1+F(101,100))<16
    print('PASS 15 capacity coefficients, 588 reserve inequalities; strict rare-axis and two-slice budgets.')

if __name__=='__main__':verify()
