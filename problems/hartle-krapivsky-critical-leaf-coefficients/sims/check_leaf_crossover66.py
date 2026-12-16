#!/usr/bin/env python3
"""Numerical diagnostics, not premises of the uniform crossover theorem.
Requires mpmath (tested 1.3.0). Run with Python 3.
Scaled age integrals avoid underflow; no Monte Carlo or fitted parameters.
"""
import mpmath as mp
mp.mp.dps = 45

def quantities(l,a):
    a=mp.mpf(a); d=a-1; b=(1+mp.sqrt(1+4*a*a))/2
    A=d+(a+b)/l; C=(b-a*d)/l; D=mp.sqrt(A*A+4*C)
    v=(A+D)/2 if A>=0 else 2*C/(D-A)
    t=mp.log(v/(v-d))/d if d else 1/v
    H=l*D*v*(v-d)/(1+v)
    return a,d,b,D,v,t,H

def log_v(d,t):
    if not d: return -mp.log(t)
    h=abs(d)
    return mp.log(h)-mp.log(-mp.expm1(-h*t))+(d*t if d<0 else 0)

def check(l,a):
    a,d,b,D,v,t,H=quantities(l,a)
    lv=mp.log(v); sqrtH=mp.sqrt(H)
    def density(z):
        u=t+z/sqrtH
        if u<=0: return mp.mpf(0)
        w=log_v(d,u)
        e=b*(u-t)+(l+a)*(mp.log1p(mp.exp(w))-mp.log1p(v))-a*(w-lv)
        return mp.exp(-e)
    lo=-t*sqrtH
    cuts=[lo]+[mp.mpf(z) for z in (-12,-6,-2,0,2,6,12) if z>lo]+[mp.inf]
    integral=mp.quad(density,cuts)
    s=b/abs(d)+(a if d<0 else 0) if d else mp.inf
    correction=mp.exp(mp.loggamma(s)+s+(mp.mpf('.5')-s)*mp.log(s)-mp.log(2*mp.pi)/2) if d else 1
    gaussian=integral/mp.sqrt(2*mp.pi)
    fixed=None
    if d:
        h=abs(d); beta=b/h
        # Compare actual to the fixed-a equivalent with exact c_l factored out.
        logpeak=-b*t+a*mp.log(v)-(l+a)*mp.log1p(v)
        logactual=mp.log(integral)-mp.log(H)/2+logpeak
        if d<0:
            logfixed=-(beta+1)*mp.log(h)+mp.loggamma(s)-s*mp.log(l)
        else:
            logfixed=-l*mp.log(a)+(a-beta)*mp.log(h/a)-mp.log(h)+mp.loggamma(beta)-beta*mp.log(l)
        fixed=mp.exp(logactual-logfixed)
    return gaussian,gaussian/correction,fixed

def main():
    print('l, a, exact/Gaussian, exact/Gamma-corrected, exact/fixed-tail (exact c_l)')
    for l in (1000,1000000,1000000000):
        for a in (mp.mpf('.5'),mp.mpf('1.5'),mp.mpf('5'),1,1+mp.mpf(4)/mp.sqrt(l),1-mp.mpf(4)/mp.sqrt(l),1+mp.root(l,-3),1-mp.root(l,-3),1+3*mp.root(l,-3),1-3*mp.root(l,-3)):
            g,r,f=check(l,a)
            print(l,mp.nstr(a,12),mp.nstr(g,12),mp.nstr(r,12),mp.nstr(f,12) if f is not None else '-',flush=True)
    g=(1+mp.sqrt(5))/2
    print('endpoint transition targets rho=1 and 27:',mp.nstr(mp.exp(-g*g),12),mp.nstr(mp.exp(-g*g/27),12))
if __name__=='__main__': main()
