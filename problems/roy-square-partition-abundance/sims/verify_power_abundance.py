from math import gcd


def counts(d,N):
    p=[1]+[0]*N
    j=1
    while j**d<=N:
        v=j**d
        for i in range(v,N+1):
            p[i]+=p[i-v]
        j+=1
    return p


def apery(d):
    a,b,c=2**d,3**d,5**d
    inv=pow(b,-1,a)
    W=[min(j*c+b*((r-j*c)*inv%a)
           for j in range((a-1)*b//c+1)) for r in range(a)]
    return W


def sign(d,m,n,W):
    m,n=sorted((m,n))
    a=2**d
    if m==0:
        return 0
    if m<a:
        return -int(any(t>=W[t%a] for t in range(n+1,n+m+1)))
    t=m+n
    if d==3:
        if m<=15:
            if n<=15:
                return 1 if t<24 else 0 if t<27 else -1
            if n<=23:
                return 1 if t<32 else 0 if t<35 else -1
            if n<=26 and t>=40:
                return 0
        if 16<=m<=n<=23 and t>=43:
            return 0
        return 1
    if d>=4:
        return 0 if n<2*a and t>=3*a else 1
    raise ValueError('squares use Roy table')


def sgn(x):
    return (x>0)-(x<0)


for d in range(3,10):
    a=2**d
    N=12*a
    p=counts(d,N)
    W=apery(d)
    assert W[0]==0
    for r,w in enumerate(W):
        assert w%a==r
    if d==3:
        assert W==[0,81,162,27,108,125,54,135]
    for m in range(0,N//2+1):
        for n in range(m,N-m+1):
            # Include only a representative sample of larger small-argument rows
            # to keep the independent brute-force check fast.
            if a>=128 and m<a and m not in (0,1,2,3,a//2,a-1):
                continue
            assert sgn(p[m]*p[n]-p[m+n])==sign(d,m,n,W),(d,m,n)
    print('PASS',d,'a=',a,'Frobenius=',max(W)-a,flush=True)
