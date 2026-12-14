from math import gcd,lcm
from itertools import product

def idempotents(m):
    # Literal enumeration, intentionally independent of the CRT proof.
    return [e for e in range(m) if e*(e-1)%m==0]

def B(m,j,c=1):
    return sum((1<<j)*c*e//m for e in idempotents(m))%2

def E(m,j,d,c=1):
    return B(m,j,c)^B(m,j+d,c)

def residue_E(m,r,d):
    return (r+((1<<d)*r)//m)%2

def order2(m):
    x=2%m;k=1
    while x!=1:
        x=2*x%m;k+=1
    return k

def v3(x):
    a=0
    while x%3==0:
        x//=3;a+=1
    return a

def triple_formula(a):
    L=3**(a-1);K=L//3
    N=sum((3*k+3)*L//16-(3*k+1)*L//16-(3*k+3)*K//16+(3*k+1)*K//16 for k in range(5))
    return N

def literal_triple(a):
    L=3**(a-1);m=3*L
    rs=[r for r in range(1,L) if r%3]
    N=0
    for r in rs:
        vals=[residue_E(m,r+i*L,4) for i in range(3)]
        assert (sum(vals)%2)==residue_E(L,r,4)
        N+=len(set(vals))>1
    assert N==triple_formula(a),(a,N,triple_formula(a))
    if a%2==0:
        assert 4*N==5*(L//3)+(3 if a%4==2 else 11)
        assert N/(2*L)>5/24
    return N,len(rs)

if __name__=='__main__':
    ntrace=0;nres=0
    for m in range(3,550,2):
        r=order2(m)
        for p in (3,5,7,11,13,17,19):
            if m%(p*p):continue
            M=m//p;q=order2(M)
            if r!=p*q:continue
            for j in range(1,min(12,r+1)):
                for d in (1,2,3,4,7):
                    a=0;n=m
                    while n%p==0:a+=1;n//=p
                    extra=0 if n==1 else E(n,j,d,pow(p,-a,n))^E(n,j,d,pow(p,1-a,n))
                    assert sum(E(m,j+i*q,d) for i in range(p))%2==(E(M,j,d)^extra),(m,p,q,j,d)
                    ntrace+=1
    for M in range(3,200,2):
        for j in range(1,13):
            for d in (1,4,8):
                assert E(M,j,d)==sum(residue_E(M,pow(2,j,M)*e%M,d) for e in idempotents(M))%2
                nres+=1
    ntrip=0
    for a in range(2,13):
        N,nt=literal_triple(a); ntrip+=nt
        print(f'a={a} nonconstant lifts={N}/{nt} lower discrepancy={N/(2*3**(a-1)):.9f}')
    # The unique highest 3-part claim at the first qualifying cutoff.
    a=8;M=3**a
    high=[]
    for m in range(3,M+1,2):
        if v3(order2(m))>=a-1:high.append(m)
    assert high==[M],high
    print(f'PASS traces={ntrace}, residue identities={nres}, triple comparisons={ntrip}, unique-high cutoff={M}')
