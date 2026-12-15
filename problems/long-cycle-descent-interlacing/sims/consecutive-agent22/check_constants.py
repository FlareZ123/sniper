"""Exact rational inequalities for the complete corrected-interlacing proof.
Also independently rechecks all numeric estimates in the cited Zuo E(4/5)<1 lemma.
No floating point is used in any assertion.
"""
from fractions import Fraction as Q
from math import isqrt


def mobius(n):
    mu=[1]*(n+1)
    for p in range(2,n+1):
        if any(p%d==0 for d in range(2,isqrt(p)+1)):
            continue
        for j in range(p,n+1,p): mu[j]*=-1
        for j in range(p*p,n+1,p*p): mu[j]=0
    return mu


def exp_upper(x):
    assert 0<=x<256
    return (1-x/256)**(-256)


def zuo_bound():
    # Prior lemma, rechecked from its TeX proof. See manuscript appendix.
    v,V,s=Q(4,5),Q(93,100),Q(179,200)
    assert v<=s*s and v**58<Q(1,2) and (v/s)**58<Q(1,40)
    assert 117*5*s**58<1 and Q(119,117)*s<1
    def large_C(w,u):
        assert w<=u*u and w**200<Q(1,2)
        z=Q(0)
        for j in range(8,200):
            I=[d for d in range(1,j+1) if j%d==0 and d%4 and d%9]
            z+=sum((w**(j-j//d)/j for d in I if d>1),Q(0))
            z+=sum((w**(2*j-j//d) for d in I),Q(0))/(2*j*(1-w**8))
        return z+Q(3,2)*u**200/(1-u)
    assert large_C(v,s)<Q(365,1000)
    assert large_C(V,Q(193,200))<Q(255,100)
    assert 2*(exp_upper(Q(365,1000))-1)+114*(v/V)**64*(exp_upper(Q(255,100))-1)<Q(971,1000)
    mu=mobius(199)
    def small_C(k,w):
        z=Q(0)
        for i in range(2,200):
            for h in range(1,min(k,i)):
                if i%h:continue
                a=sum(mu[d] for d in range(1,i//h+1) if (i//h)%d==0 and h*d>=k)
                z+=Q(abs(a),i)*w**(i-h)
        return z+Q((k-1)**2,200)*w**(200-(k-1))/(1-w)
    for k in range(3,8):
        assert small_C(k,v)<Q(672,1000)
        assert small_C(k,V)<Q(1573,1000)
        p=[Q(1)]+[Q(0)]*(k-1)
        for m in range(k,20+k):p.append(sum(p[:m-k+1],Q(0))/m)
        w=p[20:20+k]
        assert max(w)/min(w)<=Q(201,200)
    assert Q(201,200)*(exp_upper(Q(672,1000))-1)+14*(v/V)**55*(exp_upper(Q(1573,1000))-1)<1
    print('PASS independent Zuo coefficient-bound constants')


def central():
    n,N=128,129;R,v=Q(63,25),Q(4,5);B=Q(2,25)
    assert Q(25,4)*n+10<R*R*N and R*R>Q(25,4)
    assert Q(31,10)**2>Q(3,2)*R*R and Q(31,10)>Q(6,5)*R
    C=1+3*Q(16,24)**6+5*Q(16,40)**6+16**6*(Q(1,7**11)+Q(1,20*7**10))
    T=3*Q(8,16)**6+5*Q(8,32)**6+8**6*(Q(1,7**11)+Q(1,20*7**10))
    assert C<Q(4,3) and T<Q(1,10)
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
    assert Q(9,10)-Q(1,10)-Q(1,3)==Q(7,15)
    assert B*Q(1,3)+Q(10,7)*Q(4,3)*B+Q(1,1000)<Q(1,5)<Q(7,15)
    print('PASS central-region rational margins')


def exterior():
    # e^2>7, e^4>50; e<11/4 and pi>31/10 are standard elementary bounds.
    from math import factorial
    assert sum(Q(2)**j/factorial(j) for j in range(6))>7
    assert sum(Q(4)**j/factorial(j) for j in range(9))>50
    n=128
    assert n>=100 and Q(n,18)>4 and Q(n,4)>16
    r=Q(4,3)
    S=r/(1-r/2)+sum(2*r**j/(j*(1-(r/2)**j)) for j in range(2,9))
    assert S<21
    assert all(j-1<=2**((j+1)//2) for j in range(2,9))
    e=Q(1152,39)*3**21*Q(3,4)**(n+1)
    assert (n+3)*e<Q(1,100)
    assert Q(3,4)*Q(n+4,n+3)<1
    d=lambda q:Q(5,4*q)**5
    E=lambda q:2*q*d(q)/(1-d(q))
    assert d(2)<Q(1,10) and E(2)+E(3)<Q(1,2) and E(3)+E(4)<Q(1,5)
    a=Q(1,50);T=2*(a/(1-a)**2+2*a/(1-a))
    assert T==Q(296,2401)
    for small in (True,False):
        ratio=Q(1,50) if small else Q(1,7)
        assert (Q(39,64) if small else Q(231,256))*Q(99,100)>Q(89,64)*Q(101,100)*(2*ratio+T)
        assert Q(9,10)*(Q(1,2) if small else Q(4,5))>Q(11,10)*Q(3,2)*(2*ratio+T)
    print('PASS exterior-region rational margins')


if __name__=='__main__':
    zuo_bound();central();exterior()
