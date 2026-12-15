"""Independent high-precision diagnostic, NOT interval certification."""
import mpmath as mp
mp.mp.dps = 65

def moments(T,e,eta,x):
    alpha=2-e; theta=mp.pi/alpha; s=mp.sin(theta); lam=-mp.cos(theta)
    t=(T-eta*theta+x)/s
    a,b=mp.sin(mp.pi*eta)/mp.pi,mp.sin(mp.pi*(eta+e))/mp.pi
    c=mp.cos(mp.pi*alpha); gamma=mp.gamma(1-eta)
    def integrand(v,j):
        w=(v/t)**alpha; den=1+2*c*w+w*w
        z=(-a*(2*c*w+w*w)+b*w)/den
        return mp.exp(-v)*v**(eta+j-1)*z
    r,rv=[gamma*mp.quad(lambda v:integrand(v,j),[0,1,8,mp.inf]) for j in (0,1)]
    g=mp.log(alpha/2)+lam*t-eta*mp.log(t)-mp.loggamma(1-eta)+mp.log1p(r)
    gt=lam-eta/t+(eta*r-rv)/(t*(1+r))
    return g,gt/s

def fold(T,e):
    a,q=coefficients(T)
    def equations(eta,x):
        g,gx=moments(T,e,eta,x)
        return g-mp.log(mp.cos(x)),gx+mp.tan(x)
    eta,x=mp.findroot(equations,(a*e-q*e*e,-mp.pi*e/4),tol=mp.mpf('1e-53'))
    assert max(map(abs,equations(eta,x)))<mp.mpf('1e-50')
    assert eta>0 and abs(x)<mp.mpf('0.2')
    return eta,x

def coefficients(T):
    L=mp.log(T)+mp.euler
    def integ(f):
        return mp.quad(lambda v:mp.exp(-v)*f(v/T),[0,1,8,mp.inf])/T
    I=integ(lambda u:u/(1+u*u)); J=integ(lambda u:u/(1+u*u)**2)
    D=L+I; a=(mp.pi*T/4-mp.mpf('0.5')+J)/D
    def gh(u):
        w=u*u
        return -a*w/(1+w)+w/(1+w)**2
    def deriv_gh(u):
        w=u*u
        return (a*w/(1+w)**2-w*(1-w)/(1+w)**3)*mp.log(u)
    r1=J-a*I
    r2=2*integ(lambda u:((a*(L+mp.log(u))+a*mp.pi*u/2)*gh(u)+deriv_gh(u))/u)
    gDD=-mp.mpf('0.25')+mp.pi*T/4-a*mp.pi**2/4+a*a*mp.pi/T-mp.zeta(2)*a*a+r2-r1*r1
    gxD=mp.pi/4-a/T-integ(gh)
    q=(gxD*gxD-gDD)/(2*D)
    return a,q

def main():
    a,q=coefficients(2*mp.pi)
    assert abs(a-mp.mpf('1.82768173110428086670542525'))<mp.mpf('6e-26')
    assert abs(q-mp.mpf('0.83518525154509786495874025'))<mp.mpf('6e-26')
    print('Independent Laplace endpoint coefficient check: PASS',flush=True)
    for n in (16,64,256,1024):
        T=2*mp.pi*n; L=1+mp.log(T); a,q=coefficients(T)
        assert a>0 and q>0
        assert abs(a-T*mp.si(T)/(2*(mp.euler+mp.log(T)-mp.ci(T))))<mp.mpf('1e-55')
        ratios=[]
        for scale in ('0.05','0.005','0.00005'):
            e=mp.mpf(scale)*L/T; eta,x=fold(T,e)
            normalized=abs(eta-a*e+q*e*e)*L**4/(e*T)**3
            assert normalized<10,(n,scale,normalized)
            ratios.append(normalized)
            if scale=='0.005':
                eta_next,_=fold(T+2*mp.pi,e)
                lam=-mp.cos(mp.pi/(2-e)); s=mp.sin(mp.pi/(2-e))
                spacing=(eta_next-eta)*s*L/(2*mp.pi*lam)
                assert mp.mpf('0.5')<spacing<mp.mpf('2'),(n,spacing)
        print('n=',n,'scaled third-order remainder=',[mp.nstr(r,8) for r in ratios],flush=True)
    print('Growing-index fold regression: PASS (diagnostic, not rigorous)',flush=True)
if __name__=='__main__':
    main()
