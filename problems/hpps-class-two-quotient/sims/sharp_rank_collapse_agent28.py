"""Exact small-prime certificates for sharp rank-four class-three collapse."""
from itertools import product

def run(p):
    # K=F_p[u], u^2=a+b*u
    a,b,A,H = {2:(1,1,(0,1),(1,0)),3:(2,0,(0,1),(1,2)),5:(2,0,(0,1),(1,0))}[p]
    F=[(x,y) for x in range(p) for y in range(p)]
    z=(0,0); one=(1,0)
    def add(x,y):return ((x[0]+y[0])%p,(x[1]+y[1])%p)
    def neg(x):return ((-x[0])%p,(-x[1])%p)
    def mul(x,y):return ((x[0]*y[0]+a*x[1]*y[1])%p,(x[0]*y[1]+x[1]*y[0]+b*x[1]*y[1])%p)
    def pw(x,n):
        r=one
        while n:
            if n&1:r=mul(r,x)
            n//=2;x=mul(x,x)
        return r
    def sub(x,y):return add(x,neg(y))
    assert all((i*i-b*i-a)%p for i in range(p))
    assert A!=z and H!=z and mul(pw(A,p),pw(H,p*p-2))[1]!=0
    assert all(sub(add(mul(H,pw(k,p)),one),add(pw(k,p+2),mul(A,pw(k,2))))!=z for k in F if k!=z)
    pairs=0
    for x,y in product(product(F,repeat=2),repeat=2):
        if x==(z,z) or any(y==tuple(mul((i,0),a) for a in x) for i in range(p)):continue
        a0,b0=x;c,d=y
        D=sub(mul(a0,d),mul(b0,c))
        P=sub(mul(a0,pw(c,p)),mul(pw(a0,p),c))
        Q=sub(mul(b0,pw(d,p)),mul(pw(b0,p),d))
        aw=add(mul(A,D),P);hw=add(mul(H,pw(D,p)),Q)
        assert add(mul(aw,a0),mul(hw,pw(b0,p)))!=z or add(mul(aw,c),mul(hw,pw(d,p)))!=z
        pairs+=1
    assert pairs==(p**4-1)*(p**4-p)
    print("p=",p,"parameter certificate PASS; independent ordered pairs",pairs)
for p in (2,3,5):run(p)
