#!/usr/bin/env python3
"""Exact rational enclosures for first-root quadratic coefficients at a=2.
The analytic reduction and absolute tail bound are in quadratic-endpoints-agent86.md.
No external numerical libraries or floating-point decisions.
"""
from fractions import Fraction as Q
from math import factorial
from ci_si86 import (PI, GAMMA, LN2, add, sub, mul, neg, scale, exact,
                     positive_power, log_unit_interval, round_out)


def inv(a):
    assert a[0]*a[1]>0
    return 1/a[1],1/a[0]


def div(a,b):
    return mul(a,inv(b))


def sq(a):
    u,v=a
    if u<=0<=v:
        return Q(0),max(u*u,v*v)
    return min(u*u,v*v),max(u*u,v*v)


# Exact decimal grid for the input constants; the intervals widen outwards.
S=10**30
P=round_out(PI,S)
G=round_out(GAMMA,S)
LHALF=round_out(log_unit_interval(scale(P,Q(1,2))),S)
LPI=round_out(add(LN2,LHALF),S)
INPUTS=[
    (3141592653589793238462643383279,3141592653589793238462643383280),
    (577215664901532860606509878916,577215664901532860606512090752),
    (451582705289454864726195229894,451582705289454864726195229896),
    (1144729885849400174143427351352,1144729885849400174143427351355),
]
for actual, target in zip((P,G,LHALF,LPI), INPUTS):
    assert Q(target[0],S)<=actual[0]<=actual[1]<=Q(target[1],S)

K=30
R=Q(22,7)
TAIL=40*(K+1)**4*R**(2*K)/factorial(2*K)
assert Q(K+2,K+1)**4*R*R/Q((2*K+1)*(2*K+2))<Q(1,2)
assert TAIL<Q(1,10**33)


def coeff(b,q):
    t=scale(P,Q(1,2)) if b==1 else P
    lt=LHALF if b==1 else LPI
    H=[Q(0)]; J=[Q(0)]
    for i in range(1,2*K+2):
        H.append(H[-1]+Q(1,i))
        J.append(J[-1]+Q(1,i*i))
    fa=faa=fat=exact(0)
    for k in range(K):
        n=2*k+b
        psi=sub(exact(H[n-1]),G)
        psi1=sub(scale(sq(P),Q(1,6)),exact(J[n-1]))
        A=sub(scale(lt,k),scale(psi,k+q))
        w=scale(positive_power(t,2*k),Q((-1)**k,factorial(n-1)))
        fa=add(fa,mul(w,A))
        faa=add(faa,mul(w,sub(sq(A),scale(psi1,(k+q)**2))))
        fat=add(fat,mul(w,div(scale(add(scale(A,2),exact(1)),k),t)))
    fa=round_out(add(fa,(-TAIL,TAIL)),S)
    faa=round_out(add(faa,(-TAIL,TAIL)),S)
    fat=round_out(add(fat,(-TAIL,TAIL)),S)
    ft=exact(-1) if b==1 else neg(inv(t))
    ftt=exact(0) if b==1 else scale(inv(sq(t)),2)
    c=div(fa,ft)
    d=neg(div(add(sub(faa,scale(mul(c,fat),2)),mul(sq(c),ftt)),scale(ft,2)))
    return round_out(c,S),round_out(d,S)


def main():
    rows=[
        ('beta=1',1,0,(-129291555236964,-129291555236963),(297319368603204,297319368603205)),
        ('beta=2',2,0,(1041685811636407,1041685811636408),(2291122102369329,2291122102369330)),
        ('beta=a',2,1,(-810251240346059,-810251240346058),(502419047202228,502419047202229)),
    ]
    for name,b,q,cb,db in rows:
        c,d=coeff(b,q)
        for actual, bracket in ((c,cb),(d,db)):
            assert Q(bracket[0],10**15)<actual[0]<=actual[1]<Q(bracket[1],10**15)
        print(name,'c interval',tuple(int(v*S) for v in c))
        print(name,'d interval',tuple(int(v*S) for v in d))
    print('PASS: all three strict 15-decimal brackets, input boxes, and tail verified exactly')

if __name__=='__main__': main()
