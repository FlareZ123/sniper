#!/usr/bin/env python3
"""Directed-decimal enclosure of the r=2 critical backward-orbit series.
No third-party packages. Analytic premises and tail bound are proved in
../im-results/explicit-boundary-constant-agent2.md, sections 5-6.
"""
from decimal import Decimal as D, Context, ROUND_FLOOR, ROUND_CEILING
L=Context(prec=75,rounding=ROUND_FLOOR)
H=Context(prec=75,rounding=ROUND_CEILING)
ONE=D(1); TWO=D(2); THREE=D(3); EIGHT=D(8); TWELVE=D(12)

def ipow(ctx,x,n):
    y=ONE
    for _ in range(n):
        y=ctx.multiply(y,x)
    return y

def step(ul,uh,vl,vh):
    nl=L.subtract(ul,vh); nh=H.subtract(uh,vl)
    if nl<=0:
        return nl,nh,vl,vh
    return (nl,nh,L.multiply(vl,L.subtract(ONE,nh)),
            H.multiply(vh,H.subtract(ONE,nl)))

def critical_v_bounds(ul,uh):
    # Both bounding polynomials increase on [0,1].
    lower=L.subtract(L.subtract(L.divide(ipow(L,ul,2),TWO),
                     H.divide(ipow(H,ul,3),TWELVE)),
                     H.divide(ipow(H,ul,4),EIGHT))
    upper=H.add(H.subtract(H.divide(ipow(H,uh,2),TWO),
                     L.divide(ipow(L,uh,3),TWELVE)),
                     H.divide(ipow(H,uh,4),EIGHT))
    return lower,upper

def classify(x,N):
    ul=uh=ONE; vl=vh=x
    for n in range(N+1):
        if uh<=0:
            return 1,n
        if ul<=0:
            return 0,n
        a,b=critical_v_bounds(ul,uh)
        if vh<a:
            return -1,n
        if vl>b:
            return 1,n
        ul,uh,vl,vh=step(ul,uh,vl,vh)
    return 0,N

def bound_S(xl,xh,N):
    ul=uh=ONE; vl=xl; vh=xh
    for _ in range(N):
        ul,uh,vl,vh=step(ul,uh,vl,vh)
        assert 0<ul<=uh<=1
    assert uh<=D('0.5')
    # Decimal ln is correctly rounded to nearest; widen each endpoint.
    def loglo(x): return L.next_minus(L.ln(x))
    def loghi(x): return H.next_plus(H.ln(x))
    # T decreases on 0<u<=1. Its log term is negative.
    tl=L.add(L.divide(TWO,uh),L.multiply(H.divide(TWO,THREE),loglo(uh)))
    th=H.add(H.divide(TWO,ul),H.multiply(L.divide(TWO,THREE),loghi(ul)))
    sl=L.subtract(tl,D(N+2)); sh=H.subtract(th,D(N+2))
    err=H.multiply(D(5),uh)
    return L.subtract(sl,err),H.add(sh,err),ul,uh

def main():
    xl=D('0.399524667096799464'); xh=D('0.399524667096799469')
    cl=classify(xl,120000); ch=classify(xh,120000)
    assert cl[0]==-1 and ch[0]==1
    print('critical shoot bracket',xl,xh,'tests',cl,ch)
    sl,sh,ul,uh=bound_S(xl,xh,16000)
    assert D('-0.002033')<sl<=sh<D('-0.000776')
    print('u_16000 interval:',ul,uh)
    print('S interval:',sl,sh)
    print('PASS: critical shot and series enclosure')

if __name__=='__main__':
    main()
