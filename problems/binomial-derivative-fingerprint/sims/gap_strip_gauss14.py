"""Exact enumeration for fixed unequal gaps via dyadic strips and Gauss reduction.
Run: python gap_strip_gauss14.py g h exponent (upper cutoff 2**exponent).
"""
from fractions import Fraction as Q
from math import prod,lcm
import sys

def mul_linear(c,a,b):
    z=[0]*(len(c)+1)
    for i,x in enumerate(c):
        z[i]+=a*x; z[i+1]+=b*x
    return z

def sign_test(g,h,A,alpha,beta,positive):
    D=lcm(alpha.denominator,beta.denominator)
    U=int(D*alpha); V=int(D*beta)
    left=[D**(g+h)]
    right=[1]
    for i in range(g+h): left=mul_linear(left,A+i,1)
    for j in range(h): right=mul_linear(right,U*A+V-j*D,U)
    for i in range(1,g+1): right=mul_linear(right,(D+U)*A+V+i*D,D+U)
    return all((a-b if positive else b-a)>0 for a,b in zip(left,right))

class Slopes:
    def __init__(self,g,h): self.g=g;self.h=h;self.p=0;self.q=1
    def bounds(self,A):
        while self.q<64*A*A:
            p=2*self.p+1;q=2*self.q
            if p**self.h*(p+q)**self.g<q**(self.g+self.h):self.p=p
            else:self.p=p-1
            self.q=q
        return Q(self.p,self.q),Q(self.p+1,self.q)

def beta_bounds(g,h,L,U):
    n=g+h
    l=n*(n-1)*L*(1+L)+h*(h-1)*(1+L)-g*(g+1)*U
    u=n*(n-1)*U*(1+U)+h*(h-1)*(1+U)-g*(g+1)*L
    dl=2*(h+n*L);du=2*(h+n*U)
    vals=[l/dl,l/du,u/dl,u/du]
    return min(vals),max(vals)

def bounds(g,h,A,slopes):
    L,U=slopes.bounds(A);bl,bu=beta_bounds(g,h,L,U)
    C=1
    while C<=A*A:
        lo=bl-Q(C,A);hi=bu+Q(C,A)
        if L*A+lo>h-1 and sign_test(g,h,A,L,lo,True) and sign_test(g,h,A,U,hi,False):
            return (L,lo),(U,hi),C
        C*=2
    return None

def dot(v,w):return v[0]*w[0]+v[1]*w[1]
def det(v,w):return v[0]*w[1]-v[1]*w[0]
def gauss(u,v):
    # The vector lattice is unchanged under every operation.
    while True:
        if dot(v,v)<dot(u,u):u,v=v,u
        d=dot(u,u);p=dot(u,v)
        k=(2*p+d)//(2*d)
        if k==0:return u,v
        v=(v[0]-k*u[0],v[1]-k*u[1])
        # Avoid oscillation on an exactly half-integral inner product.
        if abs(2*dot(u,v))<=dot(u,u) and dot(v,v)>=dot(u,u):return u,v

def ceil(x):return -((-x.numerator)//x.denominator)
def coeff_range(u,v,x0,x1,y0,y1):
    D=det(u,v)
    z=[Q(det((x,y),v),D) for x in (x0,x1) for y in (y0,y1)]
    return ceil(min(z)),max(z).__floor__()

def lattice_candidates(A,B,lower,upper):
    alpha,b=lower;gamma,c=upper
    p,q=alpha.numerator,alpha.denominator
    # (X,Y)=(qa, A^2(qr-pa)); the strip lies in the enclosing rectangle.
    u,v=gauss((q,-A*A*p),(0,A*A*q))
    x0=q*A;x1=q*(B-1)
    y0=ceil(A*A*q*b);y1=(A*A*q*(c+(gamma-alpha)*(B-1))).__floor__()
    if y0>y1:return
    i0,i1=coeff_range(u,v,x0,x1,y0,y1)
    j0,j1=coeff_range(v,u,x0,x1,y0,y1)
    if j1-j0<i1-i0:u,v=v,u;i0,i1,j0,j1=j0,j1,i0,i1
    for i in range(i0,i1+1):
        lo=j0;hi=j1
        for ux,vx,z0,z1 in ((u[0],v[0],x0,x1),(u[1],v[1],y0,y1)):
            if vx==0:
                if not z0<=i*ux<=z1:lo=1;hi=0;break
            else:
                t0,t1=Q(z0-i*ux,vx),Q(z1-i*ux,vx)
                lo=max(lo,ceil(min(t0,t1)));hi=min(hi,max(t0,t1).__floor__())
        for j in range(lo,hi+1):
            X=i*u[0]+j*v[0];Y=i*u[1]+j*v[1]
            a,rem=divmod(X,q);assert rem==0
            r,rem=divmod(Y//(A*A)+p*a,q);assert rem==0 and Y%(A*A)==0
            assert A<=a<B
            if alpha*a+b<=r<=gamma*a+c:yield a,r

def rhs(g,h,a,r):return prod(r-j for j in range(h))*prod(a+r+i for i in range(1,g+1))
def exact(g,h,a,r):return r>=h and prod(range(a,a+g+h))==rhs(g,h,a,r)
def direct(g,h,A,B):
    hits=[]
    for a in range(A,B):
        t=prod(range(a,a+g+h));l=h-1;u=a+g+h
        assert rhs(g,h,a,l)==0 and rhs(g,h,a,u)>t
        while u-l>1:
            r=(l+u)//2
            if rhs(g,h,a,r)<t:l=r
            else:u=r
        if rhs(g,h,a,u)==t:hits.append((a,u))
    return hits

def run(g,h,E):
    slopes=Slopes(g,h);candidates=0;hits=[];fallback=0;maxC=0
    for e in range(E):
        A=1<<e;B=A*2;strip=bounds(g,h,A,slopes)
        if strip is None:
            if A>1<<20:raise RuntimeError('No certified strip',e)
            fallback+=A;hits+=direct(g,h,A,B)
        else:
            lower,upper,C=strip;maxC=max(maxC,C)
            for a,r in lattice_candidates(A,B,lower,upper):
                candidates+=1
                if exact(g,h,a,r):hits.append((a,r))
        if e%50==0 or e==E-1:print('block',e,'candidates',candidates,'direct',fallback,'maxC',maxC,'hits',hits,flush=True)
    print('FINAL',g,h,'power',E,'candidates',candidates,'direct',fallback,'maxC',maxC,'hits',hits,flush=True)
    return hits

if __name__=='__main__':
    g,h,E=map(int,sys.argv[1:]);run(g,h,E)
