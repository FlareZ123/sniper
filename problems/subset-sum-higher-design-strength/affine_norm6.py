"""All-p rank-two fixed-residue certificate, with exact quadratic-field Pell reduction.
Run in same directory as affine_residual6.py. Standard library only.
Default residue classes p == +/-2, +/-3 mod d; +/-4 optional.
"""
from fractions import Fraction as F
from math import gcd,isqrt,lcm
from collections import defaultdict
import sys
from affine_residual6 import prime_sieve,test_shape,ceildiv

D0=100000
ERR=34000
SCALE=10**40

class Q:
    """a+b*sqrt(D), exact rational coefficients; D set per shape."""
    D=2
    __slots__=('a','b')
    def __init__(self,a=0,b=0): self.a=F(a);self.b=F(b)
    @staticmethod
    def cv(a):return a if isinstance(a,Q) else Q(a)
    def __add__(self,o):o=self.cv(o);return Q(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self):return Q(-self.a,-self.b)
    def __sub__(self,o):return self+-self.cv(o)
    def __rsub__(self,o):return self.cv(o)+-self
    def __mul__(self,o):o=self.cv(o);return Q(self.a*o.a+self.D*self.b*o.b,self.a*o.b+self.b*o.a)
    __rmul__=__mul__
    def conj(self):return Q(self.a,-self.b)
    def __truediv__(self,o):o=self.cv(o);n=o.a*o.a-self.D*o.b*o.b;assert n;return self*o.conj()*F(1,n)
    def __rtruediv__(self,o):return self.cv(o)/self
    def __pow__(self,n):
        assert n>=0
        z=Q(1)
        for _ in range(n):z=z*self
        return z
    def bounds(self):
        r=isqrt(self.D*SCALE*SCALE)
        lo,hi=F(r,SCALE),F(r+1,SCALE)
        a,b=self.a+self.b*lo,self.a+self.b*hi
        return min(a,b),max(a,b)
    def absup(self):return max(map(abs,self.bounds()))
    def __repr__(self):return f'({self.a},{self.b})'

def sqfree_y(t):
    y2=8*t-4*t*t
    # y^2 = a/b, so y=sqrt(a*b)/b; extract integer square factors.
    n=y2.numerator*y2.denominator;fac=1;i=2
    while i*i<=n:
        while n%(i*i)==0:fac*=i;n//=i*i
        i+=1
    assert n>1
    return n,F(fac,y2.denominator)

def coefficients(t,x,flip):
    D,ys=sqfree_y(t);Q.D=D;y=Q(0,ys)
    r0=(4*x*(1-t)-2*t)/y
    r1=(1-4*x*x-4*x-r0*r0)/(2*y)
    alpha=8*t*t-F(3,2)*t*y-5*t+F(3,2)*y
    beta=F(3,2)*(1-t)*r0+3*t*t+16*t*x+2*t*y-2*t-F(3,2)*x*y-5*x-F(11,4)*y+F(3,2)
    gamma=(8*r0*t-6*r0*x-11*r0-6*r1*t+6*r1-10*t*t+24*t*x+10*t*y+32*t+32*x*x+8*x*y-8*x-6*y-11)/4
    if flip:beta+=8*t;gamma+=8*x+4
    K=2-5*(1-t)**2;lam=(2*t+y)/4
    if flip:lam=1-lam
    M=lcm(5,alpha.a.denominator,alpha.b.denominator,beta.a.denominator,beta.b.denominator)
    Q0=(alpha-alpha.conj())*gamma;Q1=(alpha-alpha.conj())*K*lam
    L0=Q0*M*M;L1=Q1*M*M
    assert L0.b!=0
    ar=-L1.b/L0.b
    assert ar<=0 or ar.denominator!=1, ('resonance',t,x,flip,ar)
    return D,M,alpha,beta,gamma,K,lam,L0,L1,ar

def floor(a):return a.numerator//a.denominator
def ceil(a):return -floor(-a)

def bounds_and_cut(M,L0,L1):
    lo,hi=L0.bounds();n=floor(lo);assert floor(hi)==n
    delta0=min(lo-n,n+1-hi);assert delta0>0
    acut=max(1,ceil(2*L1.absup()/delta0))
    H=lcm(L0.a.denominator,L0.b.denominator,L1.a.denominator,L1.b.denominator)
    yhi=F(isqrt(Q.D*SCALE*SCALE)+1,SCALE)
    C=1+2*(abs(L0.b)+abs(L1.b))*yhi
    delta=min(delta0/2,1/(H*H*acut*acut*C))
    dmax=floor(M*M*ERR/delta)
    l0,u0=L0.bounds();l1,u1=(L0+L1).bounds()
    err=F(M*M*ERR,D0)
    nmin=ceil(min(l0,l1)-err);nmax=floor(max(u0,u1)+err)
    return dmax,nmin,nmax,acut,delta

def sgn(a,b,D):
    # sign(a+b*sqrt(D)); integer coefficients and nonsquare D.
    if a==0:return (b>0)-(b<0)
    if b==0:return (a>0)-(a<0)
    if a>0 and b>0:return 1
    if a<0 and b<0:return -1
    v=a*a-D*b*b
    assert v!=0
    return ((v>0)-(v<0))*(1 if a>0 else -1)

def pell_unit(D):
    b=1
    while True:
        a=isqrt(1+D*b*b)
        if a*a==1+D*b*b:return a,b
        b+=1

def possible_prime(n):
    if n<2:return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37,41,43,47):
        if n%p==0:return n==p
    # Strong probable-prime witness rejection only. Never reject a prime.
    d=n-1;s=0
    while d%2==0:d//=2;s+=1
    for a in (2,3):
        if a>=n:continue
        x=pow(a,d,n)
        if x in (1,n-1):continue
        for _ in range(s-1):
            x=x*x%n
            if x==n-1:break
        else:return False
    return True

def exact_k_test(d,j,flip,znum,M,stats):
    A=2*d*d-2*d+1;L=4*d-3;T=A-L;W=T*(3*d-1)*(2*d-2*j-1)
    X=A-j*L;Y=A+(d-j)*L;t=T*X*Y;base=j*(d-j)*L*L
    B2=-2*d*j-d+2*j;rad=8*d*j-4*j*j-4*j+1
    e=-3*j*j-(12*j+4 if flip else 4*j)
    k,rem=divmod(M*(base+A*e)+A*d*znum,M);assert rem==0
    pmin=d*d+2;amin=A*pmin-L
    root=(-W*B2+isqrt(W*W*d*d*rad))//(2*A)
    E=ceildiv(4*W,pmin)+ceildiv(W*L+abs(t),amin)
    if not root-E<=k<=root+1+E:return
    stats['pell_window']+=1
    test_shape(d,j,stats)


def check_pell(c,res,flip,t,x,coeff,stats):
    D,M,alpha,beta,gamma,K,lam,L0,L1,ar=coeff
    dmax,nmin,nmax,acut,delta=bounds_and_cut(M,L0,L1)
    assert dmax>=D0
    aa,bb=pell_unit(D);Nmax=max(abs(nmin),abs(nmax));assert Nmax>0
    BX=isqrt(2*aa*Nmax);BY=isqrt((2*aa*Nmax)//D)
    AY=int(M*alpha.b);BY0=int(M*beta.b);AX=int(M*alpha.a);BX0=int(M*beta.a)
    assert M*alpha.b==AY and M*beta.b==BY0 and M*alpha.a==AX and M*beta.a==BX0
    assert AY>0 and AY*D0+BY0>0
    # The chosen positive radical approximation guarantees X>0 at any actual root:
    # X=M*(alpha.b*sqrt(D)*d+beta.b*sqrt(D)+gamma/d+O(d^-2))>0.
    # Check explicit crude inequality: |d(z-alpha*d-beta)| <= 124 for d>=2049.
    assert AY*D0+BY0>124*M//D0+1
    Ymax=AY*dmax+BY0
    print('shape',c,res,'F' if flip else 'D',str(t),str(x),'D,M',D,M,'a_required',ar,
          'dmax',dmax,'norm',nmin,nmax,'seedbox',BX,BY,'acut',acut,flush=True)
    for y0 in range(-BY,BY+1):
        lo=max(0,D*y0*y0+nmin);hi=D*y0*y0+nmax
        if hi<lo:continue
        xl=isqrt(lo-1)+1 if lo else 0;xh=min(BX,isqrt(hi))
        for ax in range(xl,xh+1):
            for x0 in ((ax,-ax) if ax else (0,)):
                N=x0*x0-D*y0*y0
                if N==0 or sgn(x0,y0,D)<=0:continue
                an=abs(N);s=x0*x0+D*y0*y0-an*aa;v=2*x0*y0
                if sgn(s,v+an*bb,D)<0 or sgn(s,v-an*bb,D)>=0:continue
                stats['pell_seeds']+=1
                X,Y=x0,y0
                while True:
                    if X>=0 and Y>=0 and Y>Ymax:break
                    stats['pell_states']+=1
                    if X>0 and Y>0 and (Y-BY0)%AY==0:
                        d=(Y-BY0)//AY
                        if D0<=d<=dmax and d%abs(c)==res and d%2:
                            znum=X+AX*d+BX0
                            A=2*d*d-2*d+1;L=4*d-3;g=gcd(A,L)
                            if (g*znum)%M==0:
                                stats['pell_lattice']+=1
                                if possible_prime(d):
                                    stats['pell_prime_retained']+=1
                                    jf=t*d+x;assert jf.denominator==1
                                    j=int(jf);assert 1<=j<=d-2
                                    exact_k_test(d,j,flip,znum,M,stats)
                    X,Y=aa*X+D*bb*Y,bb*X+aa*Y


def shapes(classes):
    for c in classes:
        n=abs(c)
        for res in range(1,n):
            if gcd(res,n)!=1:continue
            qs=range(1,n) if c>0 else range(-n+1,0)
            q=next(q for q in qs if (1+q*res)%c==0)
            t=F(q,c);x=F(1,c)
            yield c,res,False,t,x
            yield c,res,True,1-t,-1-x

def main(classes):
    pr=prime_sieve(D0-1)
    for c,res,flip,t,x in shapes(classes):
        assert F(1,4)<=t<=F(3,4) and abs(x)<=F(3,2)
        stats=defaultdict(int);stats['survivors']=[]
        # For each normalized shape, test every small prime; both orientations are harmless.
        for d in range(2049,D0,2):
            if not pr[d] or d%abs(c)!=res:continue
            jf=t*d+x;assert jf.denominator==1
            j=int(jf)
            if not 1<=j<=d-2:continue
            stats['small_shapes']+=1;test_shape(d,j,stats)
        check_pell(c,res,flip,t,x,coefficients(t,x,flip),stats)
        print('result',c,res,'F' if flip else 'D',dict(stats),flush=True)
        assert not stats['survivors']
if __name__=='__main__':main(list(map(int,sys.argv[1:])) or [-3,-2,2,3])
