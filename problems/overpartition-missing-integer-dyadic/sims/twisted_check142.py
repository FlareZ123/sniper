"""Bounded independent check of exact twisted Liouville identity and norm cone."""
from math import isqrt

def chi(a):
    return 0 if a % 2 == 0 else (1 if a % 8 in (1, 7) else -1)

def divs(a):
    for i in range(1, isqrt(a)+1):
        if a%i == 0:
            yield i
            if i*i != a:
                yield a//i

def cone(N):
    total=0
    for u in range(1,isqrt(N-1)+1,2):
        M=N-u*u
        # a^2-2*b^2=M and a>2*b imply 2*b^2<M.
        for b in range(1,isqrt((M-1)//2)+1,2):
            a=isqrt(M+2*b*b)
            if a*a==M+2*b*b and a>2*b:
                total+=1
    return total

def verify(N):
    S=T=0
    for u in range(1,isqrt(N-1)+1,2):
        ds=list(divs(N-u*u))
        S+=len(ds)
        T+=sum(map(chi,ds))
    M=N
    while M%2==0:
        M//=2
    Dneg=sum(chi(a)==-1 for a in divs(M))
    Jneg=Kneg=0
    for u in range(2,isqrt(N-1)+1,2):
        for a in divs(N-u*u):
            b=(N-u*u)//a
            if a%2 and b%8==0 and chi(a)==-1:
                Jneg+=b==2*u
                Kneg+=b>2*u
    ell=isqrt(N)
    if ell*ell!=N:
        ell=0
    assert S-T==4*Dneg+4*Jneg+8*Kneg+ell, (N,S,T,Dneg,Jneg,Kneg,ell)
    assert T==2*cone(N), (N,T,cone(N))
    return S,T

if __name__=='__main__':
    for N in range(8,8193,8):
        verify(N)
    for n in range(3,19):
        S,T=verify(2**n)
        assert (S-T)%8 == (4 if n==4 else 0)
        if n%2:
            assert S==T
    print('PASS: 1024 multiples of 8 through 8192; powers 2^3,...,2^18; exact identity and norm cone')
