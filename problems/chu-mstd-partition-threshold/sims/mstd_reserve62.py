"""Exact deterministic sparse reserve; no randomness or matching assumptions."""
from math import isqrt
A = {2,4,5,6,9,13,14,16}
H = {3,5,6,10,13,14,15,17}
P = {0,2,3,4,7,11,12,14}

def bits(xs):
    z=0
    for x in xs: z |= 1<<x
    return z

def excess(xs):
    z=bits(xs);s=d=0
    for x in xs: s |= z<<x; d |= z>>x
    return s.bit_count()-2*d.bit_count()+1

def reserve(n,m=None):
    N=n-1
    m=isqrt(n) if m is None else m
    assert m>=18 and n>=8*m
    A1=A|{N-x for x in H}
    C=(set(range(4*m))|set(range(n-4*m,n))|set(range(0,n,m))|{N-x for x in range(0,n,m)})-A1
    assert len(A1)==16 and not C&A1
    assert len(C)<=8*m+2*(N//m+1)
    return A1,C

def check(n,m=None):
    holes,C=reserve(n,m)
    N=n-1; a=bits(C);s=d=0
    for x in C:s|=a<<x;d|=a>>x
    assert s==((1<<(2*N+1))-1)^(1<<5),(n,m,'sum')
    assert d==((1<<(N+1))-1)^(1<<(N-6)),(n,m,'difference')
    a=bits(set(range(n))-holes);s=d=0
    for x in range(n):
        if a>>x&1:s|=a<<x;d|=a>>x
    assert s==((1<<(2*N+1))-1)^(1<<5)
    assert d==((1<<(N+1))-1)^(1<<(N-6))

if __name__=='__main__':
    assert excess(A)==excess(H)==excess(P)==1
    total=0
    for m in range(18,65):
        for n in range(8*m,8*m+33):check(n,m);total+=1
    for n in range(324,2501):check(n);total+=1
    for n in [5000,10000,30000]:
        holes,C=reserve(n);N=n-1;a=bits(C);s=d=0
        for x in C:s|=a<<x;d|=a>>x
        assert s==((1<<(2*N+1))-1)^(1<<5)
        assert d==((1<<(N+1))-1)^(1<<(N-6))
        print(n,len(C),excess(C))
    print('deterministic reserve and superset exact tests:',total)
