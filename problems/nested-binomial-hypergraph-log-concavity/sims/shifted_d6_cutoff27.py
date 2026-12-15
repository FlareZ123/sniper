#!/usr/bin/env python3
"""Exact six-edge moving-edge certificate, all N=t+1>=512.
Uses the interval/series primitives of shifted_d5_cutoff15.py (pinned
Git blob 9ea76075b11cc81e30738dbd00191b7f12bdafb0). No float sign decisions.
See shifted-d6-complete-agent27.md for analytic truncation and transport.
"""
from fractions import Fraction as Q
from math import comb, isqrt
import argparse
import shifted_d5_cutoff15 as C

D,N0,J,P,B,TERMS=6,512,56,384,1600,400
C.D,C.N0,C.J,C.P,C.B=D,N0,J,P,B
C.S=1<<B
C.Z=(0,0); C.ONE=(C.S,C.S); C.CZ=(C.Z,C.Z); C.CO=(C.ONE,C.Z)
C.TAIL=1<<(B-62); C.DEN=[comb(P,j) for j in range(P+1)]
C.PI=C.sub(C.mulq(C.atan_inv(5),16),C.mulq(C.atan_inv(239),4))
C.COS=C.mulq(C.sqrt(C.rat(3)),1,2); C.SIN=C.rat(1,2)
S,Z,ONE=C.S,C.Z,C.ONE
rat,add,sub,mulq,mul,div,sqrt=C.rat,C.add,C.sub,C.mulq,C.mul,C.div,C.sqrt

def expi(a):
    assert 0<=a[0] and a[1]<400*S
    t=s=ONE
    for n in range(1,1025):t=mulq(mul(t,a),1,n);s=add(s,t)
    return(s[0],s[1]+2*mulq(mul(t,a),1,1025)[1])

def node(j):
    v=Q(104720*j+43633,100000); a=Q(866025,1000000)*v-Q(5,6)
    return v,a

def f_series(v,a,k,derivs):
    term=C.scalar(ONE); out=[C.scalar(ONE)]+[C.zero() for _ in range(derivs)]
    for n in range(1,TERMS+1):
        sh=D-k
        if sh*n>P:break
        for _ in range(k):term=C.linmul(term,Q(n-1,N0))
        for _ in range(D):term=C.lindiv(term,a/N0)
        fac=-v**D/Q(n**k*N0**sh)
        term=[Z]*sh+[mulq(c,fac) for c in term[:P+1-sh]]
        out[0]=[add(x,y) for x,y in zip(out[0],term)]
        m=1
        for l in range(1,derivs+1):
            m*=D*n-l+1
            out[l]=[add(x,mulq(y,m)) for x,y in zip(out[l],term)]
    for l in range(1,derivs+1):
        for _ in range(l):out[l]=C.linmul(out[l],a/N0)
        out[l]=[mulq(c,(D*v)**(-l)) for c in out[l]]
    return out

def sqlo(x):
    A=1<<40
    return Q(isqrt(x.numerator*A*A//x.denominator),A)
def sqhi(x):return sqlo(x)+Q(1,1<<40)

def transport_integral():
    # Rigorous upper Riemann sum for exact paired-chord integral, r>=1/8.
    q=Q(173205081,10**8); ql=Q(173205080,10**8)
    assert ql**2<3<q**2
    total=Q(0); m=128
    for i in range(m//8,m):
        a,b=Q(i,m),Q(i+1,m)
        hi=1+b*b+q*b
        if 2*b<=ql:lo=1+b*b-q*b
        elif 2*a>=q:lo=1+a*a-q*a
        else:lo=Q(1,4)
        f=(hi**2*sqhi(hi)/(lo*sqlo(lo))+hi**2/(1+a*a)+1)/3
        total+=f*(1/a-1/b)
    assert total<50
    return total

def check_residual():
    from collections import defaultdict
    def clean(p):return {k:v for k,v in p.items() if v}
    def plus(*ps):
        out=defaultdict(int)
        for p in ps:
            for k,v in p.items():out[k]+=v
        return clean(out)
    def times(p,q):
        out=defaultdict(int)
        for (i,j),v in p.items():
            for (k,l),w in q.items():out[i+k,j+l]+=v*w
        return clean(out)
    def derivative(p):return {(i,j-1):v*j for (i,j),v in p.items() if j}
    p=q={(0,0):1}
    for l in range(6):
        def step(u,a):
            return plus(times({(0,1):2,(0,2):-2},derivative(u)),
                        times(plus(a,{(0,1):2*l}),u))
        p=step(p,{(0,0):-5,(1,1):12,(0,1):-5})
        q=step(q,{(0,0):-5,(1,0):12,(0,1):-5})
    lhs=plus(p,times({(0,6):-1},q))
    rows=[(4,4,[725760]),(3,3,[-483840,-1209600,-483840]),
          (2,2,[255024,457632,973728,457632,255024]),
          (1,1,[-89376,-114408,-224112,-293328,-224112,-114408,-89376]),
          (0,0,[15625,11980,27615,23960,43240,23960,27615,11980,15625])]
    residual={(i,j+k):v for i,j,vs in rows for k,v in enumerate(vs)}
    rhs=times(times({(0,0):1,(0,1):1},{(0,k):(-1)**k*comb(3,k) for k in range(4)}),residual)
    assert lhs==rhs
    assert [Q(sum(abs(v) for v in vs),725760) for _,_,vs in rows]==[Q(1),Q(3),Q(119,36),Q(19,12),Q(5,18)]

def check_constants():
    check_residual()
    I=transport_integral()
    r=Q(1,9); xi=53
    inv=(1+r)**5*sum((1+r)**j for j in range(6))/6*(1+Q(5,12*xi))**5/(1-Q(5,N0))
    assert inv<Q(13,5)
    assert (1+Q(1,8))**5/(1-Q(1,8))**3<1+Q(14,8)
    residual=sum(c/Q(xi)**i for i,c in enumerate([Q(1),Q(3),Q(119,36),Q(19,12),Q(5,18)]))/(1-Q(5,N0))
    assert residual<Q(107,100)
    assert Q(35,24)*Q(107,100)*(Q(1,53)+Q(42,512)+14*Q(3,8)/424)<Q(18,100)
    assert 6*((1+Q(13,250))*Q(expi(rat(Q(18,100)))[1],S)-1)<Q(8,5)
    lower=8000*xi**3*sum(Q(c*S,expi(rat(a*xi))[0]) for c,a in [(15,Q(59,100)),(85,Q(7,10)),(2250,Q(1)),(394,Q(21,10))])
    assert lower<Q(1,100)
    assert Q(95,100)**5*Q(195,100)<Q(1618,1000)
    assert Q(1619,1000)+Q(1,20)*(2-Q(1618,1000))<Q(164,100)
    assert Q(1,2)*(Q(1732,1000)-1)+Q(5,2)*(Q(1732,1000)-Q(164,100))>Q(59,100)
    assert Q(60)/(1-Q(52,256))<76
    assert Q(60)*Q(52,256)/(1-Q(52,256))<16
    assert 6*16+3*Q(76)**2/256/(1-Q(76,256))<193
    assert (Q(260,256)/(1-Q(76,256)))**5<7
    assert 193+5*Q(3,10)/(1-Q(3,10))+Q(5,2)*Q(52,256)/(1-Q(52,256))<196
    assert Q(3,10)**6<Q(24,100)**5 and Q(3,10)<Q(4,5)**5
    assert 5*Q(4,5)/(1-Q(24,100))/(1-Q(52,256))-3*Q(1732,1000)<Q(85,60)
    assert Q(7)*2**24*Q(expi(rat(193))[1],S)+20*Q(expi(rat(196))[1],S)+720*2**24*Q(expi(rat(85))[1],S)<2**320
    term=Q(1)
    for n in range(1,TERMS+2):term*=(76*Q(256+n-1,256*n))**6
    assert 2*(6*(TERMS+1))**5*term<Q(1,2**350)
    assert (76*Q(256+TERMS+1,256*(TERMS+2)))**6*Q(TERMS+2,TERMS+1)**5<Q(1,2)
    for j in range(1,J+1):
        v,a=node(j); assert Q(147,100)<v<60 and 0<a<52
    v,a=node(J);assert v/(1+a/N0)>53 and v/(N0+a)<Q(1,9)
    assert 3*v/(1-(Q(5,6)+Q(1,1000))/N0)<Q(314159,100000)*(J+1+Q(5,12))
    print('analytic scalar bounds and symbolic residual PASS; chord integral upper <50',flush=True)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--first',type=int,default=1);ap.add_argument('--last',type=int,default=J);ap.add_argument('--constants-only',action='store_true');args=ap.parse_args()
    check_constants()
    if args.constants_only:return
    assert 1<=args.first<=args.last<=J
    for j in range(args.first,args.last+1):
        v,a=node(j); f=f_series(v,a,D,D-1 if j==J else 0)
        b=mulq(C.PI,2*v); M=div(expi(mulq(C.COS,6*v)),mul(sqrt(rat(6)),mul(mul(b,b),sqrt(b))))
        assert M[0]>S
        h=f[0][:]
        for k,c in [(5,-15),(4,85),(3,-225),(2,274),(1,-120)]:h=[add(x,mulq(y,c)) for x,y in zip(h,f_series(v,a,k,0)[0])]
        C.positive([mulq(div(x,M),(-1)**j) for x in h],f'edge {j}')
        if j==J:
            amp,vs=C.modes(v,a,j)
            for l in range(D):
                delta=[sub(div(x,M),y) for x,y in zip(f[l],vs[l])]
                for sign in [-1,1]:C.positive([add(mulq(x,1,50),mulq(y,sign)) for x,y in zip(amp,delta)],f'mismatch {l} {sign}')
    print('CERTIFICATE PASS',args.first,args.last,flush=True)

if __name__=='__main__':main()
