"""Numerical illustration only: high-order drift switch vs diagonal and asymptotic constants.
Proof uses holomorphic coefficient asymptotics, not these computations.
Requires mpmath. Run python pf_rank_switch_agent53.py [orders...]."""
import mpmath as mp
import sys
mp.mp.dps = 65

def coeff(q,E,N):
    c=[mp.mpf(1)]
    for j in range(1,N+1):
        c.append(((E-1)*q*c[-1]+(E*q**(3-j)*c[-2] if j>=2 else 0))/(q**j-1))
    return c

def entire(q,E,z,k=0):
    c=coeff(q,E,35)
    return sum(c[j]*mp.fac(j)/mp.fac(j-k)*z**(j-k) for j in range(k,len(c)))

def edge(q,E,N):
    c=coeff(q,E,N)
    h=[mp.mpf(1)]
    for j in range(1,N+1):
        h.append(sum((-1)**(i-1)*c[i]*h[j-i] for i in range(1,j+1)))
    n=N-2
    hh=[sum(h[i]*h[j-i] for i in range(j+1)) for j in range(n+1)]
    b=sum((-1)**i*c[i]*q**(-i)*hh[n-i] for i in range(n+1))
    return h[-1], h[-2], b

qc,zc=mp.findroot(lambda q,z:(entire(q,q,z),entire(q,q,z,1)),(mp.mpf('3.678'),mp.mpf('-.6')))
E=qc
ce=mp.diff(lambda ee:entire(qc,ee,zc),E)
cq=mp.diff(lambda q:entire(q,E,zc),qc)
czz=entire(qc,E,zc,2)
czzz=entire(qc,E,zc,3)
K=-2*ce/(zc**2*czz); g=-zc*czzz/(3*czz)
H=zc**2*czz/2; rho=-1/zc
G=1+cq/ce
B=2*mp.pi**2*(qc-1)*rho*H/entire(qc,E,zc/qc)
D2=zc**2*((qc-1)*qc*zc-1)*entire(qc,E,zc/qc)/((qc-1)*(qc+1))
a2=-D2/ce
print('qc, zc, kappa, g, 1-E_*prime:',*[mp.nstr(x,20) for x in [qc,zc,K,g,G]])
print('asymptotic constants diag shift, drift gap, a2:',*[mp.nstr(x,20) for x in [mp.pi**2/(K*G),B/G,a2]])
for R in [int(x) for x in sys.argv[1:]] or [20,40,80,160]:
    L=R+1-g
    guess=qc-mp.pi**2/(K*G*L**2)
    def f(q,E):
        h,hprev,b=edge(q,E,R)
        return h/hprev, E-q-(E-1)*hprev/b
    diag=mp.findroot(lambda q:f(q,q)[0],(guess,guess+mp.mpf('0.0001')))
    drift,ed=mp.findroot(f,(diag-B/(G*L**3),diag),tol=mp.mpf('1e-50'))
    print(R,'diag',mp.nstr(diag,20),'drift',mp.nstr(drift,20),'scaled diag/gap',mp.nstr((qc-diag)*L**2,16),mp.nstr((diag-drift)*L**3,16),'deltaE',mp.nstr(ed-drift,10),flush=True)
