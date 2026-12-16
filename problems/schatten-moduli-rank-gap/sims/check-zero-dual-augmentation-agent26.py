"""High-precision diagnostic of the real rank-one/one-plus-rank-one witness.
The proof is analytic. x is a stationary point near the endpoint optimizer,
not certified as a global maximizer by this script.
"""
import mpmath as mp


def run(p_text):
    p0 = float(p_text)
    mp.mp.dps = max(100, int(12/(2-p0)))
    p=mp.mpf(p_text); r=p/(p-1); q=p/(2-p)
    x=mp.findroot(lambda x: 1/(2*(x+1)) + x**(q-1)/(2*(1+x**q))-x**(p-1)/(1+x**p), (mp.mpf('2.3'),mp.mpf('2.5')))
    b1=x/(1+x**p)**(1/p); b2=1/(1+x**p)**(1/p)
    z1=x**((q-1)/2)/(1+x**q)**(1/r); z2=1/(1+x**q)**(1/r)
    b=(b1+b2)/2; d=(b1-b2)/2
    h=(b1*z1**2+b2*z2**2)/2; k=(b1*z1**2-b2*z2**2)/2
    T=2*mp.sqrt(b*h); delta=b1*b2*z1**2*z2**2/h
    ts=mp.sqrt((1+mp.sqrt(2))/2); ls=1/(2*mp.sqrt(2)*ts)
    alpha=1/(4*ls*ts); gamma=alpha/(4*ls**2)
    y=alpha*delta**(r-1); s=gamma*delta**r
    n1=mp.sqrt(((1-s)*b+s*y)*(1-s)*h)
    n2=mp.sqrt(b*h+(s*b+(1-s)*y)*s*h+2*s*d*k+2*mp.sqrt((s*b1*b2+(1-s)*b*y)*s*b1*b2*z1**2*z2**2))
    gain=(n1+n2)/(1+y**p)**(1/p)-T
    assert gain>0
    print(p_text, 'x=',mp.nstr(x,10),'gain/delta^r=',mp.nstr(gain/delta**r,12),'limit=',mp.nstr(ts/4,12))


if __name__=='__main__':
    for p in ['1.8','1.9','1.95','1.98','1.99','1.995','1.999']:
        run(p)
