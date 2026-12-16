"""Scaled saddle-centered exact quadrature for the supercritical endpoint.
Diagnostic only; requires mpmath. Tilt parameters are restricted to positive xi^2.
"""
import mpmath as mp
mp.mp.dps = 65

def logmass(h,k,p,K):
    a=1-h; b=(1+mp.sqrt(1+4*a*a))/2
    x=p*b/K; z=mp.exp(x); xi2=h*h/4-a*(z-1)
    if xi2<=0: raise ValueError('tilt outside real-root regime')
    xi=mp.sqrt(xi2); d=(1+a)/2+xi
    alpha=2*xi/d; u=1-alpha; j=(b+a*h/2)/(2*xi)+a/2
    B=j*(1+u)+k*alpha-a*u; A=(j-a)*u
    E=2*j/(B+mp.sqrt(B*B-4*A*j))
    y0=mp.log(alpha*k*E)
    H=k*E/(1-E)**2-(k+a)*u*E/(1-u*E)**2
    const=mp.loggamma(j)
    def phase(y):
        E=mp.exp(y)/(alpha*k)
        if E>=1: return -mp.inf
        return j*y-const+k*mp.log1p(-E)-(k+a)*mp.log1p(-u*E)
    peak=phase(y0); sqrtH=mp.sqrt(H)
    R=mp.quad(lambda v:mp.exp(phase(y0+v/sqrtH)-peak),[-30,-12,-6,-2,0,2,6,12,30])
    logR=peak-mp.log(sqrtH)+mp.log(R)
    return (mp.log(b/(2*xi))+mp.loggamma(k+a)-mp.loggamma(a)-mp.loggamma(k+1)
      +(a-j)*mp.log(alpha)+mp.loggamma(j)-j*mp.log(k)+k*(x-mp.log(d))+logR)

if __name__=='__main__':
    g=(1+mp.sqrt(5))/2
    for h in map(mp.mpf,['0.001','0.0001','0.00001']):
        a=1-h; b=(1+mp.sqrt(1+4*a*a))/2; beta=b/h
        K=mp.nint(mp.sqrt(h)/h**3); kap=K*h**3; c=g*g/kap; s=K/beta
        D=2*a*(b+a*h/2)*b/kap*(1-mp.log(h*K/(beta+a)))
        logN=beta*mp.log(h*K)-mp.loggamma(beta+a)+mp.loggamma(a)
        for u in [-2,-1,0]:
            k=mp.nint(K+s*c*u); logm0=logmass(h,k,mp.mpf(0),K)
            row=[float((logN+mp.log(s)+logm0)/c)]
            for p in map(mp.mpf,['-1','1','2']):
                logmz=logmass(h,k,p,K)
                row.append(float((logmz-logm0-p*k/s-p*D)/c))
            print('h',float(h),'K',int(K),'c',float(c),'u',u,'rate/mgfs',row,
                  'targets',[-1-u,1,1,4],flush=True)
