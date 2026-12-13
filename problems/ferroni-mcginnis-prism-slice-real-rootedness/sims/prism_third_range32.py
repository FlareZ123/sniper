"""Exact rational certificate for two uniform linear free-coordinate ranges.
Only integer arithmetic, Fraction and isqrt. All strict inequalities checked
on closed cells, using the monotonicity bounds in the companion manuscript.
"""
from fractions import Fraction as F
from math import isqrt
PI=F(157,50); B=F(201,200); ETA=F(2,3)
GRID=1000; SCALE=10**9

def sqrtlo(x):
    assert x>=0
    return F(isqrt((x.numerator*SCALE*SCALE)//x.denominator),SCALE)

def sqrthi(x):
    return sqrtlo(x)+F(1,SCALE)

def factors(w,l,h):
    Z=(2*w/PI)**2
    d1=1-Z*h*h
    d2=1-Z*max(h*h,1-l*l)
    assert d1>0 and d2>0,(w,l,h,d1,d2)
    return 1+ETA*(1/d1-1),1+ETA*(1/(d1*d2)-1)

def fcap(U,c0,c1,a):
    return (sqrthi(a*a-4*a*c0*U+4*U*U)+2*c1*U-a)/2

def positive(T,N,S,rho,kind,l,h):
    if kind=='unit1': U=2*(S-l);a=1
    elif kind=='unit2':
        U=2*h
        if l>0: U=min(U,(1+F(4,N))/(2*l))
        a=1
    elif kind=='no-unit': U=2/(l+sqrtlo(l*l+1-F(1,N)));a=2
    else: U=2*(F(10,7)-l)
    d=1-B*h*T*U
    assert d>0,(kind,l,h,d)
    w=T*U/d;E1,E2=factors(w,l,h)
    cap=rho*U*U if kind=='small' else fcap(U,l,h,a)
    return B*h*h*w*w*E1+T*cap/(d*d)*E2

def negative(T,N,S,rho,kind,l,h):
    if kind=='unit': U=2*(S+h);a=1
    elif kind=='no-unit':
        D=1-F(1,N)
        U=2*(sqrthi(h*h+D)+h)/D;a=2
    else: U=2*(F(10,7)+h)
    w=T*U/(1+l*T*U);E1,E2=factors(w,l,h)
    wstar=min(w,1/(2*l)) if l>0 else w
    cap=(rho*U if kind=='small' else fcap(U,-h,-l,a)/U)*wstar*(1-l*wstar)
    return B*h*h*w*w*E1+cap*E2

def run(T,N,S,k0):
    assert S*S>1+F(1,N)
    assert 1+F(4,k0)<=B
    rho=F(N-2,k0)
    for sign,fn,kinds in [("+",positive,['unit1','unit2','no-unit','small']),('-',negative,['unit','no-unit','small'])]:
        for kind in kinds:
            vals=[]
            for i in range(GRID):
                l,h=F(i,GRID),F(i+1,GRID)
                z=fn(T,N,S,rho,kind,l,h)
                assert z<F(3,4),(T,sign,kind,i,float(z))
                vals.append(z)
            vmax=max(vals); ceil10000=(10000*vmax.numerator+vmax.denominator-1)//vmax.denominator
            print(f'T={T} N={N} sign={sign} case={kind}: {GRID} PASS, upper <= {ceil10000}/10000')
if __name__=='__main__':
    run(F(1,3),30,F(61,60),1000)
    run(F(7,20),100,F(201,200),10000)
