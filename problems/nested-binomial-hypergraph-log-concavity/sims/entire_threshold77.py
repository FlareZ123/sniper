#!/usr/bin/env python3
"""Exact rational certificate for A77's effective entire-limit threshold theorem.
No floating point, no factorial of an astronomical parameter d. The analytic
implications and Binet/Poisson identities are established in the manuscript.
"""
from fractions import Fraction as Q
from math import factorial
import argparse


def exp_bounds(x, N=64):
    """For x>=0: partial Taylor sum and geometric bound on its tail."""
    x = Q(x)
    assert 0 <= x < N + 2
    t = s = Q(1)
    for k in range(1, N + 1):
        t *= x / k
        s += t
    tail = t * x / (N + 1) / (1 - x / (N + 2))
    return s, s + tail


def scalar_checks():
    c = Q(499, 500)
    eta = Q(8, 5)
    assert Q(5, 2) <= eta**2
    assert 1 - (Q(22, 7)/64)**2/2 > c
    assert Q(314, 100)*(1-(Q(22, 7)/64)**2/6) > 3
    assert 5*eta/64 <= Q(1, 8)
    assert eta/(6*Q(7, 8)) < Q(31, 100)
    assert Q(5, 2)/(4*Q(7, 8)) < Q(72, 100)
    assert Q(5, 2)*eta/(12*Q(7, 8)) < Q(39, 100)
    assert 1/(360*(Q(2, 5)*c*Q(7, 8))**3) < Q(7, 100)
    delta_max = (Q(31, 100)*125+Q(72, 100)*25+Q(39, 100)*5)/64+Q(7, 100)/64**2
    assert exp_bounds(delta_max)[1] < Q(13, 5)
    assert exp_bounds(Q(63, 10))[0] > 1+Q(1000, 3)
    assert c*Q(1002, 1000)**2 > 1
    assert Q(1002, 1000)*exp_bounds(Q(5, 2)*(1/(8*c)-c/12))[1] < Q(28, 25)
    mu, var = Q(802, 1000), Q(1003, 1000)
    assert eta/(2*c) < mu and 1/c < var
    m1,m2,m3,m4 = map(Q, ['1.29','1.65','3.48','7.31'])
    assert mu**2+var < m2 < m1**2
    assert mu**4+6*mu**2*var+3*var**2 < m4
    assert m2*m4 < m3**2
    A,B,C,D = map(Q, ['.31','.72','.39','.07'])
    w1,w0 = map(Q, ['1.6','1.3'])
    e = (A*m3+B*m2+C*m1)/64+D/64**2
    ew = (A*(w1*m4+w0*m3)+B*(w1*m3+w0*m2)+C*(w1*m2+w0*m1))/64+D/64**2*(w1*m1+w0)
    rel = Q('2.6')*Q('1.003')
    assert Q('1.12')*(rel*e+Q('.003')) < Q('.13')
    assert Q('1.12')*(rel*ew+Q('.003')*(w1*m1+w0)) < Q('.572')
    assert Q(5,2)/(6*c) < Q('.418')
    assert exp_bounds(Q('.418'))[1]/(1-1/exp_bounds(Q('3.6'))[0]) < 2
    assert exp_bounds(Q('.7'))[0] > 2
    assert c/2-Q('1.12')/5 > Q('.27') and c/3 > Q('.27')
    assert c/2-Q('.8')/5 > Q('.27')
    assert exp_bounds(Q('6.75'))[0] > Q(2500,3)
    assert Q('.41')**2*6 > 1
    tail = 6*Q('.41')*Q('.0012')/(2*Q('.27')*5)
    wtail = 6*Q('.41')*Q('.0012')*(w1/(2*Q('.27'))+w0/(2*Q('.27')*5))
    assert tail < Q('.0011') and wtail < Q('.0102')
    assert exp_bounds(4)[0] > 50 and exp_bounds(8)[0] > 1600
    assert exp_bounds(Q('5.25'))[0] > 175
    assert exp_bounds(Q('.4'))[1] < Q(3,2)
    assert Q(3,2)*Q('.4')-Q(1,2) == Q('.1')
    assert c*Q('.15') > Q('.149')
    assert c*Q('.4') > Q('.399')
    assert c*Q('.1') > Q('.099')
    assert Q('.149')-Q('.088')-Q('.01') > Q('.05')
    assert Q('.099')-Q('.01') > Q('.08')
    assert c-Q('.105')-Q('.02') > Q('.87')
    assert Q('.87')-Q('.2')-Q('.01') > Q('.6')
    assert Q('.87')-Q('.012') > Q('.8')
    assert Q('.13')+Q('.0011')+3*Q(1,10**6) < Q('.14')
    assert Q('.572')+Q('.0102')+Q('1.12')/50+3*Q(1,10**6) < Q('.62')
    assert Q('.62')+Q(22,7)*Q('.14')+Q(1,10**6) < Q('1.1')
    assert Q('.65')**2+Q('.75')**2 < 1 and 3*Q('.75')-Q('1.1') > 1
    assert Q('.87')*Q(2,5) > Q(1,8)+Q(1,8*64)
    assert exp_bounds(Q(160,137))[0] > Q(16,5)
    q = Q(5,16)
    assert 2*q/(1-q)+q/(8*(1-q)**2) == Q(120,121) < 1
    q = Q(1,50)
    assert 2*q/(1-q)+q/(1-q)**2 < 1
    assert 2*Q(21,5)+2 < Q(113,10) and Q(113,10)**2 < 128
    assert exp_bounds(Q(113,20))[0] > Q(565,2)
    q = Q(1,200)
    assert 3/(1-3*q)+2/(1-q)+1/(1-q)**2 < 7
    assert 3/(1-3*q)+1/(1-q) < 5
    assert exp_bounds(Q(16,25))[1] < 2
    assert Q(4,3)**64/(9*64**2) > Q(5,4)
    assert Q(4,3)*Q(64,65)**2 > 1
    assert Q(7,5)*Q(11,12)**64 < 1
    assert Q(7,5)*Q(1,2)*Q(5,4) == Q(7,8)
    assert Q(4,7)*Q(2,9)*2**64 > 1
    print('PASS exact scalar inequalities')


def ceildiv(a,b):
    return -((-a)//b)


class LogCert:
    """Integer fixed-point outward bounds; every endpoint is rational."""
    def __init__(self,bits):
        self.bits=bits
        self.S=1<<bits
        self.N=bits//3+10
        self.l2=self.atanh_log(Q(1,3))
        self.l2pi=self.log2pi()

    def atanh_log(self,z):
        assert 0<=z<=Q(1,3)
        S=self.S
        zl=z.numerator*S//z.denominator
        zu=ceildiv(z.numerator*S,z.denominator)
        al=zl*zl//S; au=ceildiv(zu*zu,S)
        tl,tu=zl,zu
        lo=hi=0
        for i in range(self.N):
            lo+=2*tl//(2*i+1); hi+=ceildiv(2*tu,2*i+1)
            tl=tl*al//S; tu=ceildiv(tu*au,S)
        hi+=ceildiv(9*tu,4*(2*self.N+1))
        return lo,hi

    def log(self,x):
        x=Q(x)
        assert x>0
        k=x.numerator.bit_length()-x.denominator.bit_length()
        p=Q(2**k) if k>=0 else Q(1,2**(-k))
        if x<p:
            k-=1; p/=2
        assert p<=x<2*p
        y=x/p
        a,b=self.atanh_log((y-1)/(y+1))
        if k>=0: return a+k*self.l2[0], b+k*self.l2[1]
        return a+k*self.l2[1], b+k*self.l2[0]

    def atan_recip(self,k):
        # Machin arctangents, alternating Taylor with exact next-term bound.
        S=self.S; lo=hi=0; N=self.bits//4+10
        for j in range(N):
            den=(2*j+1)*k**(2*j+1)
            a=S//den; b=ceildiv(S,den)
            if j%2==0: lo+=a; hi+=b
            else: lo-=b; hi-=a
        tail=ceildiv(S,(2*N+1)*k**(2*N+1))
        if N%2==0: hi+=tail
        else: lo-=tail
        return lo,hi

    def log2pi(self):
        a,b=self.atan_recip(5); c,d=self.atan_recip(239)
        pl,pu=16*a-4*d,16*b-4*c
        l,_=self.log(Q(2*pl,self.S)); _,u=self.log(Q(2*pu,self.S))
        return l,u

    def rational_log(self,x):
        a,b=self.log(x)
        return Q(a,self.S),Q(b,self.S)


def params(n):
    return Q((n+1)**n,factorial(n)),Q(n**n,(n+1)**(n+1))


def min_ratio_log_bounds(d,n,ctx):
    """Bound log(M_(d,n)/(d!-1)), for d>=64 and d>2*b_n."""
    b,p=params(n)
    assert d>=64 and d>2*b
    l,u=ctx.rational_log(d)
    lb,ub=ctx.rational_log(b); lp,up=ctx.rational_log(p)
    lpi,upi=map(lambda x:Q(x,ctx.S),ctx.l2pi)
    base_lo=(d+Q(1,2))*l-d+lpi/2
    base_hi=(d+Q(1,2))*u-d+upi/2
    # Binet two-term real Stirling bound; C=d!-1 differs by <1/(2d^4) in log.
    logc_lo=base_lo+Q(1,12*d)-Q(1,360*d**3)-Q(1,2*d**4)
    logc_hi=base_hi+Q(1,12*d)
    q=min(Q(1,200),*(Q(factorial(k)*(n+2)**k,d**k) for k in (8,16,32)))
    # True (n+1)q_actual <1/25; q above is an upper bound.
    err=10*(n+1)*q
    return d*lb+lp-logc_hi-err, d*ub+up-logc_lo+err


def exact_ratio_sign(d,n):
    """Independent integer-only comparison using exact q and two-term bracket."""
    b,p=params(n)
    tn=pow(b.numerator,d)*p.numerator
    td=pow(b.denominator,d)*p.denominator
    qn=pow(n+1,d); qd=pow(n+2,d)
    C=factorial(d)-1
    if tn*(qd-5*(n+1)*qn)>C*td*qd: return 1
    if tn*(qd+10*(n+1)*qn)<C*td*qd: return -1
    return 0


def transition(n):
    b,_=params(n)
    lo=max(63,2*b.numerator//b.denominator)
    hi=max(64,ceildiv(3*b.numerator,b.denominator))
    if hi==64: return 64
    assert lo>=64 and lo<hi
    ctx=LogCert(max(128,2*hi.bit_length()+80))
    while hi-lo>1:
        d=(lo+hi)//2
        l,u=min_ratio_log_bounds(d,n,ctx)
        if l>0: lo=d
        elif u<0: hi=d
        elif d<=100000:
            s=exact_ratio_sign(d,n)
            if s>0: lo=d
            elif s<0: hi=d
            else: raise ArithmeticError((n,d,'narrow unresolved bracket'))
        else: raise ArithmeticError((n,d,'narrow unresolved bracket'))
    # Endpoint replay; lo may be in the analytically safe d<=2b range.
    lhi,uhi=min_ratio_log_bounds(hi,n,ctx)
    assert uhi<0 or (hi<=100000 and exact_ratio_sign(hi,n)==-1)
    if lo>2*b:
        llo,ulo=min_ratio_log_bounds(lo,n,ctx)
        assert llo>0 or (lo<=100000 and exact_ratio_sign(lo,n)==1)
    if hi<=100000:
        assert exact_ratio_sign(hi,n)==-1
        if lo>2*b: assert exact_ratio_sign(lo,n)==1
    return hi


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--max-odd',type=int,default=101)
    args=parser.parse_args()
    scalar_checks()
    last=0
    for n in range(1,args.max_odd+1,2):
        d=transition(n)
        assert d>=last and (n<=3 or d>last)
        print(n,d,flush=True)
        last=d
    print('PASS certified integer transition endpoints through odd index',args.max_odd)

if __name__=='__main__': main()
