#!/usr/bin/env python3
"""Rigorous two-transition certificate for Mouaden, section 8 question (1).

Run with Python 3.12 and python-flint 0.9.0. All proof decisions use exact
rational endpoints and Arb inclusion arithmetic. No floating-point optimizer
or sampled-value assumption enters a passing certificate.

Mathematical argument: see mouaden-finite-analyticity.md and the accompanying
certificate note. This checks two disjoint nu bands, not the entire parameter
line. A pass establishes at least two nondifferentiability points, not that
there are exactly two in the full domain.
"""
from fractions import Fraction as Q
from math import factorial
from flint import arb as A, arb_poly, ctx

ctx.prec = 2048
N = 288
T = 30
rho = A(13)/10
M = A.pi()**2/3 - A(37)/12
M1 = 4*A(3).zeta()-A(25)/6
ORDER = 3

def ar(q):
    if isinstance(q,Q):
        return A(q.numerator)/q.denominator
    return A(q)

def exact(x):
    return Q(str(x))

def f_and_g(t):
    z=(-t).exp()
    w=1-z
    P=t**3/6-t**2+2*t-A(25)/3
    Q0=A(25)/6+13*t/12
    li2=z.polylog(2)
    li3=z.polylog(3)
    v=M*t-M1+2*t*li2+4*li3+z*P+z*z*Q0
    vp=M-2*li2+2*t*w.log()+z*(t*t/2-2*t+2-P)+z*z*(A(13)/12-2*Q0)
    P0=t**3/6-2*t*t+7*t-A(43)/3
    Q1=13*t/3+A(37)/3
    sigma=2*t*z/w+z*P0+z*z*Q1
    sigp=2*z/w-2*t*z/w**2+z*(t*t/2-4*t+7-P0)+z*z*(A(13)/3-2*Q1)
    f=(w**3*sigp-3*z*w*w*sigma+3*z*(1-z*z)*vp-z*(1+4*z+z*z)*v)/w**4
    return f,t*z

def cheb_coefficients():
    # Chebyshev roots, exact DCT formula. Inclusion rounding occurs at every op.
    cf=[A(0) for _ in range(N)]
    cg=[A(0) for _ in range(N)]
    pi=A.pi()
    for j in range(N):
        x=(pi*(2*j+1)/(2*N)).cos()
        t=T*(1+x)/2
        f,g=f_and_g(t)
        c0,c1=A(1),x
        cf[0]+=f
        cg[0]+=g
        cf[1]+=f*c1
        cg[1]+=g*c1
        for k in range(2,N):
            c0,c1=c1,2*x*c1-c0
            cf[k]+=f*c1
            cg[k]+=g*c1
    for c in (cf,cg):
        c[0]/=N
        for k in range(1,N):
            c[k]*=A(2)/N
    return cf,cg

def interpolation_error(j):
    # Both f and g are bounded in modulus by 10^9 on the scaled Bernstein
    # ellipse rho=13/10.  Proof is in the certificate note.  Each Chebyshev
    # mode k>=N aliases to +/- a mode of lower degree or to zero at the nodes.
    # Markov: |T_k^(j)|<=k^(2j) on [-1,1].  Geometric ratio bound follows
    # from (k+1)/k <= (N+1)/N.
    rr=(A(N+1)/N)**(2*j)/rho
    assert rr<1
    return 4*A(10**9)*(A(2)/T)**j*A(N)**(2*j)*rho**(-N)/(1-rr)

def chebder(c):
    # Derivative in physical t, x=2t/T-1.
    n=len(c)-1
    d=[A(0) for _ in range(n)]
    d[n-1]=2*n*c[n]
    if n>=2:
        d[n-2]=2*(n-1)*c[n-1]
    for k in range(n-3,-1,-1):
        d[k]=d[k+2]+2*(k+1)*c[k+1]
    d[0]/=2
    return [v*(A(2)/T) for v in d]

def monomial(c):
    # In x=t/T, i.e. polynomial T_k(2x-1).
    X=arb_poly([-1,2])
    t0,t1=arb_poly([1]),X
    p=t0*c[0]+t1*c[1]
    for k in range(2,N):
        t0,t1=t1,2*X*t1-t0
        p+=t1*c[k]
    return p

def prepare():
    cf,cg=cheb_coefficients()
    errors=[interpolation_error(j) for j in range(ORDER+2)]
    limits=([A(1)/10,A(1)/2,A(2),A(4),A(8)],
            [A(1)/2,A(11)/10,A(21)/10,A(31)/10,A(41)/10])
    for c,lim in zip((cf,cg),limits):
        d=c
        for j,b in enumerate(lim):
            bound=sum((abs(v) for v in d),A(0))+errors[j]
            assert bound<b,("derivative norm",j,bound,b)
            print("norm",j,bound.str(10),"<",b.str(10),flush=True)
            if j<ORDER+1:
                d=chebder(d)
    f,g=monomial(cf),monomial(cg)
    # Positivity of f on 0<t<=1. Source f(0)=0, f'(0)=1/3;
    # |f''|<=2 proves positivity through t=1/8.
    # Cover [1/8,1] with exact intervals of width <=1/100.
    assert A(1)/3-A(2)/8>0
    for k in range(88):
        lo=Q(1,8)+Q(k,100)
        if lo>=1:
            break
        hi=min(Q(1),lo+Q(1,100))
        mid=(lo+hi)/2
        rad=ar((hi-lo)/2)*limits[0][1]+errors[0]
        assert f(ar(mid)/T)>rad,("small-t positivity",lo,hi)
    return [f,g],errors,limits

def weight_l1_coeff(k,nu):
    # Normalized kernel p_nu(u)=nu*(1-u)^(nu-1).
    # L1 norm of its kth derivative divided by k! is <=2/nu^k for k>=1.
    return A(1) if k==0 else 2/nu**k

class Envelope:
    def __init__(self,nu,poly,errors,limits):
        self.nu=nu
        self.nua=ar(nu)
        self.errors=errors
        self.limits=limits
        K=ORDER+1
        # Coefficients in a formal parameter increment v of the exact
        # beta moments E[u^m] = m! / product_{i=1}^m(nu+i).
        mu=[A(1)]+[A(0) for _ in range(K)]
        moments=[mu[:]]
        for m in range(1,N):
            inv=[1/(self.nua+m)]
            for k in range(1,K+1):
                inv.append(-inv[-1]/(self.nua+m))
            mu=[m*sum((mu[l]*inv[k-l] for l in range(k+1)),A(0))
                for k in range(K+1)]
            moments.append(mu)
        self.pp=[]
        for p in poly:
            p_by_k=[]
            for k in range(K+1):
                pk=arb_poly([p[m]*moments[m][k] for m in range(N)])
                der=[pk]
                for j in range(1,ORDER+1):
                    der.append(der[-1].derivative()/(j*T))
                p_by_k.append(der)
            self.pp.append(p_by_k)

    def integral(self,which,t,ht,hnu,q=0):
        """Enclose partial_nu^q E_nu[h(tu)] on the entire centered box.

        Taylor through total order 3, remainder via the line-segment
        Taylor theorem and the explicit L1 bounds on differentiated kernels.
        q is 0 or 1. Every polynomial derivative coefficient includes the
        interpolation error for the relevant physical-t derivative.
        """
        tv=ar(t)/T
        dt,dv=ar(ht),ar(hnu)
        nulo=ar(self.nu-hnu)
        assert nulo>0
        pp=self.pp[which]
        rad=self.errors[0]*weight_l1_coeff(q,self.nua)
        base=pp[q][0](tv)
        for j in range(ORDER+1):
            for k in range(ORDER+1-j):
                if j==0 and k==0:
                    continue
                if (ht==0 and j) or (hnu==0 and k):
                    continue
                mult=k+1 if q else 1
                c=mult*pp[k+q][j](tv)
                err=mult*self.errors[j]*weight_l1_coeff(k+q,self.nua)/factorial(j)
                rad+=(abs(c)+err)*dt**j*dv**k
        for j in range(ORDER+2):
            k=ORDER+1-j
            if (ht==0 and j) or (hnu==0 and k):
                continue
            mult=k+1 if q else 1
            rad+=mult*self.limits[which][j]*weight_l1_coeff(k+q,nulo)*dt**j*dv**k/factorial(j)
        return base+A(0,rad.upper())

    def ratio(self,lo,hi,hnu):
        t=(lo+hi)/2
        ht=(hi-lo)/2
        K=self.integral(0,t,ht,hnu)
        D=self.integral(1,t,ht,hnu)
        return -K/D if D>0 else None

    def slope(self,lo,hi,hnu):
        t=(lo+hi)/2
        ht=(hi-lo)/2
        K=self.integral(0,t,ht,hnu)
        D=self.integral(1,t,ht,hnu)
        if not D>0:
            return None
        Kv=self.integral(0,t,ht,hnu,q=1)
        Dv=self.integral(1,t,ht,hnu,q=1)
        return (-Kv*D+K*Dv)/D**2

def cover(intervals,func,relation,bound,label):
    todo=list(intervals)
    passed=0
    while todo:
        lo,hi=todo.pop()
        val=func(lo,hi)
        ok=(val is not None and (val<bound if relation=="<" else val>bound))
        if ok:
            passed+=1
            continue
        if hi-lo<Q(1,20000):
            raise AssertionError(("unresolved interval",label,lo,hi,str(val),str(bound)))
        mid=(lo+hi)/2
        todo.extend(((lo,mid),(mid,hi)))
    return passed

def tail_upper(nu_min):
    # Uniform t>=30 bound in the certificate note.  Uses A=phi_0''>=0,
    # M=integral A, and |f(s)|<=s^3 e^-s for s>=15. Split at t/2,3t/4.
    v=ar(nu_min)
    z=(-A(15)).exp()
    q=(-A(45)/2).exp()
    bulk=(1-v)*A(2)**(2-v)*M/30
    middle=A(4)**(1-v)*z*(15**3+3*15**2+6*15+6)
    terminal=30*A(4)**(-v)/v*(A(45)/2)**3*q
    return (bulk+middle+terminal)/(1-16*z)

def run_band(name,vlo,vhi,E,L,ep,lp,separator,early_relation,
             first_winner,tail_limit,poly,errors,limits):
    assert tail_upper(vlo)<ar(tail_limit),(name,"tail",tail_upper(vlo))
    outside=[(Q(1),E[0]),(E[1],L[0]),(L[1],Q(T))]
    step=Q(1,2000)
    n=(vhi-vlo)/step
    assert n.denominator==1
    counts=[0,0,0]
    for i in range(n.numerator):
        lo=vlo+i*step
        hi=lo+step
        env=Envelope((lo+hi)/2,poly,errors,limits)
        hnu=step/2
        anchors=[env.ratio(t,t,hnu) for t in (ep,lp)]
        assert all(x is not None for x in anchors)
        anchor=max(x.lower() for x in anchors)
        assert anchor>ar(tail_limit),(name,"anchor",lo,hi,str(anchor))
        # All global maximizers are in E union L: small t negative,
        # explicit t>=30 bound, and exhaustive finite t cover.
        counts[0]+=cover(outside,lambda a,b:env.ratio(a,b,hnu),"<",anchor,(name,"outside",lo,hi))
        # Derivative separation across the two closed windows.
        other=">" if early_relation=="<" else "<"
        counts[1]+=cover([E],lambda a,b:env.slope(a,b,hnu),early_relation,ar(separator),(name,"early slope",lo,hi))
        counts[2]+=cover([L],lambda a,b:env.slope(a,b,hnu),other,ar(separator),(name,"late slope",lo,hi))
        if i%10==0 or i+1==n.numerator:
            print(name,"band",i+1,"/",n.numerator,"boxes",counts,flush=True)
    # Endpoint winner: anchor inside the claimed winning window is strictly
    # above every t in the losing window, which exhausts the alternatives.
    for nu,winner in [(vlo,first_winner),(vhi,"L" if first_winner=="E" else "E")]:
        env=Envelope(nu,poly,errors,limits)
        t=ep if winner=="E" else lp
        lose=L if winner=="E" else E
        a=env.ratio(t,t,Q(0))
        assert a is not None
        boxes=cover([lose],lambda l,h:env.ratio(l,h,Q(0)),"<",a.lower(),(name,"endpoint",nu,winner))
        print(name,"endpoint",nu,"winner",winner,"anchor",a.str(12),"boxes",boxes,flush=True)
    print("CERTIFIED ONE CROSS-WINDOW CORNER",name,counts,flush=True)

def main():
    poly,errors,limits=prepare()
    run_band("upper-order",Q(52,100),Q(55,100),
             (Q(345,100),Q(46,10)),(Q(775,100),Q(1075,100)),
             Q(4),Q(92,10),Q(-72,1000),"<","E",Q(13,1000),
             poly,errors,limits)
    run_band("lower-order",Q(12,100),Q(14,100),
             (Q(265,100),Q(4)),(Q(72,10),Q(97,10)),
             Q(33,10),Q(84,10),Q(-39,100),">","L",Q(7,100),
             poly,errors,limits)
    print("CERTIFIED: at least two distinct nondifferentiability points; not an exhaustive global count",flush=True)

if __name__=="__main__":
    main()
