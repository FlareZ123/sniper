from math import gcd, isqrt, lcm

def divs(n):
    return sorted({d for i in range(1,isqrt(n)+1) if n%i==0 for d in (i,n//i)})
def factors(n):
    r=[];p=2
    while p*p<=n:
        if n%p==0:
            r.append(p)
            while n%p==0:n//=p
        p+=1 if p==2 else 2
    if n>1:r.append(n)
    return r
def R(a,j):return sum(a**i for i in range(j))
def triples(a,M,N,mm,nn):
    for u in divs(mm):
        for v in divs(mm//u):
            if (u*v)&-(u*v) != M&-M or u%2==v%2:continue
            if a>0 and u%2:continue
            for sign in ([1,-1] if a>0 else [1]):
                if (u%13==0)!=(sign==1):continue
                for w in divs(nn):
                    yield sign*u,(1 if a>0 else -1)*sign*v,sign*w
for a,expected_count,expected_lcm in [(3,162,400752),(-3,108,79430616720)]:
    M=abs(R(a,12));N=R(a,13)
    assert M==(8 if a>0 else 4)*5*7*13*73
    assert factors(N)==[N]
    assert all(factors(p)==[p] for p in [2,5,7,13,73])
    count=0;P=1
    for K,D,E in triples(a,M,N,M,N):
        g=gcd(a*K-1-D,1+a*(a-1)*K-E)
        assert g!=0
        count+=1;P=lcm(P,g)
    assert (count,P)==(expected_count,expected_lcm)
    assert factors(P)==([2,3,11,23] if a>0 else [2,3,5,7,13,73,16607])
    print(a,'old triples',count,'lcm',P,'prime factors',factors(P))
    for ell in sorted(set(factors(M*N))-{2,3,13}):
        mm=M;nn=N
        while mm%ell==0:mm//=ell
        while nn%ell==0:nn//=ell
        hits=0
        for K,D,E in triples(a,M,N,mm,nn):
            for K1 in [K]+([0] if M%ell==0 else []):
                for D1 in [D]+([0] if M%ell==0 else []):
                    for E1 in [E]+([0] if N%ell==0 else []):
                        if (a*K1-1-D1)%ell==0 and (1+a*(a-1)*K1-E1)%ell==0:
                            hits+=1
        if a>0 or ell==398581:assert hits==0
        print('exception',ell,'overapproximate hits',hits)
print('PASS')
