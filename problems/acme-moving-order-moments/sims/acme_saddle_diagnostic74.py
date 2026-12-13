#!/usr/bin/env python3
"""Floating-point diagnostics for A74's explicit saddle bounds, not a proof.

Uses the exact cumulant formula at q=1 and q=2, with long numerical k-cutoffs.
For q=2 an independent positive coefficient recurrence checks moderate n.
No numerator coefficients are used in evaluating the bound itself.
"""
import math
import numpy as np
from scipy.optimize import brentq
from scipy.special import gammaln, erfc

POLS = ([1], [1], [1,1], [1,4,1], [1,11,11,1], [1,26,66,26,1])

def stats(q,t,cutoff=50):
    k = np.arange(1, math.ceil(cutoff/t)+1,dtype=float)
    x = k**(q-2)*np.exp(-t*k)
    if q==1:
        c=[0.5*k**j*x for j in range(1,7)]
        w=x*np.exp(-x)/2
    elif q==2:
        z=-np.expm1(-t*k)
        c=[0.5*k**j*x*np.polynomial.polynomial.polyval(x,POLS[j-1])/z**j for j in range(1,7)]
        w=x*z/2
    else:
        # Direct positive series evaluation, no coefficient extraction.
        norm=np.ones_like(k)
        raw=np.zeros((6,len(k)))
        term=np.ones_like(k)
        for m in range(1,100000):
            term *= x*(2*m-1)**(q-1)/(2*m)
            norm += term
            for j in range(1,7): raw[j-1] += term*m**j
            # Diagnostic cutoff; rigorous bounds are in manuscript.
            if np.max(term*m**6)<1e-22: break
        else: raise RuntimeError('m truncation failed')
        raw/=norm
        u=raw[0]
        central=[np.zeros_like(k),np.ones_like(k)]
        for j in range(2,7):
            # Store central[j] below; dummy positions 0 and 1 overwritten.
            val=(-u)**j+j*(-u)**(j-1)*raw[0]
            for i in range(2,j+1): val+=math.comb(j,i)*(-u)**(j-i)*raw[i-1]
            central.append(val)
        v, m3, m4, m5, m6 = central[2:]
        c=[k*u,k**2*v,k**3*m3,k**4*(m4-3*v*v),k**5*(m5-10*v*m3),
           k**6*(m6-15*m4*v-10*m3*m3+30*v**3)]
        w=x/(2*norm**2)
    s=[float(np.sum(y)) for y in c]
    v=c[1]
    return (s,float(np.max(v)),float(np.sum(v*v)),
            float(np.sum(c[3]+3*v*v)),
            float(np.sum(c[5]+15*c[3]*v+10*c[2]**2+15*v**3)),k,w)


def tails(t,h,V,k,w):
    J=max(1,int(math.floor(math.log2(1/t))))
    M=2**J
    assert h<=1/M*(1+1e-12)
    G=2/math.pi**2*np.sum(k[M-1:2*M-1]**2*w[M-1:2*M-1])
    masses=[m*np.min(w[m-1:2*m-1]) for m in (M//2**j for j in range(J))]
    L0=masses[0]/(8*math.pi**2)
    csum=np.cumsum(np.array(masses)/4)
    large=sum(math.pi*2**j/M*math.exp(-csum[j]) for j in range(J-1))+(math.pi/2)*math.exp(-csum[-1])
    dyad=(math.sqrt(V/(2*G))*erfc(h*math.sqrt(G))
          +math.sqrt(V/(2*L0))/M*erfc(math.pi/2*math.sqrt(L0))
          +math.sqrt(2*V/math.pi)*large)
    # Refined deterministic midpoint-Lipschitz envelope.  To keep diagnostics
    # cheap, use the direct all-frequency bound on a block of at most 4000 k.
    # The manuscript permits any subset and any interval mesh.
    if M>2000: return dyad,dyad
    K=min(len(k),max(2*M,64))
    ks, ws=k[:K],w[:K]
    N=max(4096,16*M)
    # The derivative bound improves over a uniform h-cutoff by retaining the
    # exact cosine sum on each interval.  Batched to limit memory.
    step=(math.pi-h)/N
    deriv=np.dot(ks,ws)
    value=0.
    for i in range(0,N,128):
        theta=h+(np.arange(i,min(N,i+128))+.5)*step
        E=(1-np.cos(theta[:,None]*ks[None,:]))@ws
        value+=np.exp(-np.maximum(0,E-deriv*step/2)).sum()*step
    mesh=math.sqrt(2*V/math.pi)*value
    return dyad,min(dyad,mesh)


def bounds(q,n):
    lo=.5*n**(-1/q)
    while stats(q,lo)[0][0]<n: lo/=2
    hi=2*n**(-1/q)
    while stats(q,hi)[0][0]>n: hi*=2
    t=brentq(lambda t:stats(q,t)[0][0]-n,lo,hi,xtol=1e-15,rtol=1e-14)
    (mu,V,K3,K4,K5,K6),vmax,W,S4,S6,k,w=stats(q,t)
    J=max(1,int(math.floor(math.log2(1/t))))
    M=2**J
    B4=S4/24+W/4
    h4=min(1/M,1/math.sqrt(vmax),math.sqrt(V/(4*B4)))
    T4=tails(t,h4,V,k,w)[1]
    E4=12*math.sqrt(2)*B4/V**2+abs(mu-n)*abs(K3)/(2*V**2)+5*K3**2/(24*V**3)+erfc(h4*math.sqrt(V/2))+T4
    A,U,B,C6=abs(K3)/6,abs(K4)/24,abs(K5)/120,S6/8
    # Solve U*h^2 + C6*h^4 <= V/4, using stable positive root.
    root=(V/2)/(U+math.sqrt(U*U+C6*V))
    h6=min(1/M,1/math.sqrt(vmax),math.sqrt(root))
    T6=tails(t,h6,V,k,w)[1]
    coeff=[C6,U*U/2+A*B,B*B/2+U*A*A/2,A**4/24]
    moments=[15,105,945,10395]
    E6=math.sqrt(2)*sum(p*m*(2/V)**j for j,p,m in zip(range(3,7),coeff,moments))
    E6+=math.sqrt(2)*math.exp(-V*h6*h6/4)*(1+12*U/V**2+60*A*A/V**3)+T6
    H=1+K4/(8*V**2)-5*K3*K3/(24*V**3)
    return t,V,H,E4,E6


def q2_logcoef(n):
    sigma=np.zeros(n+1)
    for d in range(1,n+1): sigma[d::d]+=d
    a=np.ones(n+1)
    for i in range(1,n+1): a[i]=np.dot(sigma[1:i+1],a[i-1::-1])/(2*i)
    return math.log(a[n])


def direct_logratio(q,n,t,V):
    if q==1:
        loga=gammaln(2*n+1)-2*gammaln(n+1)-n*math.log(4)
        logF=-.5*math.log(-math.expm1(-t))
    elif q==2:
        loga=q2_logcoef(n)
        k=np.arange(1,math.ceil(50/t)+1)
        logF=-.5*np.log(-np.expm1(-t*k)).sum()
    else:
        # Independent direct polynomial convolution for moderate n.
        a=np.zeros(n+1);a[0]=1
        logF=0.
        for k in range(1,math.ceil(50/t)+1):
            x=k**(q-2)*math.exp(-t*k)
            term=1.;tot=1.;m=0
            while True:
                m+=1;term*=x*(2*m-1)**(q-1)/(2*m);tot+=term
                if term<1e-20:break
            logF+=math.log(tot)
            if k<=n:
                f=np.zeros(n+1);f[0]=1.
                term=1.
                for m in range(1,n//k+1):
                    term*=k**(q-2)*(2*m-1)**(q-1)/(2*m)
                    f[k*m]=term
                a=np.convolve(a,f)[:n+1]
        loga=math.log(a[n])
    return math.exp(loga-n*t-logF+.5*math.log(2*math.pi*V))

if __name__=='__main__':
    print('q n t standardized_coeff Edgeworth E4 E6')
    for q,n in [(1,100),(1.3,100),(1.5,500),(1.8,1000),(2,100),(2,1000),(2,10000)]:
        t,V,H,E4,E6=bounds(q,n)
        z=direct_logratio(q,n,t,V)
        assert abs(z-1)<=E4+1e-7
        assert abs(z-H)<=E6+1e-7
        print(q,n,f'{t:.6g}',f'{z:.9f}',f'{H:.9f}',f'{E4:.6g}',f'{E6:.6g}',flush=True)
    for n in (100000,1000000,100000000):
        # At large n the analytic dyadic envelope alone is used; skip O(n^2)
        # coefficient extraction.  These are numerical bound evaluations.
        t,V,H,E4,E6=bounds(2,n)
        print(2,n,f'{t:.6g}','not extracted',f'{H:.9f}',f'{E4:.6g}',f'{E6:.6g}',flush=True)
