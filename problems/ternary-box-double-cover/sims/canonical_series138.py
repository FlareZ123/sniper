"""Independent exact formal series for root-marked skeletons from the port recursion.
Uses Fraction coefficients (exponential generating functions).
"""
from fractions import Fraction as F
from math import factorial, comb
from canonical_enumeration138 import containing_zero,census_active

def mul(a,b,N):
    out=[F(0)]*(N+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:N-i+1]):
                if y:out[i+j]+=x*y
    return out

def powers(u,exp,N):
    r=[F(1)]+[F(0)]*N
    for _ in range(exp):r=mul(r,u,N)
    return r

def rooted(N):
    # H=sum s*a_d/d!*z^d*(1+H)^(s-1), unique coefficient-by-coefficient.
    H=[F(0)]*(N+1)
    for n in range(1,N+1):
        u=H[:n];u[0]+=1
        value=3*powers(u,2,n-1)[n-1]
        if n>=3:value+=36*powers(u,5,n-3)[n-3]
        if n>=4:value+=27*powers(u,8,n-4)[n-4]
        for d in range(4,n+1):value+=F(6**d,2)*powers(u,2*d-1,n-d)[n-d]
        H[n]=value
    return H

if __name__=='__main__':
    N=20
    h=rooted(N)
    for d in range(1,N+1):
        rooted_count=h[d]*factorial(d)
        assert rooted_count.denominator==1
        if d<=12:
            assert rooted_count==sum(s*n for (s,q),n in census_active(d).items())
        result=sum(comb(d,m)*3**(d-m)*h[m]*factorial(m) for m in range(1,d+1))/3**d
        assert result.denominator==1
        if d<=12:assert result==containing_zero(d)
        print(d,int(result))
    print('PASS: formal series vs profile enumeration through d=12; integral all d<=20')
