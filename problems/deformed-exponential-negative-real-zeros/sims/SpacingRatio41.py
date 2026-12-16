from fractions import Fraction as F
from math import comb
M=12

def mul(a,b):
    c=[F(0)]*(M+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:M+1-i]):
                if y: c[i+j]+=x*y
    return c

def inv(a):
    c=[1/a[0]]+[F(0)]*M
    for i in range(1,M+1):
        c[i]=-sum(a[j]*c[i-j] for j in range(1,i+1))/a[0]
    return c

def power(a,k):
    if k<0: a=inv(a);k=-k
    ans=[F(1)]+[F(0)]*M
    while k:
        if k&1: ans=mul(ans,a)
        k//=2
        if k: a=mul(a,a)
    return ans

def root(n,k):
    a,b=k,n-k+1
    terms=[]
    for j in range(-a+1,b+1):
        if j in [0,1]: continue
        e=j*(j-1)//2
        if e>M: continue
        c=F(comb(n,k-1+j),comb(n,k-1))*F(a,b)**j*(-1 if j%2 else 1)
        terms.append((j,e,c))
    u=[F(1)]+[F(0)]*M
    for i in range(1,M+1):
        u[i]=sum(c*power(u,j)[i-e] for j,e,c in terms if e<=i)
    return u

if __name__=='__main__':
    value=mul(root(27,3),inv(root(27,4)))[12]
    assert value==F(-1425691511141410892880911363350927909,50853490446111857233374023437500000000000)
    assert value<0
    print(value)
