"""Independent exact finite check for irreducible degrees 3 through 13."""
from math import comb as C
from fractions import Fraction as F
from functools import lru_cache
from check_hull_fast import kk, a_lower

@lru_cache(None)
def strictly_real(coeff):
    n=len(coeff)-1
    if n<=1:return True
    if n==2:return coeff[1]**2>4*coeff[0]*coeff[2]
    l=coeff[0]; a=[1]+[coeff[j]*l**(j-1) for j in range(1,n+1)]
    s=[n]
    for k in range(1,2*n-1):
        s.append(-sum(a[j]*s[k-j] for j in range(1,min(k,n+1))) -(k*a[k] if k<=n else 0))
    M=[[s[i+j] for j in range(n)] for i in range(n)]
    old=1
    for k in range(n-1):
        p=M[k][k]
        if p<=0:return False
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=p*M[i][j]-M[i][k]*M[k][j]
                assert v%old==0
                M[i][j]=v//old
        old=p
    return M[-1][-1]>0

def verify(d):
    T=17719*d//10000+1 if d>=5 else d
    B=[C(d,j) for j in range(d+1)]
    mins=[1]+[a_lower(d,j,B[j],T) for j in range(1,d)]+[1]
    stats=[0,0,0,0]
    def deriv(j,s):return tuple(C(j+r,j)*v for r,v in reversed(list(enumerate(s))))
    def backward(j,s):
        stats[2]+=1
        if j==0:return s
        x,y=s[:2]
        hi=x*x*B[j-1]*B[j+1]//(y*B[j]**2)
        for v in range(mins[j-1],min(hi,1) +1 if j==1 else hi+1):
            if strictly_real(deriv(j-1,(v,)+s)):
                res=backward(j-1,(v,)+s)
                if res:return res
        return None
    def forward(i,j,s):
        if j==d:
            if s[-1]==1 and s[-2]<T:return None
            if strictly_real(deriv(i,s)):
                stats[1]+=1
                return backward(i,s)
            return None
        x,y=s[-2:]
        hi=y*y*B[j-1]*B[j+1]//(x*B[j]**2)
        for v in range(mins[j+1],hi+1):
            if v**(d-j)*B[j]**(d-j-1)<y**(d-j-1)*B[j+1]**(d-j):continue
            res=forward(i,j+1,s+(v,))
            if res:return res
        return None
    for i in range(2,d):
        k=d-i
        q=F(k,i)*sum((F(1,k+j) for j in range(1,i+1)),F(0))
        for e in range(1,(2*(1-q).denominator-1)//(1-q).numerator+1):
            m=d+e-1
            for a in range(max(mins[i],C(m,i)),C(m+1,i)):
                b=max(kk(i,a)+1,mins[i+1])
                while B[i+1]**i*a**(i+1)>=B[i]**(i+1)*b**i and d*a**i*B[i+1]**(i-1)>=T*B[i]**i*b**(i-1):
                    stats[0]+=1
                    res=forward(i,i+1,(a,b))
                    if res:return (i,res,stats)
                    b+=1
    return stats
if __name__=='__main__':
    import sys,time
    for d in range(int(sys.argv[1]),int(sys.argv[2])+1):
        t=time.monotonic();res=verify(d);print(d,res,round(time.monotonic()-t,3),flush=True)
        if isinstance(res,tuple):raise SystemExit(1)
