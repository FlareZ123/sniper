#!/usr/bin/env python3
"""Exact algebraic certificates for the fourth-lowest zero-shift Hankel band.
Requires SymPy. All arithmetic is integer/rational, not sampled intercepts.
Optional arguments lo hi restrict finite positions to range(lo,hi); without
arguments run all checks. The analytic tail and scalar checks are included.
"""
from functools import lru_cache
import sympy as sp

c,r,s,t=sp.symbols('c r s t')
eta=1/(c+1);nu=1/(c+2);rho=1/(c+3);theta=eta*nu;kappa=theta*rho
psi=rho*(eta+nu);C=eta*rho
A=lambda r: r*kappa+r*(r-1)*eta*theta+sp.sympify(r)*(r-1)*(r-2)/6*eta**3
alpha=lambda r:kappa+2*(r-1)*eta*theta+sp.sympify(r-1)*(r-2)/2*eta**3
b=lambda r:psi+(r-1)*theta
Q0=6*(c+1)**3*(c+2)*(c+3)
def scalar_checks():
    n=0
    def cert(expr,den,offset=8):
        nonlocal n
        p=sp.Poly(sp.cancel(expr*den),c,r,domain='ZZ')
        m=p.degree(c)
        q=sp.Poly(sp.expand(sum(a*t**i*(1+t)**(m-i)*(s+offset)**j for (i,j),a in p.terms())),s,t,domain='ZZ')
        assert min(q.coeffs())>=0
        n+=len(q.terms())
        return len(q.terms()),min(q.coeffs())
    print('normalized positive-time:',cert(A(r)-b(r)*r,Q0))
    for e in [0,1]:
        bp=lambda r:b(r)-e*C
        T=lambda r:A(r)+c*alpha(r)+bp(r)*(r+c)-c*kappa*(3*r+2*c-1)/3
        W=lambda r:alpha(r)+bp(r)-kappa*(r-1+2*c)/3
        A0=A(r)+c*alpha(r)-bp(r)*r-c*kappa*(c+r-1)/3
        delta8=1/(c+1)*sp.prod((2*k+c)/(2*k+c+1) for k in range(1,8))
        results=[
          cert(A0-kappa*(2*r+c-1)**2/3,Q0),
          cert(A(r)+c*alpha(r)-b(r)*(r-1)-kappa*(2*r+c-3)*(2*r+c-1)/3,Q0),
          cert(W(r),Q0),
          cert((2*r+c)*T(r+1)*W(r)-(2*r+c+1)*T(r)*W(r+1),Q0**2),
          cert(T(8)*delta8-W(8),Q0*(c+1)*sp.prod(2*k+c+1 for k in range(1,8)))
        ]
        print('normalized e',e,results)
    B=(r+1)*theta+r*(r+1)*eta**2/2;D=r*eta*theta+3*kappa;L=eta**2-C;bb=r*theta+c*kappa
    print('large original',[
        cert(A(r)+B-bb*r,Q0,64),
        cert((A(r)+B-bb*r)**2-B**2*eta**2*(c+2)*(2*r+c),Q0**2,64),
        cert((D+c*L)**2-L**2*(c+1)*(2*r+c-1),Q0**2,64)])
    assert n==307
    print('total nonzero scalar coefficients',n)

def clean(a):
    a=list(a)
    while len(a)>1 and not a[-1]: a.pop()
    return tuple(a)
def add(a,b):
    if len(a)<len(b):a,b=b,a
    return clean([x+y for x,y in zip(a,b)]+list(a[len(b):]))
def neg(a):return tuple(-x for x in a)
def sub(a,b):return add(a,neg(b))
def scale(a,k):return clean(x*k for x in a)
def mul(a,b):
    if a==(0,) or b==(0,):return (0,)
    if len(a)==1:return scale(b,a[0])
    if len(b)==1:return scale(a,b[0])
    # Exact signed Kronecker convolution. Every output digit has absolute
    # value <= min(len(a),len(b))*max(abs(a))*max(abs(b)) < base/2.
    bits=max(abs(x).bit_length() for x in a)+max(abs(x).bit_length() for x in b)+min(len(a),len(b)).bit_length()+2
    width=(bits+7)//8; bits=8*width
    def pack(a):
        p=int.from_bytes(b''.join(max(x,0).to_bytes(width,'little') for x in a),'little')
        n=int.from_bytes(b''.join(max(-x,0).to_bytes(width,'little') for x in a),'little')
        return p-n
    z=pack(a)*pack(b);base=1<<bits;mask=base-1;half=base>>1;out=[]
    for _ in range(len(a)+len(b)-1):
        w=z&mask
        if w>=half:w-=base
        out.append(w);z=(z-w)>>bits
    assert z==0
    return clean(out)
def prod(*args):
    a=(1,)
    for b in args:a=mul(a,b)
    return a
def sm(*args):
    a=(0,)
    for b in args:a=add(a,b)
    return a
ONE=(1,);T=(0,1);LL=(1,1)
def affine(i):return (i,i+1) # (c+i)*(1+t), c=t/(1+t)

class Data:
    def __init__(self,n):
        # All scalars represented with the same positive denominator
        # M=3(1+t)^2 P_n(t) E_n(t).
        P=[ONE];E=[ONE];PT=[None]*(n+1);ET=[None]*(n+1);PT[n]=ET[n]=ONE
        for i in range(1,n+1):
            P.append(mul(P[-1],affine(2*i-1)));E.append(mul(E[-1],affine(2*i)))
        for i in reversed(range(n)):
            PT[i]=mul(PT[i+1],affine(2*i+1));ET[i]=mul(ET[i+1],affine(2*i+2))
        W=mul(P[n],E[n]);self.M=scale(prod(LL,LL,W),3)
        self.S=[];self.K=[];self.D=[];self.Z=[];self.d=[];self.u=[]
        for i in range(n+1):
            w=prod(P[i],ET[i],P[n]);u=prod(E[i],PT[i],E[n]);self.u.append(scale(prod(LL,LL,u),3))
            sb=sub(mul(affine(2*i+1),w),mul(T,W))
            S=scale(mul(LL,sb),3);K=sub(scale(self.M,i+1),S)
            D=sub(mul(add(scale(LL,i),scale(T,2)),sb),scale(prod(T,LL,W),2*(i+1)))
            d=scale(mul(LL,sub(mul(affine(i),W),mul(T,u))),3)
            Z=sm(scale(prod(add(scale(LL,i-1),scale(T,4)),LL,W),i+1),sb,neg(prod(T,affine(2*i+2),u)),neg(mul(T,W)))
            self.S.append(S);self.K.append(K);self.D.append(D);self.Z.append(Z);self.d.append(d)
        self.delta=[(0,)]+[sub(self.u[i],self.u[i-1]) for i in range(1,n+1)]

V=6*(1+2*t)**3*(2+3*t)*(3+4*t)
@lru_cache(None)
def scalar(expr):
    p=sp.Poly(sp.cancel(expr.subs(c,t/(1+t))*V),t,domain='ZZ')
    return clean(map(int,reversed(p.all_coeffs())))
@lru_cache(None)
def factors(R):
    R=sp.Integer(R)
    A0=A(R)
    A1=kappa+(2*R-1)*eta*theta+(3*R**2-6*R+2)/6*eta**3
    A2=eta*theta+(R-1)/2*eta**3; A3=eta**3/6
    B0=(R+1)*theta+R*(R+1)/2*eta**2;B1=theta+(2*R+1)/2*eta**2;B2=eta**2/2
    D0=R*eta*theta+3*kappa;D1=eta*theta
    b0=R*theta+c*kappa;L=eta**2-C
    return tuple(scalar(x) for x in [A0,A1,A2,A3,B0,B1,B2,D0,D1,b0,L,nu,theta])

def kernel(d,R,i,j,H,degree=3):
    M=d.M;S,K,D,Z=d.S,d.K,d.D,d.Z
    A0,A1,A2,A3,B0,B1,B2,D0,D1,b0,L,N,TH=factors(R)
    if i<0:
        ss,kk,dd,zz=S[j],K[j],D[j],Z[j];X=Y=(0,)
    else:
        ss,kk,dd,zz=(sub(v[j],v[i]) for v in [S,K,D,Z]);X=sub(mul(S[i],kk),mul(K[i],ss));Y=sub(mul(S[i],dd),mul(D[i],ss))
    SS,KK,DD,ZZ=mul(ss,M),mul(kk,M),add(mul(dd,M),X),mul(zz,M)
    hss,hkk=mul(H,ss),mul(H,kk)
    # P0 numerator of the bracket over V M^2. For the other coefficients
    # expand R=R0+s and replace H by H0-s. All denominators unchanged.
    P0=sm(mul(A0,SS),neg(mul(B0,KK)),mul(D0,DD),neg(mul(L,Y)),mul(b0,hss),neg(mul(N,hkk)),mul(N,ZZ))
    if degree==0:return P0
    P1=sm(mul(sub(A1,b0),SS),mul(sub(N,B1),KK),mul(D1,DD),mul(TH,hss))
    P2=sub(mul(sub(A2,TH),SS),mul(B2,KK));P3=mul(A3,SS)
    return P0,P1,P2,P3

def verify(p):return min(p)>=0

def small(R):
    d=Data(R+1);M=d.M
    count=0
    for k in range(R+1):
        H=sub(d.d[k+1],d.d[R+1]);p=kernel(d,R,-1,k,H,0)
        assert verify(p),('small f',R,k,min(p));count+=1
    # exact triple omitted indices h<l<m in [0,R+1]
    for m in range(2,R+2):
        for l in range(1,m):
            for h in range(l):
                p=(0,)
                for i in range(h,l):
                    for j in range(l,m):
                        H=sm(d.d[i],d.d[i+1],d.d[j],d.d[j+1],neg(d.d[h]),neg(d.d[l]),neg(d.d[m]))
                        p=add(p,prod(d.delta[i+1],d.delta[j+1],kernel(d,R,i,j,H,0)))
                assert verify(p),('small g',R,h,l,m,min(p));count+=1
    return count

def main():
    import sys
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 0
    hi=int(sys.argv[2]) if len(sys.argv)>2 else 64
    assert 0<=lo<=hi<=64
    if lo==0:
        scalar_checks()
        sizes=[(R,small(R)) for R in [7,8]]
        assert sizes==[(7,92),(8,129)]
        print('small ranks',sizes,flush=True)
    n=0
    for j in range(lo,hi):
        R=max(9,j);d=Data(j+1);M=d.M
        for i in [-1]+list(range(j)):
            H=scale(M,j-R)
            if i>=0:H=add(H,d.d[i+1])
            ps=kernel(d,R,i,j,H)
            for k,p in enumerate(ps):
                assert verify(p),('FAIL',R,i,j,k,min(p))
                n+=1
        if j%8==0:print('j',j,'certified',n,flush=True)
    assert n==4*sum(j+1 for j in range(lo,hi))
    print('all shifted polynomial inequalities pass',n,flush=True)
if __name__=='__main__':main()
