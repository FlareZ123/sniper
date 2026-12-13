"""Exact rational certificate for the rooted block graph growth constant.
Run: python block_entropy_limit130.py (Python 3, stdlib only).
"""
from fractions import Fraction as F

def counts(N):
    b=[0]*(N+1);p=[0]*(N+1);q=[0]*(N+1);p[0]=q[0]=b[1]=1
    cb=[0]*(N+1);cp=[0]*(N+1)
    for n in range(1,N+1):
        for k in range(n,N+1,n):cb[k]+=n*b[n]
        v=sum(cb[j]*p[n-j] for j in range(1,n+1));assert v%n==0;p[n]=v//n
        for k in range(n,N+1,n):cp[k]+=n*p[n]
        v=sum(cp[j]*q[n-j] for j in range(1,n+1));assert v%n==0;q[n]=v//n
        if n<N:b[n+1]=q[n]
    return b,p

SCALE=10**18
def floorq(x):return F(x.numerator*SCALE//x.denominator,SCALE)
def ceilq(x):return -floorq(-x)

def expbound(x):
    assert 0<=x<=3
    term=F(1);s=term
    for k in range(1,36):term=term*x/k;s+=term
    nxt=term*x/36
    return floorq(s),ceilq(s+nxt/(1-x/37))

def tails(z,N=40,K=25):
    assert 0<z<=F(1,3)
    b,p=counts(N)
    def poly(a,x):
        y=F(0)
        for c in reversed(a[1:]):y=(y+c)*x
        return y
    rl=sl=ru=su=F(0)
    for k in range(2,K+1):
        x=z**k;r=poly(b,x)/k;s=poly(p,x)/k
        rl+=r;sl+=s
        ru+=r+F(1,4)*(8*x)**(N+1)/k
        su+=s+F(1,3)*(8*x)**(N+1)/k
    ru+=2*z**(K+1)/(1-z);su+=F(8,3)*z**(K+1)/(1-z)
    return (floorq(rl),ceilq(ru)),(floorq(sl),ceilq(su))

def tau_bracket(R):
    def locate(r):
        lo=0;hi=SCALE
        while hi-lo>2:
            mid=(lo+hi)//2;t=F(mid,SCALE);el,eu=expbound(t+r)
            if t*eu<1:lo=mid
            elif t*el>1:hi=mid
            else:return F(max(0,mid-3),SCALE),F(min(SCALE,mid+3),SCALE)
        return F(lo,SCALE),F(hi,SCALE)
    l=locate(R[1])[0];u=locate(R[0])[1]
    assert l*expbound(l+R[1])[1]<=1 and u*expbound(u+R[0])[0]>=1
    return l,u

def sign_interval(z):
    R,S=tails(z);l,u=tau_bracket(R)
    low=z*expbound(1/u-1+S[0])[0]-u
    high=z*expbound(1/l-1+S[1])[1]-l
    return floorq(low),ceilq(high)

if __name__=='__main__':
    b,p=counts(40);print(b[1:21])
    zl=F(2386856464,10**10);zu=F(2386856465,10**10)
    sl=sign_interval(zl);su=sign_interval(zu)
    print('signed intervals',sl,su)
    assert sl[1]<0<su[0]
    print('rho exact bracket',zl,zu,'beta exact bracket',1/zu,1/zl)
    print('beta decimal bracket',float(1/zu),float(1/zl))
