#!/usr/bin/env python3
"""Supplementary exact algebra and finite-field diagnostics for marked fibers.
Requires SymPy; the proof itself does not rely on the diagnostic.
"""
from collections import Counter
from math import gcd
import sympy as s


def require(ok, message):
    if not ok:
        raise RuntimeError(message)


def algebra():
    h,k,z,u,w,d=s.symbols('h k z u w d')
    D=(h*k+h-k*k-k-1)**2+4*h*k*(k+1-h)
    Z=k*(h-1-k)
    require(s.expand(D-((Z-h-1)**2-4*h))==0,'discriminant form')
    require(s.expand(D-D.subs(k,h-1-k))==0,'reversal')
    R=u**4*(-h*h*u*u+6*h*u*u+16*h+u**4+3*u*u)**2*(h**4-12*h**3-2*h*h*u*u+30*h*h+12*h*u*u-28*h+u**4+6*u*u+9)
    require(s.expand(s.resultant(D,D.subs(k,k+u),k)-R)==0,'degree-six resultant')
    P=s.cancel(w*w*D.subs({h:(w+1)**2/w,k:w-d},simultaneous=True))
    expected=d*d*w**4-2*(d+1)*(d*d+2)*w**3+(d**4+2*d**3+3*d*d+2*d-4)*w*w+2*d*(d*d+2*d+3)*w+(d+1)**2
    require(s.expand(P-expected)==0,'degree-five polynomial')
    A=-(d+1)*(d*d+2)/d
    for eps, f,g in [(1,2*(d*d+d+1)**2,4*(d*d+d+1)**2),(-1,-2*(2*d+1),4*(d**3+3*d*d+2*d+1))]:
        require(s.cancel(-d*(2*A*eps*(d+1)-2*d*(d*d+2*d+3))/2-f)==0,'square coefficient w')
        require(s.cancel(d*d*(A*A+2*d*eps*(d+1)-(d**4+2*d**3+3*d*d+2*d-4))-g)==0,'square coefficient w2')
    B=d*w*w+d*(d+1)*w+d+1
    N=(w+d)*(w+1)**2*((d+1)*w+1)
    b=d*(d+1)
    mod2=lambda p:s.Poly(s.expand(p),w,d,modulus=2).as_expr()
    r=mod2(s.prem(mod2(s.diff(N,w)**2+b*b*N),B,w))
    expect=d*(d*d+d+1)**2*(d*d*(d+1)**2*w+d**3+d+1)
    require(mod2(r-expect)==0,'binary reduced pole residual')
    print('symbolic discriminant, resultant, square and binary residue identities PASS')


def triple_check(p):
    hist={}
    for x in range(1,p):
        for y in range(1,p):
            for z in range(1,p):
                S=(x+y+z)%p; R=(pow(x,-1,p)+pow(y,-1,p)+pow(z,-1,p))%p
                k=(S*pow(x,-1,p)+z*pow(y,-1,p))%p
                hist.setdefault((S,R,k),[]).append((x,y,z))
                if S:
                    h=S*R%p;t=x*pow(S,-1,p)%p
                    require((-h*k*t*t+(h*k+h-k*k-k-1)*t+k+1-h)%p==0,('triple quadratic',p,x,y,z))
                else:
                    require((R*k*(k+1)*y-(k*k+k+1))%p==0,('zero-sum triple',p,x,y,z))
    for (S,R,k),v in hist.items():
        ex=(S!=0 and S*R%p==1 and k==0) or (S==0 and R==0 and (k*k+k+1)%p==0)
        if not ex:require(len(v)<=2,('nonexceptional size',p,S,R,k,len(v)))
        elif S:
            require(set(v)=={(S,y,-y%p) for y in range(1,p)}|{(x,-x%p,S) for x in range(1,p)},('exceptional cancellation',p,S,R,k))
        else:
            require(set(v)=={(-(k+1)*y%p,y,k*y%p) for y in range(1,p)},('exceptional cube',p,k))
    return (p-1)**3


# Independently constructed polynomial-basis field with certified primitive cycle.
class Field:
    def __init__(self,p,n):
        self.p=p;self.n=n;self.q=p**n;self.order=self.q-1
        top=p**(n-1)
        for poly in range(1,self.q):
            if poly%p==0:continue
            v=1; exp=[];seen=set();neg=self.scale(poly,-1)
            for _ in range(self.order):
                if v==0 or v in seen:break
                exp.append(v);seen.add(v)
                if p==2:v=(v<<1)^((self.q+poly) if v&top else 0)
                else:
                    z=v//top;v=(v%top)*p
                    if z:v=self.add(v,self.scale(neg,z))
            if len(exp)==self.order and v==1:
                self.exp=exp;self.log={v:j for j,v in enumerate(exp)};return
        raise RuntimeError('primitive polynomial not found')
    def add(self,x,y):
        if self.p==2:return x^y
        a=0;m=1;p=self.p
        while x or y:
            a+=((x%p+y%p)%p)*m;m*=p;x//=p;y//=p
        return a
    def scale(self,x,c):
        p=self.p;c%=p
        if c==0:return 0
        if c==1:return x
        a=0;m=1
        while x:a+=(x%p*c%p)*m;m*=p;x//=p
        return a
    def mul(self,x,y):return self.exp[(self.log[x]+self.log[y])%self.order] if x and y else 0
    def pow(self,x,e):return self.exp[self.log[x]*e%self.order] if x else (1 if e==0 else 0)
    def sum(self,l):
        a=0
        for x in l:a=self.add(a,x)
        return a


def marked(p,a,b):
    F=Field(p,a*b);Q=p**a; N=F.order//(Q-1);base=[0]+[F.exp[N*i] for i in range(Q-1)]
    hist={};all_full={}
    for step in range(1,b):
        if gcd(step,b)!=1:continue
        out=Counter();full=Counter();sig=Q**step
        for j in range(N):
            x=F.exp[j];xs=[F.pow(x,sig**i) for i in range(b)]
            if F.sum(xs) or F.sum([F.pow(y,-1) for y in xs]):continue
            c=F.scale(F.sum([F.mul(xs[i],F.pow(xs[j],-1)) for i in range(b) for j in range(i+1)]),-1)
            require(F.pow(c,Q)==c,'mark descent')
            if b==5:require(F.sum([F.mul(c,c),F.scale(c,5),7%p])!=0,('forbidden mark',p,a,step,c))
            out[c]+=1
            u=F.pow(x,sig-1)
            if all(F.pow(u,p**e)!=u for e in range(1,a*b) if a*b%e==0):full[c]+=1
        hist[step]=[out[c] for c in base];all_full[step]=[full[c] for c in base]
        for c in base:require(out[c]==out[F.add(F.scale(c,-1),-b%p)],'inversion symmetry')
    return hist,all_full


if __name__=='__main__':
    algebra()
    n=sum(triple_check(p) for p in (2,3,5,7,11,13,17,19))
    print('exact triple tests',n,'PASS')
    for p,a,b in [(2,1,5),(3,1,5),(5,1,5),(7,1,5),(2,2,5),(2,3,5),(3,2,5),(2,1,6),(3,1,6),(5,1,6),(2,2,6),(2,1,7),(3,1,7),(2,2,7)]:
        hist,full=marked(p,a,b)
        print('Q,b=',p**a,b,'hist=',hist,'full=',full,'PASS')
