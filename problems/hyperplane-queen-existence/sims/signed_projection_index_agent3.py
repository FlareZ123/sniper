from fractions import Fraction as Q
from math import comb
from itertools import product, combinations
from collections import Counter

def reciprocal(n, degree):
    B = [Q(comb(n,j+1),n) if j+1<=n else Q(0) for j in range(degree+1)]
    R = [Q(1)]
    for k in range(1,degree+1):
        R.append(-sum(B[j]*R[k-j] for j in range(1,k+1)))
    return R

def primes(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0:n//=p
        p+=1
    if n>1:yield n

def lambda_min(n,d):
    v=1
    for p in primes(n):
        v*=p**(d-1 if p==2 else (2*d-2)//(p-1))
    return v

def check_coefficients(n,d):
    R=reciprocal(n,2*d-2); L=lambda_min(n,d)
    if n%2:
        assert all((L*r).denominator==1 for r in R)
    else:
        mod=2**(d-1)
        j=2*d-2
        a=R[j]*2**j
        assert a.denominator%2==1
        c=(-1)**(j-d+1)*(L//2**(d-1))*a.numerator*pow(a.denominator,-1,mod)%mod
        for j in range(1,2*d-1):
            v=-L*R[j]
            if j>=d:v-=Q(c*(-1)**(j-d),2**(j-d+1))
            assert v.denominator==1,(n,d,j,L,c,v)
    for p in primes(L):
        l=L//p
        if p==2:
            assert (l*R[d-1]).denominator%2==0
        else:
            assert any((l*r).denominator%p==0 for r in R)

def signed_witness(n,d):
    assert lambda_min(n,d)==1
    B=[comb(n,j+1) for j in range(n)]
    R=reciprocal(n,2*d-1)
    F=Counter({(0,)*d:n})
    for k in range(1,d+1):
        q=[-int(R[j]) for j in range(1,2*k)]
        assert all(R[j].denominator==1 for j in range(1,2*k))
        coeff=B+[0]*(2*k)
        coeff[0]-=n
        for j,t in enumerate(q,1):
            for i,b in enumerate(B):coeff[i+j]-=t*b
        assert not any(coeff[:2*k])
        h=[0]*n
        for j,c in enumerate(coeff[2*k:]):
            if not c:continue
            for i in range(j+1):h[(i+k)%n]+=c*comb(j,i)*(-1)**(j-i)
        h=[a-h[0] for a in h]
        assert all(h[i]==h[-i%n] for i in range(n))
        for I in combinations(range(d),k):
            anchor=I[0]
            for t,wt in enumerate(h):
                if not wt:continue
                for shifts in product((-1,0,1),repeat=k):
                    x=[0]*d;x[anchor]=t;w=wt*(-1)**(k+1)
                    for i,s in zip(I,shifts):
                        x[i]=(x[i]+s)%n
                        if s==0:w*=-2
                    F[tuple(x)]+=w
    F={x:w for x,w in F.items() if w}
    for v in product((-1,0,1),repeat=d):
        if not any(v):continue
        counts=[0]*n
        for x,w in F.items():counts[sum(a*b for a,b in zip(x,v))%n]+=w
        assert counts==[1]*n,(v,counts)
    return len(F),sum(abs(w) for w in F.values()),min(F.values()),max(F.values())

if __name__=='__main__':
    for n in range(2,81):
        for d in range(2,13):check_coefficients(n,d)
    print('869 exact coefficient tests passed')
    for n,d in [(7,3),(49,3),(11,4),(13,5),(35,2)]:
        print(n,d,signed_witness(n,d))
