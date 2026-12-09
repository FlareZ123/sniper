#!/usr/bin/env python3
"""Exact certificate: mixed-radix canonical shifted-power monoids and 3-coin envelopes.
No external libraries. All calculations, including the analytic ascent test, are integer-only.
"""
from math import gcd, prod

# (k, forced prime powers {prime: modulus}, residual modulus E, J, expected g)
CASES = [
 (23, {}, 47, 1, 8567371),
 (24, {5:5,7:7,13:13}, 1, 1, 16814145),
 (28, {5:5,29:29}, 1, 1, 270287352),
 (30, {7:7,11:11,31:31}, 1, 1, 1074191777),
 (32, {5:5,17:17}, 1, 1, 4345501416),
 (33, {}, 23, 1, 8963438166),
 (36, {5:5,7:7,13:13,19:19,37:37}, 73, 20, 6428025720),
 (40, {5:25,11:11,41:41}, 1, 1, 1099609146489),
 (43, {}, 431, 1, 8816501677718),
 (48, {5:5,7:7,13:13,17:17}, 97, 1, 281475351863958),
 (60, {5:25,7:7,11:11,13:13,31:31,61:61}, 1, 1, 1152921528970036361),
 (72, {5:5,7:7,13:13,19:19,37:37,73:73}, 1, 1, 4722366685111065455138),
 (80, {5:25,11:11,17:17,41:41}, 1, 1, 1208932126779464113502522),
 (84, {5:5,7:49,13:13,29:29,43:43}, 1, 1, 19342817983999856074946887),
 (96, {5:5,7:7,13:13,17:17,97:97}, 193, 1, 79228163061393952030481284396),
 (108, {5:5,7:7,13:13,19:19,37:37,109:109}, 73, 1, 324518553785930621822495961143640),
 (144, {5:5,7:7,13:13,17:17,19:19,37:37,73:73}, 55969, 1, 22300745198531626909486496327078131738928361),
 (156, {5:5,7:7,13:169,53:53,79:79,157:157}, 313, 1, 91343852333256487041135798391608780968744964517),
 (180, {5:25,7:7,11:11,13:13,19:19,31:31,37:37,61:61,181:181}, 73, 1, 1532495540865892344755389680522637435601708948847998267),
]

def prime(p):
    return p>=2 and all(p%d for d in range(2,1+__import__('math').isqrt(p)))

def high_residue(a,b,m,J):
    shifts=[divmod(b*j,m) for j in range(J+1)]
    endpoints={m-1}|{r-1 for h,r in shifts if r}
    return max(min(a*j-h+v-r for j,(h,r) in enumerate(shifts) if r<=v)
               for v in endpoints)

def low_max(a,b,m,J):
    T=J*b-1
    shifts=[divmod(b*j,m) for j in range(J)]
    qs={T//m}|{h+d for h,r in shifts for d in (-1,0) if 0<=h+d<=T//m}
    if T//m>0:qs.add(T//m-1)
    best=-1;ts=[]
    for q in sorted(qs):
        vm=min(m-1,T-m*q)
        vs={vm}|{r-1 for h,r in shifts if 0<r<=vm}
        for v in vs:
            t=m*q+v
            val=min(a*j+(t-b*j)//m+(t-b*j)%m for j in range(J) if b*j<=t)
            if val>best:best=val;ts=[t]
            elif val==best:ts.append(t)
    return best,sorted(ts)

def certify(k,T,E,J,expected):
    P=lambda z:z**k-1
    Q=2**k; D=gcd(P(2),P(3)); a=P(2)//D; b=P(3)//D; m=Q+1; F=a*b-a-b
    assert D==E*prod(T.values()) and gcd(E,prod(T.values()))==1
    assert gcd(a,b)==1 and P(4)==D*m*a and P(6)%D==0
    for p,f in T.items():
        assert prime(p) and p>=5 and f%p==0
        x=f
        while x%p==0:x//=p
        assert x==1 and k%(f//p*(p-1))==0 and P(p)%f==f-1
    f5=T.get(5,1); period=f5*E
    assert gcd(f5*P(5),E)==1
    caps={p:f-1 for p,f in T.items()};caps[5]=period-1
    J0=sum(caps.values()); X=sum(caps[p]*P(p) for p in caps)
    inv=pow(f5*P(5),-1,E) if E>1 else 0
    invb=pow(b,-1,a)
    def rep(r):
        w=sum((-r%f)*P(p) for p,f in T.items())
        w+=f5*((r-w)*inv%E)*P(5)
        assert (r-w)%D==0 and 0<=w<=X
        return w
    def in_H(u):return u>=b*(u*invb%a)
    # All carry replacements and small generators; larger generators use F.
    for p in caps:
        W=(caps[p]+1)*P(p);w=rep(W)
        assert in_H((W-w)//D)
    z=2
    while P(z)<=X+D*F:
        W=P(z);w=rep(W)
        assert in_H((W-w)//D),(k,z)
        z+=1
    # Exact low-region and strict high-region bound.
    L=b*(a*J+a-1);R0=L+P(6)//D-1
    assert L>F
    qmax=R0//(a*m);cj=high_residue(a,b,m,J);lmax,ts=low_max(a,b,m,J)
    assert len(ts)==1 and qmax+cj<lmax
    t=ts[0];u=b*(a-1)+a*t;s=X+D*u
    assert u<=R0
    maximum=J0+a-1+lmax
    assert maximum==expected
    # Exact lower witness: enumerate every congruent forced-prime count.
    rs=[(s,0)]
    for p in sorted([p for p in T if p!=5],reverse=True):
        rr=[]
        for R,cost in rs:
            assert R<P(2*p)
            assert R%T[p]==1  # maximal coefficient f-1 times -1
            for n in range(T[p]-1,R//P(p)+1,T[p]):
                rr.append((R-n*P(p),cost+n))
        rs=rr
    rr=[]
    for R,cost in rs:
        assert R<P(7) and R%D==(period-1)*P(5)%D
        assert D//gcd(D,P(5))==period
        for n in range(period-1,R//P(5)+1,period):
            rr.append((R-n*P(5),cost+n))
    vals=[]
    for R,cost in rr:
        assert R<P(6) and R%D==0
        U=R//D;c=U*invb%a;t0=(U-b*c)//a
        if t0<0:continue
        val=c+min(a*j+(t0-b*j)//m+(t0-b*j)%m for j in range(t0//b+1))
        vals.append(val+cost)
    assert vals and min(vals)==maximum
    # Grouped interval extensions. A jump uses q copies of a coin <= current width.
    A=X+D*L;R=R0;n=0;groups=0
    target=((16*k)**k+X+D-1)//D
    while D*R-A+1<(16*k)**k:
        w=R-L+1;z=2;chosen=None
        while P(z)<=D*w:
            if P(z)%D==0:chosen=z
            z+=1
        assert chosen is not None
        nxt=chosen+1
        while P(nxt)%D!=0:nxt+=1
        needed=min(P(nxt)//D,target)
        coin=P(chosen)//D
        jump=max(1,(needed-w+coin-1)//coin)
        assert 0<coin<=w and jump>0
        R+=jump*coin;n+=jump;groups+=1
    h=0
    while 2*k*k**h<=(446*k**6+1)*(k-1)**h:h+=1
    # Bennett term bound is strictly <6k^2+10k, using ln k<k, ln6<2.
    high=J0+a-1+qmax+cj+n+max(h,6*k*k+10*k)
    assert high<maximum and D*R-A+1>6*k*k+10*k
    assert D*R-A+1>=(16*k)**k
    print('PASS', k, 'g',maximum,'unique t',t,'high',high,'groups',groups,'shifts',n,'ascent',h)
    return maximum

if __name__=='__main__':
    results={k:certify(k,T,E,J,expected) for k,T,E,J,expected in CASES}
    # A second adjacent decrease, independent of any exact k=35 computation.
    k=35;Q=2**k;a=Q-1;b=3**k-1;D=gcd(a,b);s=Q*a
    assert s<4**k-1 and s//b<a//D
    assert Q>results[36]
    print('PASS g(1,35)>=',Q,'>',results[36],'=g(1,36)')
