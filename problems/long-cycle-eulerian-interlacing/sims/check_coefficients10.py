"""Independent exact collected coefficient majorants via explicit log terms."""
from fractions import Fraction as Q
from math import gcd


def mu_sieve(n):
    mu=[1]*(n+1); is_prime=[True]*(n+1); mu[0]=0
    for p in range(2,n+1):
        if is_prime[p]:
            for i in range(p,n+1,p):
                is_prime[i]=False; mu[i]=-mu[i]
            for i in range(p*p,n+1,p*p):mu[i]=0
    return mu


def upper_exp(x):
    return (1-x/256)**(-256)


def main():
    # On a log term z^(j*r) q^(j/d), the transformed loss is j*r-j/d.
    # Its coefficient is mu(d)/(j*r). Accumulate integer numerators on the
    # common denominator i=j*r, not the author's h-divisor reconstruction.
    T=300; mu=mu_sieve(T-1); v=Q(4,5); V=Q(93,100)
    cells=[{} for _ in range(T)]
    vp=[v**d for d in range(T)]; Vp=[V**d for d in range(T)]
    for k in range(T-1,2,-1):
        for r in range(1,(T-1)//k+1):
            i=k*r
            for d in range(1,k+1):
                if k%d or not mu[d] or (d==1 and r==1):continue
                h=k//d; loss=i-h
                cells[i][loss]=cells[i].get(loss,0)+mu[d]
        if k>57:continue
        c=cv=Q(0)
        for i in range(k,T):
            for loss,a in cells[i].items():
                if a:
                    assert 2*loss>=i and i-loss<k
                    c+=Q(abs(a),i)*vp[loss];cv+=Q(abs(a),i)*Vp[loss]
        for y in (v,V):
            bound=Q((k-1)**2,T)*y**(T-k+1)/(1-y)
            if y==v:c+=bound
            else:cv+=bound
        if k<=7:
            assert c<Q(672,1000) and cv<Q(1573,1000)
            p=[Q(1)]+[Q(0)]*(k-1)
            for n in range(k,20+k):p.append(sum(p[:n-k+1])/n)
            assert max(p[20:])/min(p[20:])<=Q(201,200)
        else:
            assert c<Q(365,1000) and cv<Q(255,100)
    assert Q(201,200)*(upper_exp(Q(672,1000))-1)+14*(v/V)**55*(upper_exp(Q(1573,1000))-1)<1
    assert 2*(upper_exp(Q(365,1000))-1)+114*(v/V)**64*(upper_exp(Q(255,100))-1)<Q(971,1000)
    print('PASS 55 independent collected-log majorants, exact tail bounds and initial recurrence blocks')
if __name__=='__main__':main()
