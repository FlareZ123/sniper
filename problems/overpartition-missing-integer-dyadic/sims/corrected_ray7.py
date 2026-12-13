"""Finite diagnostics, not a proof. Ray index j represents exponent 2j+p."""
from random import Random
rng=Random(7)
def F(T,j):
    return 2*T(j)-T(j+32)+sum((1-2*i)*T(j+i) for i in range(1,32))
def W(T,j):
    return sum((1-2*i)*T(j+i) for i in range(32))
def H(T,j):
    return sum(T(j+2*i) for i in range(16))%2
def periodic(a,h):
    return lambda j:(a[j%32]+4*h*(j//32))%8
for _ in range(1000):
    a=[rng.randrange(8) for _ in range(100)]
    z=[rng.randrange(2) for _ in range(100)]
    R=lambda j:a[j]
    T=lambda j:a[j]+4*(z[j-1]+z[j])
    for j in (1,5,21,50):
        assert (F(T,j)-F(R,j)-4*(z[j+32]-z[j]))%8==0
    hs=[rng.randrange(2),rng.randrange(2)]
    ts=[]
    for p in (0,1):
        b=[rng.randrange(8) for _ in range(32)]
        b[0]^=H(lambda j:b[j],0)^hs[p]
        b[1]^=H(lambda j:b[j],1)^hs[p]
        b[0]=(b[0]+4*(hs[p]+hs[0])-W(lambda j:b[j],0))%8
        t=periodic(b,hs[p]);ts.append(t)
        for j in (0,1,16,31,32,63,64):
            assert H(t,j)==hs[p]
            assert (t(j+32)-t(j)-4*hs[p])%8==0
            assert (W(t,j)-4*(hs[p]+hs[0]))%8==0
            assert (F(t,j)+4*hs[0])%8==0
    for n in (10,11,26,63,64,99,100):
        p=n%2;j=n//2
        G=sum(ts[0](n+2*i-1) for i in range(1,33))
        assert (2*G-4*hs[0])%8==0
        assert (F(ts[p],j)+2*G)%8==0
print('1000 arbitrary corrections and all four drift cases passed')
