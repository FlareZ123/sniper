"""Exact finite resonance and irrational-cancellation checks (Agent 5)."""
from math import gcd,isqrt,lcm
from fractions import Fraction as Q
from itertools import product

def coeff(c,h,e,sig):
    n=h*(2*c-h);m=isqrt(n);assert m*m==n
    t=Q(h,c);x=Q(e,c);y=Q(2*m,c)
    r0=(4*x*(1-t)-2*t)/y
    al=8*t*t-Q(3,2)*t*y-5*t+Q(3,2)*y
    be=Q(3,2)*(1-t)*r0+3*t*t+16*t*x+2*t*y-2*t-Q(3,2)*x*y-5*x-Q(11,4)*y+Q(3,2)+8*sig*t
    return al,be

def divs(n):
    for i in range(1,isqrt(n)+1):
        if n%i==0:
            yield i
            if i*i!=n:yield n//i

def check_rational():
    tested=set()
    print("g sigma c h e m d0 denominator gcd remainder")
    for g,sig,E,scale,a in product((1,5),(0,1),(-1,1),(1,2),(1,3,5,15)):
        if (3*g)%a:continue
        H=scale*a*a
        for c in sorted(divs(g*(25*H*H+24*E*H*(1-2*sig)+73))):
            h=H if sig==0 else 2*c-H
            if c<2 or c%2==0 or not 1<=h<c or gcd(h,c)!=1:continue
            e=E-sig*c;m=isqrt(h*(2*c-h))
            if m*m!=h*(2*c-h):continue
            key=(g,sig,c,h,e,m)
            if key in tested:continue
            tested.add(key)
            al,be=coeff(c,h,e,sig)
            d0=(-e*pow(h,-1,c))%c
            b0=g*(al*d0+be);a0=g*al*c
            den=lcm(a0.denominator,b0.denominator)
            A=a0*den;B=b0*den
            assert A.denominator==B.denominator==1
            q=gcd(int(A),den);rem=int(B)%q
            print(*key,d0,den,q,rem)
            assert rem!=0,key
    assert len(tested)==17
    print("rational tuples",len(tested),"resonances 0")

def check_irrational():
    total=0;positive=[]
    for c in (2,5,10):
        for h in range(1,c):
            n=h*(2*c-h)
            if gcd(c,h)!=1 or isqrt(n)**2==n:continue
            for sig,E in product((0,1),(-1,1)):
                e=E-sig*c
                G0=-10*h*h+24*h*e+32*c*h+32*e*e-8*c*e-11*c*c+sig*(32*c*e+16*c*c)
                assert G0!=0
                t=Q(h,c);K=2-5*(1-t)**2
                lam=(1-2*sig)*t/2+sig
                ratio=-K*lam/Q(G0,4*c*c)
                assert ratio<1,(c,h,e,sig,ratio)
                if ratio>0:positive.append(ratio)
                total+=1
    assert total==28
    assert max(positive)==Q(41,54)
    print("irrational cancellation tuples",total,"positive maximum",max(positive))

if __name__=="__main__":
    check_rational()
    check_irrational()
