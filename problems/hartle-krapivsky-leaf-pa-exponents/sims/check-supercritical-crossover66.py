"""Diagnostic, not a premise of the analytic proof. Requires mpmath."""
import mpmath as mp
mp.mp.dps = 55

def quantities(h, k, p, base=None):
    a=1-h; b=(1+mp.sqrt(1+4*a*a))/2; beta=b/h
    base=k if base is None else base
    x=p*b/base; z=mp.exp(x)
    xi=mp.sqrt(h*h/4-a*(z-1))
    alpha=2*xi/((a+1)/2+xi); u=1-alpha
    shape=(b+a*h/2)/(2*xi)+a/2
    def ff(v):
        w=shape*mp.exp(v/mp.sqrt(shape)); E=w/(alpha*k)
        if E>=1: return mp.mpf(0)
        correction=k*(mp.log1p(-E)-mp.log1p(-u*E))+w-a*mp.log1p(-u*E)
        return mp.exp(shape*mp.log(w)-w-mp.loggamma(shape)-mp.log(shape)/2+correction)
    integral=mp.quad(ff,[-30,-12,-6,-2,0,2,6,12,30])
    F=x-mp.log((a+1)/2+xi)
    logM=(mp.log(b/(2*xi))+mp.loggamma(k+a)-mp.loggamma(a)-mp.loggamma(k+1)
          +(a-shape)*mp.log(alpha)+mp.loggamma(shape)-shape*mp.log(k)
          +k*F+mp.log(integral))
    return logM, integral

if __name__=='__main__':
    g=(1+mp.sqrt(5))/2
    for h in map(mp.mpf,['0.04','0.02','0.01','0.005','0.002']):
        a=1-h; b=(1+mp.sqrt(1+4*a*a))/2; beta=b/h
        kap=mp.mpf(4); k0=mp.nint(kap/h**3); scale=k0/beta
        D=2*a*(b+a*h/2)*b/(k0*h**3)*(1-mp.log(h*k0/(beta+a)))
        logm0,corr=quantities(h,k0,mp.mpf(0))
        res=[]
        for p in map(mp.mpf,['-1','1','3']):
            logmz,_=quantities(h,k0,p)
            logmgf=logmz-logm0-p*k0/scale-p*D
            res.append((str(p),float(logmgf),float(p*p*g*g/kap)))
        print('h=',float(h),'k=',int(k0),'gamma_correction=',float(corr),
              'target=',float(mp.exp(-g*g/kap)),'centered_logmgf:',res,flush=True)
