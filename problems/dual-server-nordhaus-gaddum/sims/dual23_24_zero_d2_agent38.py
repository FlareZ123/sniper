from fractions import Fraction as F
from math import comb

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0
def H(n,k,h):
    return F(C(n-h,k), C(n,k))
def K(x,M,B):
    assert 0 <= x <= M and B >= 1
    z=0
    while x:
        x -= (x*min(M,B)+M-1)//M
        M -= 1
        z += 1
    return z
def two(a,b,M,A,B):
    k=K(a,M,A)
    return k+K(min(b,M-k),M-k,max(1,B-k))

for n in (23,24):
    M=n-2
    residual=[]
    for d in range(3,10):
        W=M-d-1
        for t in range(2,d):
            cost=2+t+K(min(M-t,M-4),M-t,max(1,d-t+1))
            for k in range(1,d):
                x=int(W*(H(d,k,t)+H(d,d-k,t)))
                cost=min(cost,2+d+K(x,W,max(1,d-max(k,d-k)+1)))
            if cost>11:
                residual.append((d,t))
    assert residual==[(5,2)]
    for d in range(10,M):
        f=2*H(M-1,4,d)-H(M-1,8,d)
        g=H(M-1,4,d)
        assert 10+(M-8)*(f-F(4,M)*(f-g))<12
    W=M-6
    assert W<=16 and 5*4>W and W-3*5<=1
    print(n, "zero-common: scalar rows PASS; five-neighbor trace argument required")
    values=[]
    for a in range(M):
        for b in range(M-a):
            A=9+(a>=3); B=9+(b>=3)
            values.append(min(two(a,b,M-1,A,B),two(b,a,M-1,B,A),a+b))
    assert max(values)==(7 if n==23 else 8)
    print(n, "singleton d=2: profiles",len(values),"max repairs",max(values))
    def fail(N,d,k):
        return H(N,k//2,d)+H(N,(k+1)//2,d)-H(N,k,d)
    low=8 if n==23 else 9
    for d in range(low,n):
        assert min(k+(n-k)*fail(n-1,d,k) for k in range(2,12))<12
    print(n,"dense degrees >=",low,"PASS")
