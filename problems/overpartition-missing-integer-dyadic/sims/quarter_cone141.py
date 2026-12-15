#!/usr/bin/env python3
"""Exact all-m quarter-cone and valuation partition checks."""
from math import isqrt


def divisors(n):
    a=[]
    for d in range(1,isqrt(n)+1):
        if n%d==0:
            a.append(d)
            if d*d!=n:a.append(n//d)
    return a


def literal(m):
    N=1<<m
    return sum(0<2*v+a<2*((N-v*v)//a)
        for v in range(-isqrt(N-1),isqrt(N-1)+1) if v%2
        for a in divisors(N-v*v) if a%2)


def layers(n):
    N=1<<n
    z=2*isqrt(N) if n%2==0 else 0
    rows=[]
    for j in range((n+1)//2):
        r=n-2*j; H=1<<r; Q=1<<(j+2); P=1<<(2*j+2)
        plus=minus=excluded=total=0
        for t in range(1,isqrt(H-1)+1,2):
            for e in divisors(H-t*t):
                c=(H-t*t)//e
                assert e%2==c%2==1
                total+=1
                minus+=c<Q*t
                excluded+=c>Q*t
                plus+=0<c-P*e<Q*t
        assert minus+excluded==total
        delta=n-3*j-2
        if r==1:assert (plus,minus,excluded)==(0,1,0)
        if r>=2 and delta<=0:assert plus==excluded==0 and minus%2==0
        if delta>0 and r>=max(2*delta+2,3*delta):
            assert plus==0 and excluded==fixed(delta,r)
        rows.append((j,r,delta,plus,minus,excluded,total))
    return z,rows


def fixed(delta,r):
    return sum((pow(2,r,f)-w*w)%f==0
        for w in range(1,1<<delta,2)
        for f in range(1,(1<<delta)//w+1,2) if w*f<1<<delta)


def test_series(limit):
    D=[0,0]
    for r in range(1,isqrt((limit+1)//2)+1):
        for i,d in enumerate((4*r-3,4*r-1)):
            for v in range(2*r*r,limit+2,d):D[i]^=1<<v
    T=0
    for c in range(1,isqrt(2*limit)+1,2):
        for n in range(c*(c+1)//2,limit+1,c):T^=1<<n
    U=D[1]^(D[0]>>1);prod=0
    for n in range(isqrt(2*limit)+1):prod^=U<<(n*(n+1)//2)
    assert (prod^T)&((1<<(limit+1))-1)==0
    C=0
    for j in range(isqrt((limit+1)//2)+1):
        C^=D[0]<<(2*j*j+3*j);C^=D[1]<<(2*j*j+j)
    for n in range(1,min(1000,limit)+1):
        N=2*n
        exact=sum(0<2*v+a<2*((N-v*v)//a)
            for v in range(-isqrt(N-1),isqrt(N-1)+1) if v%2
            for a in divisors(N-v*v) if a%2)
        assert ((C>>n)&1)==exact%2,(n,exact)
    return [(C>>(1<<(m-1)))&1 for m in range(1,limit.bit_length())]


def endpoints():
    for n in range(2,19):
        for j in range(n//2):
            r=n-2*j; H=1<<r;Q=1<<(j+2)
            for e in range(1,64,2):
                L=Q*e//2
                roots=[w for w in range(1,2*e,2) if (w*w-H)%e==0]
                def A(X):
                    if X<=0:return 0
                    q,s=divmod(isqrt(X-1),2*e)
                    return q*len(roots)+sum(w<=s for w in roots)
                E=A(H+L*L)-(1<<j)*len(roots)
                P=A(H-L*L)-A(H)+(1<<j)*len(roots) if L*L<H else 0
                ws=[w for w in range(1,isqrt(H-1)+1,2) if (w*w-H)%e==0]
                assert E==sum(Q*w*e<H-w*w for w in ws)
                assert P==sum(0<H-w*w-L*L<Q*w*e for w in ws)
    print('Exact endpoint formulas pass n<=18, e<=63')

if __name__=='__main__':
    endpoints()
    for m in range(2,21):
        n=m-2; z,rows=layers(n); B=literal(m)
        assert z+sum(x[3]+x[4] for x in rows)==B
        assert (B-(n%2)-sum(x[3]+x[5] for x in rows if x[1]>=2 and x[2]>0))%2==0
        print(m,B,B%2,flush=True)
    for r in range(1,101):
        assert fixed(1,r)%2==1
        assert fixed(2,r)%2==(r%2==0)
        assert fixed(3,r)%2==((r%2==0)+(r%4==0)+(r%3==0))%2
    print('B parities from the q-series:',test_series(1<<15))
    print('QUARTER CONE TESTS PASS')
