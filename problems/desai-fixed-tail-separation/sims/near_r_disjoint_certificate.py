#!/usr/bin/env python3
"""Rigorous integer interval certificate for the finite near-r (empty tail) frontier.
All intervals contain their exact rational targets; no floating point used.
"""
from collections import Counter
from fractions import Fraction
import argparse
import time


def cdiv(a,b):
    return -((-a)//b)


def even_up(n):
    return n + (n & 1)


def even_down(n):
    return n - (n & 1)


class Certificate:
    def __init__(self,p,e):
        assert p>=4 and p%2==0 and e>=2 and e%2==0
        self.p=p;self.e=e;self.r=p+1;self.a=2*p+e
        self.P=p**e
        self.Q=1<<(2*self.P.bit_length()+64)
        self.D=(p-1)*e+p*p+1
        self.E=e*e+3*e*p-2*e+2*p*p-p+1
        self.initial=even_up(max(32, (2*self.r**e)//(5*2**e)+1, (8*(e+self.r)-13)//5+1))
        self.nsteps=0;self.nbranch=0;self.nexact=0;self.maxstack=0

    def linear_ratio(self,n0,n1,d0,d1,lo,hi):
        """Scaled bounds for (n0+n1/L)/(d0+d1/L), lo<=L<=hi.
        hi=None means +infinity. All numerators/denominators positive.
        """
        nlo=n0*lo+n1;dlo=d0*lo+d1
        if hi is None:
            nhi=n0;dhi=d0
        else:
            nhi=n0*hi+n1;dhi=d0*hi+d1
        assert min(nlo,dlo,nhi,dhi)>0
        # Linear fractional function has a constant derivative sign.
        if nlo*dhi<=nhi*dlo:
            return self.Q*nlo//dlo,cdiv(self.Q*nhi,dhi)
        return self.Q*nhi//dhi,cdiv(self.Q*nlo,dlo)

    def mul(self,z,w):
        assert min(*z,*w)>=0
        return z[0]*w[0]//self.Q,cdiv(z[1]*w[1],self.Q)

    def lb(self,lo,hi):
        p,e,a,D,E=self.p,self.e,self.a,self.D,self.E
        x=self.linear_ratio(p+1,a+2,p-1,a,lo,hi)
        y=self.linear_ratio(D,E,p,a,lo,hi)
        z=self.linear_ratio(1,0,p,a-1,lo,hi)
        return self.mul(self.mul(x,y),z)

    def F(self,j,lo,hi):
        p,a=self.p,self.a
        v=self.linear_ratio(p-1,a-2*j,p-1,a,lo,hi)
        for i in range(1,j+1):
            v=self.mul(v,self.linear_ratio(p,p*i,p,a-i+1,lo,hi))
        return v

    def long(self,lo,hi):
        p,e,r,a=self.p,self.e,self.r,self.a
        j=e+r
        if r>=e+30:
            # For x=1/L, each absolute coefficient is bounded by S^k.
            # S is the sum of absolute linear-factor parameters (rounded up).
            S=j*(j+1)//2+cdiv(j*(a+1),p)+cdiv(abs(a-2*j)+a,p-1)
            if lo>=2*S:
                # 0<F_j<=1/(1-S/L)<=2; cap only weakens the bound.
                return (0,cdiv(2*self.Q,p**min(r,2*e+100)))
        v=self.F(j,lo,hi)
        d=p**r
        return (v[0]//d,cdiv(v[1],d))

    def eta(self,lo):
        p,e=self.p,self.e
        cap=min(lo,4*e+80)
        return cdiv(self.Q*self.P*(p+2)**3*2**cap,2*p**cap)

    def step(self,lo,hi):
        self.nsteps+=1
        lb=self.lb(lo,hi);f=self.F(self.e,lo,hi);g=self.long(lo,hi);eta=self.eta(lo)
        lower=f[0]+g[0]-eta;upper=f[1]+g[1]+eta
        assert lower>0,(self.p,self.e,lo,hi,lower)
        a=even_up(max(lo,cdiv(self.P*lb[0],upper)))
        b=even_down(self.P*lb[1]//lower)
        if hi is not None:b=min(hi,b)
        return a,b

    def exact_candidate(self,L):
        # If scaled intervals do not exclude an individual integer, compute
        # the singleton gap exactly, with the original exponential error bound.
        self.nexact+=1
        p,e,r,a=self.p,self.e,self.r,self.a
        H=(p-1)*L+a;T=p*L+a
        def g(j):
            f=Fraction(H-2*j,H)
            for i in range(1,j+1):f*=Fraction(L+i,T-i+1)
            return f
        v=1-(p-1)*g(1)-p*g(2)-g(e)-g(e+r)
        cap=min(L,4*e+80)
        eps=Fraction((p+2)**3*2**cap,2*p**cap)
        return abs(v)>eps, v,eps

    def run(self):
        stack=[(self.initial,None)]
        while stack:
            self.maxstack=max(self.maxstack,len(stack))
            lo,hi=stack.pop()
            a,b=self.step(lo,hi)
            if a>b:continue
            if a==b:
                ok,v,eps=self.exact_candidate(a)
                if not ok:return (a,v,eps)
                continue
            if lo==a and hi==b:
                mid=even_down((a+b)//2)
                assert a<=mid<b
                stack.append((a,mid));stack.append((mid+2,b));self.nbranch+=1
            else:
                stack.append((a,b))
        return None


def check_offset_two():
    p=4;e=2;r=p+1;a=2*p+e
    def g(L,j):
        H=(p-1)*L+a;T=p*L+a
        v=Fraction(H-2*j,H)
        for i in range(1,j+1):v*=Fraction(L+i,T-i+1)
        return v
    def U(L):return 1-(p-1)*g(L,1)-(p+1)*g(L,2)
    assert U(36)>Fraction(2,5)**7+Fraction(108,2**32)
    assert U(40)<-Fraction(108,2**32)
    assert U(38)-g(38,7)==Fraction(-29443217,472446542736)
    assert abs(U(38)-g(38,7))>Fraction(108,2**38)
    assert 4*6**3+121*6**2+326*6+398<=6**5
    assert 6**3+4*6**2+8*6+2<2*6**3
    assert Fraction(512,6**4)<Fraction(1,2)
    assert Fraction(2**33,6**24)<Fraction(1,8)
    print('PASS 8 offset-two scalar margins',flush=True)


def run(e_min=4,e_max=62,p_max=None,verbose=False):
    total=Counter();start=time.monotonic()
    for e in range(e_min,e_max+1,2):
        count=Counter()
        bound=max(256,2*(e+4)**2)
        if p_max is not None:bound=min(bound,p_max+2)
        for p in range(4,bound,2):
            C=Certificate(p,e);v=C.run()
            if v is not None:
                print('UNRESOLVED',p,e,'L',v[0],'gap',v[1],'eps',v[2],flush=True)
                raise AssertionError((p,e,v[0]))
            count.update(pairs=1,steps=C.nsteps,branches=C.nbranch,exact=C.nexact)
        total.update(count)
        if verbose:print('e',e,dict(count),'elapsed',round(time.monotonic()-start,2),flush=True)
    print('PASS',dict(total),'seconds',round(time.monotonic()-start,2),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--emin',type=int,default=4);ap.add_argument('--emax',type=int,default=62);ap.add_argument('--pmax',type=int);ap.add_argument('--verbose',action='store_true');args=ap.parse_args()
    check_offset_two()
    run(args.emin,args.emax,args.pmax,args.verbose)
