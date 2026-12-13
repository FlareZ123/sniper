"""Independent exact replay for A99's Kim--Park Conj. 4.2 manuscript.
The two DP products count types via binomial multiset coefficients, not A99's
Euler derivative / cycle-index recurrence. Python standard library only.
"""
from fractions import Fraction as Q
from math import comb, factorial

def counts(N,m):
    # F = product of (1-x^d)^(-t[d]); B tracks nonempty root groups.
    f=[1]+[0]*N; t=[0]+[0]*(N+1)
    groups=[[0]*(N+1) for _ in range(m+1)]; groups[0][0]=1
    for n in range(1,N+1):
        t[n]=sum(b[n-1] for b in groups)
        cf=[comb(t[n]+k-1,k) for k in range(N//n+1)]
        for i in range(N,-1,-1):
            v=f[i]
            for k in range(1,(N-i)//n+1): f[i+k*n]+=cf[k]*v
        cg=[comb(f[n]+k-1,k) for k in range(min(m,N//n)+1)]
        for c in range(m,-1,-1):
            for i in range(c,N+1):
                v=groups[c][i]
                if v:
                    for k in range(1,min(m-c,(N-i)//n)+1):
                        groups[c+k][i+k*n]+=cg[k]*v
    t[N+1]=sum(b[N] for b in groups)
    return f,t

def exp_bound(z,K=16):
    return sum(z**k/factorial(k) for k in range(K+1))+z**(K+1)/factorial(K+1)/(1-z/(K+2))

def substituted_bound(a,q):
    # Independent geometric remainder after k=8 rather than k=4.
    return sum(c*(sum(q**(j*k)/k for k in range(2,9))+q**(9*j)/(9*(1-q**j)))
               for j,c in enumerate(a,1))

def replay():
    N=99; grow=upper=lower=0
    for m in range(3,N+1):
        f,t=counts(N,m)
        assert f[:5]==[1,1,2,5,14] and t[1:5]==[1,1,3,8]
        if m<=87:
            for a,ks,N0 in ((t,[6,3,2,2],51),(f,[5,3,2,2],84)):
                reserve={}
                for s,k in enumerate(ks,1): reserve[s*k+1]=reserve.get(s*k+1,0)+3*a[s]
                assert 1+sum((k-1)*s*a[s] for s,k in enumerate(ks,1))==N0
                assert all(a[j]-3*a[j-1]>=b for j,b in reserve.items())
                for n in range(5,87): assert a[n+1]>=3*a[n]; grow+=1
            for n in range(88): assert t[n+1]<3*f[n]; upper+=1
        for n in range(11,100): assert t[n+1]>2*f[n]; lower+=1
    print('independent product DP:',grow,upper,lower,'checks PASS',flush=True)
    f,t=counts(99,3); assert f[5]>=41
    r=Q(39,10); assert all(100*f[j]>=r**j for j in range(100))
    assert 2*sum(f[j]/r**(j+1) for j in range(28))>1
    # Poisson shifted moments via Touchard/Stirling, not raw moment recurrence.
    row=[1]; moments=[]
    for n in range(60):
        moments.append(row)
        row=[0]+[j*(row[j] if j<len(row) else 0)+row[j-1] for j in range(1,len(row)+1)]
    for k in range(36,60):
        raw=[sum(v*k**j for j,v in enumerate(row)) for row in moments[:k]]
        shifted=lambda s: sum(comb(k-1,j)*s**(k-1-j)*raw[j] for j in range(k))
        assert 200*shifted(3)>=601*shifted(1)
    q=Q(1743,1000); assert (1+1/(60*q+1))**59>q and q*q-q/60>Q(601,200)
    assert Q(5,4)**5<Q(7,4)**2 and Q(5,4)**7<Q(3,2)**4
    a=(Q(1),Q(2),Q(5),Q(14),Q(985,2)); b=(Q(1),Q(1),Q(3),Q(8),Q(915,4))
    assert sum(c*Q(1,5)**j for j,c in enumerate(a,1))==Q(1,2)
    assert sum(c*Q(1,5)**j for j,c in enumerate(b,1))==Q(7,20)
    R=Q(2,5)
    assert substituted_bound(a,Q(1,3))<Q(19,200) and substituted_bound(a,R)<Q(1,5)
    assert substituted_bound(b,R)<Q(3,20)
    for z,bound in ((Q(219,200),Q(299,100)),(Q(1,5),Q(5,4)),(Q(1),Q(3)),(Q(3,20),Q(7,6)),(Q(1,2),Q(5,3)),(Q(103,90),Q(16,5))):
        assert exp_bound(z)<bound
    assert Q(5,4)*Q(3**5,41)*(1+3*sum(f[j]*R**j for j in range(1,5)))<40
    assert 40*Q(5,6)**46<Q(1,100)
    assert Q(7,6)*(1+Q(5,6)*sum(Q(64,25)**k/k for k in range(1,36)))<10**13
    assert 801*100*10**13*Q(25,39)**100<1
    print('independent rational estimates, bootstrap, Poisson PASS',flush=True)

if __name__=='__main__': replay()
