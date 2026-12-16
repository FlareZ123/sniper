from fractions import Fraction as F
from math import factorial, prod, comb
from functools import lru_cache

# Independent exact legal-word recurrence (small cases).
def count(m,n):
    @lru_cache(None)
    def go(s):
        if all(x==n for x in s): return 1
        ans=0
        for i,k in enumerate(s):
            if k<n and (i==0 or s[i-1]>=min(n,k+2)):
                t=list(s);t[i]+=1;ans+=go(tuple(t))
        return ans
    return go((0,)*m)

# Pair kernel for Beta(1,n): g_{n+1}(d)=sum c_j exp(-jd), d>=0.
def coeff(n):
    c=[F(1)]
    z=F(2)
    for j in range(1,n+1):
        z*=F(-(n-j+1),n+j)
        c.append(z)
    return c

def q_exact(m,n):
    c=coeff(n)
    v=-sum(j*c[j] for j in range(1,n+1))
    if m==2:return v/(2*n)
    if m==3:return sum(-j*c[j]*(F(1,2*n)-F(1,2*n+j)) for j in range(1,n+1))
    if m==4:
        # g g''-(g')^2: symmetric pair coefficients (i-j)^2/2.
        z=sum(c[i]*c[j]*F((i-j)**2,2*n+i+j) for i in range(n+1) for j in range(i+1,n+1))
        return (v*v/(2*n)+z)/(4*n)
    raise ValueError(m)

def poly_a(a):
    # p_a(x) is the inverse Mellin polynomial of 1-H_a(N).
    return [F(-prod(-j-i for i in range(1,a+1)),prod(i-j for i in range(a) if i!=j)) for j in range(a)]

def check():
    for m in range(2,5):
        for n in range(2,10):
            q=q_exact(m,n)
            assert q == F(count(m,n)*factorial(n)**m,factorial(m*n)),(m,n,q)
        D=m*(m-1)//2; C=F(prod(factorial(j) for j in range(1,m)),4**D)
        target=F(m*(m*m-1),12)
        target2=F(m*m*(m*m-1)*(m*m+2),288)
        print('m',m,'targets',target,target2)
        for n in (20,40,80,160):
            z=n*(q_exact(m,n)*n**D/C-1)
            z2=n*(z-target)
            print('  n=',n,'first=',float(z),'second=',float(z2),'scaled second error=',float(n*(z2-target2)))
        assert abs(z2-target2)<F(1,4)
    for a in range(2,13):
        p=poly_a(a)
        for n in range(1,a+5):
            assert sum(p[j]/(n+j) for j in range(a))==1-prod(F(n-i,n+i-1) for i in range(1,a+1))
        assert sum(p[j]*F(1,(j+1)*(j+2)) for j in range(a))==0
        assert any(sum(p[j]*F(k,1000)**j for j in range(a))<0 for k in range(1,1000))
    # Exact negative sixth Hausdorff difference for a=2, initial N=3.
    f=lambda n:F(3,8)*(-F(2,n)+F(6,n+1))
    z=sum((-1)**k*comb(6,k)*f(3+k) for k in range(7))
    assert z<0
    print('a=2, N=3, order-six signed Hausdorff difference:',z)
    print('24 exact count replays and 11 exact Mellin polynomial checks passed')
if __name__=='__main__':check()
