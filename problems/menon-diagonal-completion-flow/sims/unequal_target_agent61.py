"""Unequal diagonal targets: split-clock finite diagnostic, not proof."""
import math
import numpy as np
from scipy.integrate import solve_ivp, quad

def rhs(t,Y,N,A,B,chi,eps):
    p=1-2/N;al=2/N;m=(A+B)/2;d=(A-B)/2
    ls,lh,lf,lp=Y
    s=math.exp(ls); h=chi*math.exp(lh); v=math.exp(lh-ls)
    r=(s+h)/2;q=(s-h)/2
    cp=-math.tanh(lf);cq=-math.tanh(lp)
    x=eps*r*cp;y=eps*q*cq
    a=s**(1+p)*sum(v**(al*j) for j in range(N))
    fs=(m-x)*cp+(d-y)*cq;fh=(m-x)*cp-(d-y)*cq
    return np.array([N*s**p*fs,N*chi*abs(h)**p*fh,
                     -a/r*(m-x),-a/q*(d-y)])

def section(N,A,B,chi,eps,s0=2.,h0=.9,phi=2.3,psi=1.9,delta=.03):
    p=1-2/N;al=2/N;m=(A+B)/2;d=(A-B)/2
    ini=np.array([math.log(s0),math.log(h0),
                  math.log(abs(math.tan(phi/2))),math.log(abs(math.tan(psi/2)))])
    tau=0.
    if min(-math.tanh(ini[2]),-math.tanh(ini[3]))<.8:
        def align(t,y):return min(-math.tanh(y[2]),-math.tanh(y[3]))-.8
        align.terminal=True;align.direction=1
        sol=solve_ivp(lambda t,y:rhs(t,y,N,A,B,chi,eps),(0,100),ini,
                      method='DOP853',rtol=3e-11,atol=2e-12,events=align)
        assert sol.success and len(sol.t_events[0]),sol.message
        ini=sol.y[:,-1];tau=sol.t[-1]
    def lsrhs(ls,yy):
        lh,lf,lp,tau=yy
        v=math.exp(lh-ls)
        r=(1+chi*v)/2;q=(1-chi*v)/2
        cp=-math.tanh(lf);cq=-math.tanh(lp)
        sphys=0. if eps==0 else math.exp(ls+math.log(eps))
        x=sphys*r*cp;y=sphys*q*cq
        fs=(m-x)*cp+(d-y)*cq;fh=(m-x)*cp-(d-y)*cq
        aa=sum(v**(al*j) for j in range(N))
        assert fs>0
        return [chi*v**p*fh/fs,-aa*(m-x)/(N*r*fs),
                -aa*(d-y)/(N*q*fs),math.exp(-p*ls)/(N*fs)]
    L=100. if eps==0 else math.log(A-delta)-math.log(eps)
    sol=solve_ivp(lsrhs,(ini[0],L),[ini[1],ini[2],ini[3],tau],
                  rtol=3e-11,atol=2e-12,method='DOP853')
    assert sol.success
    return np.array([L,sol.y[0,-1],sol.y[1,-1],sol.y[2,-1]]),sol.y[3,-1]

def rankone_clock(N,A,B,u0,eps_u=1e-12):
    p=1-2/N;m=(A+B)/2;d=(A-B)/2;beta=B*A**p
    def fun(logu,Y):
        s,t=Y;u=math.exp(logu);c=(1-u*u)/(1+u*u)
        lam=s**p*(s*c-2*d)
        ds=N*s**(1+p)*(m+d*c-s*(1+c*c)/2)
        return [ds/lam,1/lam-1/beta]
    sol=solve_ivp(fun,(math.log(eps_u),math.log(u0)),[A,0.],
                  rtol=1e-10,atol=1e-12,method='Radau')
    assert sol.success
    return math.log(u0)/beta+sol.y[1,-1]

def predictions(N,A,B,chi,delta=.03,angle=.1):
    p=1-2/N;gamma=(A-B)/(N*A);gp=(A+B)/(N*A);beta=B*A**p;s0=A-delta
    inn,T=section(N,A,B,chi,0.)
    logL=inn[3]+gamma*inn[0];logLphi=inn[2]+gp*inn[0]
    logB0=logL-gamma*math.log(s0)-B/(N*A)*math.log(1-s0/A)
    I=quad(lambda s:(s**p*(s-(A-B))-beta)/(N*s**(1+p)*(A-s)),
           s0,A,epsabs=1e-12)[0]
    offset=rankone_clock(N,A,B,math.tan(angle/2))-(logB0+I)/beta
    return dict(seed_const=logB0,offset=offset,innerC=math.exp(inn[1]),T=T,
                phi_const=logLphi-gp*math.log(s0)+B/(N*A)*math.log(1-s0/A))

def run(N,A,B,chi,eps,angle=.1,delta=.03):
    p=1-2/N;al=2/N;m=(A+B)/2;d=(A-B)/2
    ini,tau=section(N,A,B,chi,eps,delta=delta)
    lp0=ini[3];lf0=ini[2]
    ini[:2]+=math.log(eps)
    def energy(Y):
        ls,lh,lf,lp=Y;s,h=math.exp(ls),chi*math.exp(lh)
        x=(s+h)/2*(-math.tanh(lf));y=(s-h)/2*(-math.tanh(lp))
        return (x-m)**2+(y-d)**2
    def e_stop(t,Y):return energy(Y)-1e-18
    e_stop.terminal=True;e_stop.direction=-1
    def turn(t,Y):return Y[3]-math.log(math.tan(angle/2))
    turn.terminal=False;turn.direction=1
    sol=solve_ivp(lambda t,y:rhs(t,y,N,A,B,chi,1.),
                  (0,100+10*math.log(1/eps)),ini,method='Radau',
                  rtol=2e-9,atol=2e-11,events=[e_stop,turn])
    assert sol.success and len(sol.t_events[0]),sol.message
    assert energy(sol.y[:,-1])<=1.01e-18
    ls,lh,lf,lp=sol.y[:,-1];s=math.exp(ls);h=chi*math.exp(lh)
    z=(s-h)*math.exp(lp)/(1+math.exp(2*lp))
    w=(s+h)*math.exp(lf)/(1+math.exp(2*lf))
    gamma=(A-B)/(N*A);gp=(A+B)/(N*A);beta=B*A**p
    off=None if not len(sol.t_events[1]) else sol.t_events[1][-1]-gamma/beta*math.log(1/eps)
    return dict(c=abs(h)/eps,z=z,w=w/eps**al,t=tau,offset=off,
                seed_log=lp0-gamma*math.log(eps),
                phi_log=lf0-gp*math.log(eps),steps=len(sol.t),E=energy(sol.y[:,-1]))

def chart_check():
    rng=np.random.default_rng(61);mx=0.
    for N in [2,3,4,8]:
        for k in range(100):
            a,b=sorted(rng.uniform(.2,3,2),reverse=True)
            chi=rng.choice([-1,1]);h=chi*b
            ph,ps=rng.uniform(-np.pi,np.pi,2);r=(a+h)/2;q=(a-h)/2
            x=r*np.cos(ph);w=r*np.sin(ph);y=q*np.cos(ps);z=q*np.sin(ps)
            W=np.array([[x+y,z-w],[z+w,x-y]])
            U,S,Vt=np.linalg.svd(W);D=np.diag([W[0,0]-2.,W[1,1]-.7])
            al=2/N;p=1-al
            coeff=sum(np.outer(S**(al*(N-1-j)),S**(al*j)) for j in range(N))
            exact=-(U@(coeff*(U.T@D@Vt.T))@Vt)
            m=1.35;d=.65
            metric=sum(a**(al*(N-1-j))*b**(al*j) for j in range(N))
            ds=N*a**(1+p)*((m-x)*np.cos(ph)+(d-y)*np.cos(ps))
            dh=N*b**(1+p)*((m-x)*np.cos(ph)-(d-y)*np.cos(ps))
            dph=-metric/r*(m-x)*np.sin(ph);dps=-metric/q*(d-y)*np.sin(ps)
            dr=(ds+dh)/2;dq=(ds-dh)/2
            dx=dr*np.cos(ph)-r*np.sin(ph)*dph;dw=dr*np.sin(ph)+r*np.cos(ph)*dph
            dy=dq*np.cos(ps)-q*np.sin(ps)*dps;dz=dq*np.sin(ps)+q*np.cos(ps)*dps
            got=np.array([[dx+dy,dz-dw],[dz+dw,dx-dy]])
            mx=max(mx,np.linalg.norm(got-exact)/max(1,np.linalg.norm(exact)))
    assert mx<1e-12
    return mx

if __name__=='__main__':
    print('chart max relative difference',chart_check())
    for N in [3,4,8]:
        for chi in [1,-1]:
            pred=predictions(N,2.,.7,chi)
            print('N',N,'chi',chi,'prediction',pred)
            for e in [1e-12,1e-24,1e-48]:
                out=run(N,2.,.7,chi,e)
                print('eps',e,out)
                if e==1e-48:
                    assert abs(out['offset']-pred['offset'])<1e-5
                    assert abs(out['seed_log']-pred['seed_const'])<1e-5
                    assert abs(out['phi_log']-pred['phi_const'])<1e-5
                    assert abs(out['c']-pred['innerC'])<1e-6
