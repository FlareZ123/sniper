"""Exact rational zero-resonance and exceptional second-order cancellation certificate."""
from fractions import Fraction as F
from math import gcd,isqrt,lcm
from itertools import product

def divisors(n):
    out=set()
    for i in range(1,isqrt(n)+1):
        if n%i==0:out.update((i,n//i))
    return sorted(out)

def G0(c,h,e,sig):
    return -10*h*h+24*h*e+32*c*h+32*e*e-8*c*e-11*c*c+sig*(32*c*e+16*c*c)

def G(c,h,e,m,sig):
    D0=2*e*(c-h)-c*h
    return (2*m*m*D0*(8*h-6*e-11*c)+3*(c-h)*(m*m*(c*c-4*e*e-4*e*c)-D0*D0)
            +2*m**3*G0(c,h,e,sig)+4*m**4*(10*h+8*e-6*c))

def coeff3(f):
    C=f(0);A=(f(1)+f(-1)-2*C)//2;B=f(1)-A-C
    assert f(2)==4*A+2*B+C
    return A,B,C

def roots(A,B,C):
    if A==0:
        if B==0:
            assert C!=0
            return []
        return [-C//B] if C%B==0 else []
    D=B*B-4*A*C
    if D<0:return []
    r=isqrt(D)
    if r*r!=D:return []
    return sorted({v//(2*A) for v in [-B+r,-B-r] if v%(2*A)==0})

def alpha_beta_num(c,h,e,m,sig):
    D0=2*e*(c-h)-c*h
    an=16*h*h*m-10*c*h*m+6*(c-h)*m*m
    bn=3*(c-h)*D0+m*(6*h*h+32*h*e-4*c*h-10*c*e+3*c*c+16*sig*c*h)+m*m*(-11*c+8*h-6*e)
    return an,bn

def check_zero_resonance():
    branches=0;zero=[];res=[];prime=[]
    for c in divisors(11125):
        if c<2:continue
        for h in range(1,c):
            if gcd(c,h)!=1:continue
            n=h*(2*c-h);m=isqrt(n)
            if m*m!=n:continue
            for sig in (0,1):
                branches+=1
                for e in roots(*coeff3(lambda e:G(c,h,e,m,sig))):
                    zero.append((c,h,e,m,sig))
                    # Even allowing composite d in required class and either possible g.
                    d0=(-e*pow(h,-1,c))%c;an,bn=alpha_beta_num(c,h,e,m,sig)
                    for g in (1,5):
                        D=2*m*c*c
                        if (g*(an*d0+bn))%gcd(g*an*c,D)==0:res.append((c,h,e,m,sig,g))
    print('rational candidates',branches,'gamma zeros',len(zero),'resonances',len(res))
    print('zeros',zero,'resonances',res)
    assert not res

def check_exceptional():
    count=0;test=[];cancellations=[]
    for c in (2,5,10):
        for h in range(1,c):
            if gcd(c,h)!=1:continue
            n=h*(2*c-h);m=isqrt(n);rat=m*m==n
            for sig in (0,1):
                if rat:
                    # gamma=G/(8*m^3*c^2), K lambda=-P H/(2 c^3)
                    A,B,C=coeff3(lambda e:G(c,h,e,m,sig));den=8*m**3*c*c
                    P=3*c*c-10*c*h+5*h*h;H=(1-2*sig)*(h+m)+2*c*sig
                else:
                    # rational part gamma=G0/(4 c^2), rational part K lambda=-P H/(2 c^3)
                    A,B,C=coeff3(lambda e:G0(c,h,e,sig));den=4*c*c
                    P=3*c*c-10*c*h+5*h*h;H=(1-2*sig)*h+2*c*sig
                kl=-F(P*H,2*c**3)
                # Any cancellation requires |gamma|<=|kl|; exact bound |A| e^2-|B| |e|-|C|>den|kl|.
                assert A!=0
                b=1
                while abs(A)*b*b-abs(B)*b-abs(C)<=den*abs(kl) or 2*abs(A)*b<=abs(B):b+=1
                for e in range(-b+1,b):
                    gamma=F(A*e*e+B*e+C,den)
                    if gamma!=0:
                        U=-kl/gamma
                        if U.denominator==1 and U>0:cancellations.append((c,h,e,sig,U))
                count+=1;test.append((c,h,sig,rat,b))
    print('exceptional branches',count,'max offset bound',max(x[-1] for x in test),'cancellations',cancellations)
    print('bounds',test)
    assert not cancellations
if __name__=='__main__':
    check_zero_resonance();check_exceptional()
