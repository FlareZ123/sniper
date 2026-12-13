#!/usr/bin/env python3
"""Finite diagnostics: exact W polynomials and critical asymptotic formulas."""
from fractions import Fraction as F
from math import comb, factorial, sqrt, exp, pi
import mpmath as mp


def w_direct(l):
    return [sum(F((-1)**(k+h+1)*comb(l,k)*factorial(k-1-h),factorial(k))
                for k in range(h+1,l+1)) for h in range(l)]


def w_recurrence(n):
    old=[]; cur=[F(1)]
    yield old
    for l in range(1,n+1):
        yield cur
        nxt=[F(0)]*(l+1)
        for h,x in enumerate(cur):
            nxt[h] += F(2*l+1,l+1)*x
            nxt[h+1] += x/F(l+1)
        for h,x in enumerate(old):
            nxt[h] -= F(l,l+1)*x
        old,cur=cur,nxt


def exact_checks():
    n=48
    for l, w in enumerate(w_recurrence(n)):
        assert w == w_direct(l)
        assert all(x>0 for x in w)
        if l:
            assert w[-1]==F(1,factorial(l))
            assert w[0]==sum(F(1,j) for j in range(1,l+1))
    print('W_l exact coefficients l=0..48:',n*(n+1)//2,'PASS')


def laplace_leaf(l,g,cr=False):
    # Scale at the saddle to avoid quadrature of an exponentially small total.
    b=l-1 if cr else l
    L=mp.sqrt(g*b); scale=L/g
    p=2 if cr else 1
    def fn(u):
        s=scale*u
        if s<=1: return mp.mpf(0)
        return u**(-p)*mp.exp(-L*u+b*mp.log1p(-1/s)+2*L)
    integral=mp.quad(fn,[1/scale,mp.mpf('.5'),mp.mpf('.8'),1,mp.mpf('1.2'),2,mp.inf])
    val=(mp.exp(g)/2 if cr else g*mp.exp(g))*scale**(1-p)*integral
    # val equals m_l times exp(2 sqrt(g*b)). Compare to proposed constant.
    C=mp.sqrt(mp.pi)*mp.exp(mp.mpf('.5'))/2 if cr else mp.sqrt(mp.pi)*g**mp.mpf('.75')*mp.exp(g/2)
    return val*l**(mp.mpf('.75') if cr else mp.mpf('.25'))*mp.exp(2*(mp.sqrt(g*l)-L))/C


def critical_degree(max_k=3500):
    g=(1+sqrt(5))/2
    old=[]
    for k in range(1,max_k+1):
        row=[0.0]*k
        for l in range(k-1,-1,-1):
            src=g if k==1 else 0.0
            if l: src+=l*old[l-1]
            if l+1<k: src+=(l+1)*row[l+1]
            row[l]=src/(g+2*l+1)
        if k in (100,500,1000,max_k):
            b=k-1
            C=2*g*exp(g)*sqrt(pi/3)
            exponent=1.5*(pi*pi*g*g/2)**(1/3)*b**(1/3)
            print('critical PA degree ratio',k,sum(row)*sqrt(b)*exp(exponent)/C)
        old=row


def cr_degree_integral(k):
    # Exact n_k=integral w (1+w^2)^(-k) exp(-t0)/(1-exp(-pi/w)) dw.
    scale=(mp.pi/(4*k))**(mp.mpf(1)/3)
    L=k*scale**2
    def fn(u):
        w=scale*u
        if not w: return mp.mpf(0)
        # atan(1/w) is stable at large w.
        t=mp.atan(1/w)/w
        return u*mp.exp(-k*mp.log1p(w*w)-t+3*L)/(-mp.expm1(-mp.pi/w))
    return scale**2*mp.quad(fn,[0,mp.mpf('.5'),1,2,mp.inf])*mp.exp(-3*L)


def cr_small_checks():
    old=[F(1,2)]
    for k in range(2,13):
        row=[F(0)]*k
        for l in range(k-1,-1,-1):
            src=F(0)
            if l: src+=(1 if k==2 else l-1)*old[l-1]
            if l+1<k: src+=(l+1)*row[l+1]
            row[l]=src/(1+2*l)
        n=sum(row)
        val=cr_degree_integral(k)
        assert abs(val-mp.mpf(n.numerator)/n.denominator)<mp.mpf('1e-35')
        old=row
    print('CR degree integral vs rational recurrence k=2..12: PASS')


def main():
    exact_checks()
    mp.mp.dps=50
    g=(1+mp.sqrt(5))/2
    for l in (100,1000,10000,100000):
        print('critical leaf ratio',l,mp.nstr(laplace_leaf(l,g),12))
        print('CR leaf ratio',l,mp.nstr(laplace_leaf(l,mp.mpf(1),True),12))
    critical_degree()
    cr_small_checks()
    C=mp.e*(mp.pi/4)**(mp.mpf(1)/3)*mp.sqrt(mp.pi/3)
    for k in (100,1000,10000,100000):
        L=(mp.pi/4)**(mp.mpf(2)/3)*k**(mp.mpf(1)/3)
        ratio=cr_degree_integral(k)*k**(mp.mpf(5)/6)*mp.exp(3*L)/C
        print('CR degree ratio',k,mp.nstr(ratio,12))

if __name__ == '__main__': main()
