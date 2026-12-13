"""Numerical diagnostics for the CR degree-conditional Gaussian theorem.
Uses mpmath; quadrature is diagnostic only (the proof is analytic).
"""
import mpmath as mp
mp.mp.dps=50

def diagnostic(k,s=mp.mpf('1')):
    a=(mp.pi/4)**(mp.mpf(1)/3)
    w0=a*k**(-mp.mpf(1)/3)
    Q=k*w0*w0
    c=a**-2
    sigma2=32/(3*mp.pi**2)
    def weight(u):
        if u<=0 or not mp.isfinite(u): return mp.mpf(0)
        w=w0*u
        return u*mp.exp(3*Q-k*mp.log1p(w*w)-mp.atan(1/w)/w)/(-mp.expm1(-mp.pi/w))
    def z(u): return mp.sqrt(Q)*(u**-2-1)
    cuts=[0,mp.mpf('.25'),mp.mpf('.5'),mp.mpf('.8'),1,mp.mpf('1.2'),2,4,mp.inf]
    I=mp.quad(weight,cuts)
    ez=mp.quad(lambda u:weight(u)*z(u) if u>0 and mp.isfinite(u) else 0,cuts)/I
    ez2=mp.quad(lambda u:weight(u)*z(u)**2 if u>0 and mp.isfinite(u) else 0,cuts)/I
    mean=c*k**(mp.mpf(2)/3)*(1+ez/mp.sqrt(Q))
    var=(c/a)**2*k*(ez2-ez*ez)-mean
    y=mp.exp(-s/mp.sqrt(k))
    def tilted(u):
        if u<=0 or not mp.isfinite(u): return mp.mpf(0)
        w=w0*u; x=1+w*w
        phase=mp.arg(1-x*y+1j*w)
        phi1=mp.pi/2+mp.atan(w)
        return weight(u)*mp.exp((phase-phi1)/w+s*c*k**(mp.mpf(1)/6))
    transform=mp.quad(tilted,cuts)/I
    return ((mean-c*k**(mp.mpf(2)/3))/mp.sqrt(k),var/(sigma2*k),transform/mp.exp(s*s*sigma2/2))

if __name__=='__main__':
    for k in (100,1000,10000,100000,1000000):
        print(k, *(mp.nstr(x,12) for x in diagnostic(k)),flush=True)
