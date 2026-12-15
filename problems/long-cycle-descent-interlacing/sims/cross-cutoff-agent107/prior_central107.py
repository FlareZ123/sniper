"""Independent numerical review of the prior coefficient and central lemmas.
Uses collected logarithm coefficients for EVERY cutoff 3..57, unlike the
uncollected medium-cutoff majorant in the reviewed manuscript.
"""
from fractions import Fraction as Q
from math import factorial
from cross_cutoff_bounds import mobius

def exp_upper(x):
    assert 0<=x<256
    return (1-x/256)**(-256)

def coefficient_bounds():
    v,V=Q(4,5),Q(93,100);s=Q(179,200)
    assert v<=s*s and v**58<Q(1,2) and (v/s)**58<Q(1,40)
    assert 117*5*s**58<1 and Q(119,117)*s<1
    # C_k = sum_{i,h|i, h<k, h<i} |sum_{d|i/h,hd>=k} mu(d)|/i * w^(i-h).
    # Use i<300, bound the tail by (k-1)^2 * w^(300-k+1)/(300*(1-w)).
    limit=300
    mu=[0]+[mobius(i) for i in range(1,limit)]
    divs=[[] for _ in range(limit)]
    for d in range(1,limit):
        if mu[d]:
            for i in range(d,limit,d):divs[i].append(d)
    vp=[v**i for i in range(limit+1)];Vp=[V**i for i in range(limit+1)]
    checked=0
    for k in range(3,58):
        c=cc=Q(0)
        for h in range(1,k):
            for j in range(2,(limit-1)//h+1):
                i=h*j
                if i<k:continue
                a=abs(sum(mu[d] for d in divs[j] if h*d>=k))
                if a:c+=Q(a,i)*vp[i-h];cc+=Q(a,i)*Vp[i-h]
        c+=Q((k-1)**2,limit)*v**(limit-k+1)/(1-v)
        cc+=Q((k-1)**2,limit)*V**(limit-k+1)/(1-V)
        if k<=7:
            assert c<Q(672,1000) and cc<Q(1573,1000),(k,c,cc)
            p=[Q(1)]+[Q(0)]*(k-1)
            for m in range(k,20+k):p.append(sum(p[:m-k+1],Q(0))/m)
            block=p[20:20+k]
            assert max(block)/min(block)<=Q(201,200)
        else:
            assert c<Q(365,1000) and cc<Q(255,100),(k,c,cc)
        checked+=1
    assert checked==55
    assert 2*(exp_upper(Q(365,1000))-1)+114*(v/V)**64*(exp_upper(Q(255,100))-1)<Q(971,1000)
    assert Q(201,200)*(exp_upper(Q(672,1000))-1)+14*(v/V)**55*(exp_upper(Q(1573,1000))-1)<1
    print('PASS 55 independently collected coefficient majorants; all three cutoff regimes')

def central():
    n=128;N=n+1;R=Q(63,25);v=Q(4,5);B=Q(2,25)
    assert Q(25,4)*n+10<R*R*N and R*R>Q(25,4)
    assert Q(31,10)**2>Q(3,2)*R*R and Q(31,10)>Q(6,5)*R
    for scale,limit in ((16,Q(4,3)),(8,Q(11,10))):
        val=1+sum(l*Q(scale,scale+l*l-1)**6 for l in (3,5))+scale**6*(Q(1,7**11)+Q(1,20*7**10))
        assert val<limit
    assert (R/v)**2*Q(N,n*(n-1))<B
    assert (R/v)**2*Q(N,(n//2)**2)<Q(4,9)
    assert (R/v)**2*Q(N,(n-2)**2)<Q(1,4)
    assert Q(11,4)**2*(R/v)**2*Q(N,n*n)<Q(16,25)
    assert R*R*N/8<n
    assert Q(25,36)*n*n*N*Q(4,5)**n<Q(1,1000)**2
    assert Q(4,5)*Q((n+1)*(n+2),n*n)<1
    assert Q(10,7)**2>2
    assert (Q(10,7)*Q(8,3)*B+Q(1,1000))/(1-B)<Q(1,3)
    assert 1-Q(11,30)**2>Q(9,10)**2
    assert B*Q(1,3)+Q(10,7)*Q(4,3)*B+Q(1,1000)<Q(1,5)<Q(7,15)
    print('PASS central-region rational margins and threshold propagation')

if __name__=='__main__':coefficient_bounds();central()
