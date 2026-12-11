"""All-p centered rank-two signed-residue certificate. Exact integer/Fraction arithmetic.
Agent 5: use a Gauss-reduced lattice rectangle, not Pell seed enumeration.
"""
from fractions import Fraction as F
from math import gcd,isqrt,lcm
from collections import Counter
from itertools import product
import sys,time

class Q:
    """a+b*sqrt(n), with class-level positive nonsquare n (or n=1 folded rationally)."""
    n=2
    __slots__=('a','b')
    def __init__(self,a=0,b=0):
        self.a=F(a);self.b=F(b)
        if self.n==1:self.a+=self.b;self.b=F(0)
    @staticmethod
    def cv(a):return a if isinstance(a,Q) else Q(a)
    def __add__(self,o):o=self.cv(o);return Q(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self):return Q(-self.a,-self.b)
    def __sub__(self,o):return self+-self.cv(o)
    def __rsub__(self,o):return self.cv(o)+-self
    def __mul__(self,o):o=self.cv(o);return Q(self.a*o.a+self.n*self.b*o.b,self.a*o.b+self.b*o.a)
    __rmul__=__mul__
    def conj(self):return Q(self.a,-self.b)
    def __truediv__(self,o):o=self.cv(o);v=o.a*o.a-self.n*o.b*o.b;assert v;return self*o.conj()*F(1,v)
    def __rtruediv__(self,o):return self.cv(o)/self
    def __pow__(self,n):
        assert n>=0
        z=Q(1)
        for _ in range(n):z=z*self
        return z
    def bounds(self,scale=10**100):
        if self.b==0:return self.a,self.a
        r=isqrt(self.n*scale*scale)
        lo,hi=F(r,scale),F(r+1,scale)
        a,b=self.a+self.b*lo,self.a+self.b*hi
        return min(a,b),max(a,b)
    def absup(self):return max(map(abs,self.bounds()))
    def __repr__(self):return f'({self.a},{self.b})'

def coeff(c,h,e,flip):
    n=h*(2*c-h);m=isqrt(n)
    Q.n=1 if m*m==n else n
    t=F(h,c);x=F(e,c);y=Q(F(2*m,c)) if Q.n==1 else Q(0,F(2,c))
    r0=(4*x*(1-t)-2*t)/y
    r1=(1-4*x*x-4*x-r0*r0)/(2*y)
    alpha=8*t*t-F(3,2)*t*y-5*t+F(3,2)*y
    beta=F(3,2)*(1-t)*r0+3*t*t+16*t*x+2*t*y-2*t-F(3,2)*x*y-5*x-F(11,4)*y+F(3,2)+8*flip*t
    gamma=(8*r0*t-6*r0*x-11*r0-6*r1*t+6*r1-10*t*t+24*t*x+10*t*y+32*t+32*x*x+8*x*y-8*x-6*y-11)/4+flip*(8*x+4)
    K=2-5*(1-t)**2;lam=(1-2*flip)*(2*t+y)/4+flip
    return n,alpha,beta,gamma,K*lam

def floor(a):return a.numerator//a.denominator
def ceil(a):return -floor(-a)
def cd(a,b):return -(-a//b)

def max_d(c,co,d0,step,D0,E):
    n,al,be,ga,kl=co
    V=ga.absup()+kl.absup()+F(E,D0)
    if Q.n==1:
        a=5*al.a*step;b=5*(al.a*d0+be.a)
        den=lcm(a.denominator,b.denominator)
        A=int(a*den);B=int(b*den);g=gcd(A,den)
        rem=B%g;assert rem!=0,('rational resonance',c,co)
        gap=F(min(rem,g-rem),5*den)
        return floor(V/gap),V
    # Use the universal g=5 grid for the scaled norm.
    S=100*n*c**4
    L0=S*(al-al.conj())*ga;L1=S*(al-al.conj())*kl
    assert L0.a.denominator==L0.b.denominator==1
    assert (c*L1.a).denominator==(c*L1.b).denominator==1
    assert L0.b!=0 and (-(L1.b/L0.b)<=0 or (L1.b/L0.b).denominator!=1)
    lo,hi=L0.bounds();fl=floor(lo);assert floor(hi)==fl
    gap0=min(lo-fl,fl+1-hi);assert gap0>0
    ucut=max(1,ceil(2*L1.absup()/gap0))
    H=1+(L0-L0.conj()).absup()+(L1-L1.conj()).absup()
    gap=min(gap0/2,1/(c*c*ucut*ucut*H))
    err=S*((al-al.conj()).absup()*E+(be-be.conj()).absup()*V+V*V/D0)
    return min(floor(err/gap),10**30*c**45),V

def gauss(B,H,W):
    """Unimodular weighted reduction. H,W positive integer scales."""
    x,y=B
    H2=H*H;W2=W*W
    def dot(v,w):return H2*v[0]*w[0]+W2*v[1]*w[1]
    nx=dot(x,x);ny=dot(y,y)
    while True:
        if ny<nx:x,y,nx,ny=y,x,ny,nx
        mu=(2*dot(x,y)+nx)//(2*nx)
        if mu==0:return x,y
        y=(y[0]-mu*x[0],y[1]-mu*x[1]);ny=dot(y,y)

def linear_interval(a,b,lo,hi):
    """Integers i with lo <= a*i+b <= hi. None means impossible; (None,None) all."""
    if a==0:return (None,None) if lo<=b<=hi else None
    if a>0:return cd(lo-b,a),(hi-b)//a
    return cd(hi-b,a),(lo-b)//a

def lattice_rect(B,klo,khi,rlo,rhi):
    """Enumerate all points in rectangle of full-rank integer lattice B.
    Both basis transformations and bounds are exact; performance does not enter correctness.
    Return generator; caller can reuse reduced basis B from gauss().
    """
    x,y=B;det=x[0]*y[1]-x[1]*y[0];assert det
    if det<0:y=(-y[0],-y[1]);det=-det
    # j=(-x_r*k+x_k*r)/det; exact extrema at the four corners.
    a,b=-x[1],x[0]
    low=a*(klo if a>=0 else khi)+b*(rlo if b>=0 else rhi)
    high=a*(khi if a>=0 else klo)+b*(rhi if b>=0 else rlo)
    for j in range(cd(low,det),high//det+1):
        I=linear_interval(x[0],j*y[0],klo,khi)
        J=linear_interval(x[1],j*y[1],rlo,rhi)
        if I is None or J is None:continue
        lo=max(v for v in (I[0],J[0]) if v is not None)
        hi=min(v for v in (I[1],J[1]) if v is not None)
        for i in range(lo,hi+1):
            yield i*x[0]+j*y[0],i*x[1]+j*y[1]

def possible_prime(n):
    if n<2:return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37,41,43,47):
        if n%p==0:return n==p
    d=n-1;s=0
    while d%2==0:d//=2;s+=1
    for a in (2,3,5):
        if a>=n:continue
        x=pow(a,d,n)
        if x in (1,n-1):continue
        for _ in range(s-1):
            x=x*x%n
            if x==n-1:break
        else:return False
    return True

def k_parameters(d,j,flip):
    A=2*d*d-2*d+1;L=4*d-3;T=A-L;R=(3*d-1)*(2*d-2*j-1);W=T*R
    X=A-j*L;Y=A+(d-j)*L;t=T*X*Y;base=j*(d-j)*L*L
    B2=-2*d*j-d+2*j;B1=-2*d*d+2*d*j+3*d+2*j-2;B0=4*d-4*j-2
    C3=-j*(d-j);C2=d*j+d-j*j-2*j;C1=-d+2*j+1
    pmin=d*d+2;amin=A*pmin-L;rad=8*d*j-4*j*j-4*j+1
    root=(-W*B2+isqrt(W*W*d*d*rad))//(2*A)
    err=cd(4*W,pmin)+cd(W*L+abs(t),amin)
    low,high=root-err,root+1+err
    k0=base+A*(-3*j*j-4*j-flip*(8*j+4))
    return A,L,T,R,W,X,Y,t,B2,B1,B0,C3,C2,C1,pmin,low,high,k0

def test_k(d,j,flip,k,pars,stats):
    A,L,T,R,W,X,Y,t,B2,B1,B0,C3,C2,C1,pmin,low,high,k0=pars
    if not low<=k<=high:return
    stats['quotients']+=1
    v,rem=divmod(t-L*k,A);assert rem==0
    q2=C3*R;q1,rem=divmod(B2*X*Y+C2*A*R+L*q2,A);assert rem==0
    q0,rem=divmod(B1*X*Y+C1*A*R+L*q1,A);assert rem==0
    P2=A*k*k+B2*W*k+C3*W*W
    P1=2*A*k*v+B1*W*k+W*T*q1
    P0=A*v*v+B0*W*k+W*T*q0
    if abs(P2)*pmin*pmin>abs(P1)*pmin+abs(P0):
        stats['dominant']+=1;return
    if P2==0:
        stats['linear']+=1
        if P1==0:assert P0!=0;return
        num,den=-P0,P1;roots=[num//den] if num%den==0 else []
    else:
        stats['discriminants']+=1
        delta=P1*P1-4*P2*P0
        if delta<0:return
        S=isqrt(delta)
        if S*S!=delta:return
        stats['squares']+=1
        roots=[num//(2*P2) for num in (-P1+S,-P1-S) if num%(2*P2)==0]
    for p in set(roots):
        stats['integral_roots']+=1
        if p<pmin:continue
        stats['large_roots']+=1
        if (not flip and (j*p-1)%d) or (flip and ((j+1)*p+1)%d):continue
        u,rem=divmod(k*p+v,W)
        if rem or not 2<=u<=p-2:continue
        l,rem=divmod(u-1+j*p,2)
        if rem or not 1<=l<d*p:continue
        if flip:u,l=p-u,d*p-l-1
        if l%d or u%(d*d):continue
        assert u*(u-1)*(d*p-1)*(d*p-2)==(p-1)*l*((p+2*u)*d*p-4*u-2*p*l)
        raise AssertionError(('survivor',d,j,flip,p,u,l,k))

def test_shape(d,j,flip,stats,z5=None):
    pars=k_parameters(d,j,flip)
    A,L,T,R,W,X,Y,t,B2,B1,B0,C3,C2,C1,pmin,low,high,k0=pars
    g=gcd(A,L)
    if z5 is not None:
        if (g*z5)%5:return
        k,rem=divmod(5*k0+A*d*z5,5);assert rem==0
        test_k(d,j,flip,k,pars,stats)
    else:
        step=A*d//g
        for z in range(cd(low-k0,step),(high-k0)//step+1):test_k(d,j,flip,k0+step*z,pars,stats)

def test_branch(c,h,E,flip,stats):
    e=E-flip*c;d0=(-e*pow(h,-1,c))%c;step=c
    if c%2:
        if d0%2==0:d0+=c
        step*=2
    assert d0%2
    co=coeff(c,h,e,flip)
    n,al,be,ga,kl=co
    b_eff=max(2,cd(c*c,n))
    Dmin=max(2049,2*c+1)
    D0=max(Dmin,128*b_eff)
    # The proof of the uniform estimate only needs y >= 2/sqrt(b_eff).
    err=2000*b_eff*b_eff*(isqrt(b_eff-1)+1)
    dmax,V=max_d(c,co,d0,step,D0,err)
    # d<=2048 prior theorem; small d with d<128b_eff use exact quotient scan.
    for d in range(d0+step*cd(Dmin-d0,step),D0,step):
        if not possible_prime(d):continue
        j=(h*d+e)//c
        assert (h*d+e)%c==0
        if not 1<=j<=d-2:continue
        stats['small_shapes']+=1;test_shape(d,j,flip,stats)
    if dmax<D0:return dmax
    # One rational approximation valid throughout [D0,dmax].
    scale=1<<(2*dmax.bit_length()+32)
    ml=F(isqrt(Q.n*scale*scale),scale)
    slope=5*(al.a+al.b*ml)*step
    intercept=5*((al.a+al.b*ml)*d0+be.a+be.b*ml)
    app_err=5*(abs(al.b)*dmax+abs(be.b))/scale
    q=lcm(slope.denominator,intercept.denominator)
    a=int(slope*q);b=int(intercept*q)
    assert slope*q==a and intercept*q==b
    # For rational branch q can be small. For irrational q has ample precision.
    B=((1,a%q),(0,q))
    gl,gh=ga.bounds(scale);kl0,kl1=kl.bounds(scale)
    vlow=gl+min(0,kl0);vhigh=gh+max(0,kl1)
    D=D0
    while D<=dmax:
        upper=min(2*D-1,dmax)
        klo=cd(D-d0,step);khi=(upper-d0)//step
        if klo<=khi:
            vl=vlow-F(err,D);vh=vhigh+F(err,D)
            L=5*vl/(upper if vl>=0 else D)-app_err
            H=5*vh/(D if vh>=0 else upper)+app_err
            rlo=-b-floor(q*H);rhi=-b-ceil(q*L)
            if rlo<=rhi:
                stats['rectangles']+=1
                B=gauss(B,max(1,rhi-rlo),max(1,khi-klo))
                assert abs(B[0][0]*B[1][1]-B[0][1]*B[1][0])==q
                for k,r in lattice_rect(B,klo,khi,rlo,rhi):
                    stats['lattice_points']+=1
                    d=d0+step*k
                    z5,rem=divmod(a*k-r,q);assert rem==0
                    A=2*d*d-2*d+1;L0=4*d-3
                    if (gcd(A,L0)*z5)%5:continue
                    stats['actual_grid']+=1
                    if not possible_prime(d):continue
                    j,rem=divmod(h*d+e,c);assert rem==0
                    if not 1<=j<=d-2:continue
                    stats['possible_prime']+=1
                    test_shape(d,j,flip,stats,z5)
        D*=2
    return dmax

def selftest():
    import random
    random.seed(427605)
    for _ in range(3000):
        q=random.randint(1,80);a=random.randint(-200,200)
        klo=random.randint(-80,80);khi=klo+random.randint(0,100)
        rlo=random.randint(-500,500);rhi=rlo+random.randint(0,150)
        B=gauss(((1,a%q),(0,q)),max(1,rhi-rlo),max(1,khi-klo))
        got=set(lattice_rect(B,klo,khi,rlo,rhi))
        expected={(k,a*k-q*l) for k in range(klo,khi+1) for l in range(cd(a*k-rhi,q),(a*k-rlo)//q+1)}
        assert got==expected,(q,a,klo,khi,rlo,rhi,B,got^expected)
    print('rectangle selftest PASS 3000',flush=True)

def main(classes):
    for c in classes:
        start=time.monotonic();total=Counter();mx=0;shapes=0
        for h,E,flip in product(range(1,c),(-1,1),(0,1)):
            if gcd(h,c)!=1:continue
            stats=Counter();dmax=test_branch(c,h,E,flip,stats)
            shapes+=1;mx=max(mx,dmax);total.update(stats)
            print('branch',c,h,E,flip,'dmax',dmax,dict(stats),flush=True)
        print('TOTAL',c,'shapes',shapes,'dmax',mx,dict(total),'seconds',round(time.monotonic()-start,3),flush=True)

if __name__=='__main__':
    if sys.argv[1:]==['--test']:selftest()
    else:main(list(map(int,sys.argv[1:])) or [5])
