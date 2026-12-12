"""Exact compact certificate for the first five adjacent half-integer pairs."""
from fractions import Fraction as F
from math import factorial, comb, lcm

class Poly:
    def __init__(self, p):
        self.D=lcm(*(x.denominator for x in p))
        self.p=[int(x*self.D) for x in p]
        d=len(p)-1
        self.L=lcm(*(comb(d,k) for k in range(d+1)))
        self.M=[self.L//comb(d,k) for k in range(d+1)]
    def bounds(self,l,h):
        # Horner shift to power coefficients on [0,1], then Bernstein.
        a=[self.p[-1]]
        for c in reversed(self.p[:-1]):
            a=[l*a[0]+c]+[l*a[k]+(h-l)*a[k-1] for k in range(1,len(a))]+[(h-l)*a[-1]]
        a=[v*m for v,m in zip(a,self.M)]; b=[a[0]]
        while len(a)>1:
            a=[x+y for x,y in zip(a,a[1:])]; b.append(a[0])
        return F(min(b),self.D*self.L),F(max(b),self.D*self.L)

def jpoly(r,N):
    p=[F(0)]*(2*N+1)
    t=F(1,2**r*factorial(r))
    for n in range(N+1):
        p[2*n]=t
        t=-t/F(4*(n+1)*(n+r+1))
    return Poly(p)

def wpoly(r,N):
    p=[F(0)]*(2*N+2*r+2)
    t=F(r,2**(2*r)*factorial(r)**2)
    for n in range(N+1):
        p[2*r+1+2*n]=t
        t=-t*F(2*r+2*n+1,2*(r+n)*(2*r+n+1)*(n+1))
    return Poly(p)

def ju(r,s):
    # j_r(s), j'_r(s) interval enclosures, even alternating truncation.
    N=2*((2*((s.numerator+s.denominator-1)//s.denominator)+41)//2)
    t=(s/2)**r/factorial(r)
    u=t; v=r*t/s
    for n in range(1,N+1):
        t=-t*s*s/F(4*n*(n+r))
        u+=t; v+=(r+2*n)*t/s
    n=N+1
    assert s*s*(r+2*n)<4*n*(n+r)*(r+2*n-2)
    # Consecutive derivative term ratio decreases thereafter:
    # (r+2n)/(r+2n-2) decreases, n(n+r) increases.
    t=-t*s*s/F(4*n*(n+r))
    return (u+t,u),(v+(r+2*n)*t/s,v)

def mul(a,b):
    p=[x*y for x in a for y in b];return min(p),max(p)
def sq(a):
    return (F(0) if a[0]<=0<=a[1] else min(x*x for x in a), max(x*x for x in a))
def sign(a):
    assert a[0]>0 or a[1]<0,('uncertain sign',a)
    return 1 if a[0]>0 else -1

def ww(r,s):
    u,v=ju(r,s);p=mul(u,v);u2=sq(u);v2=sq(v);d=s*s-r*r
    return ((s*s*p[0],s*s*p[1]),(s*p[0]+s*s*v2[0]-d*u2[1],s*p[1]+s*s*v2[1]-d*u2[0]))

def certify(r):
    assert 4*(2*r+1)**3>(r+1)**4
    # Entire early intervals, not a grid test. Alternating remainders:
    # J_r/s^r ratio = s^2/[4(n+1)(n+r+1)],
    # W ratio = s^2*(r+n+1/2)/[(r+n)(2r+n+1)(n+1)].
    N=20
    assert (r+2)**2<4*(N+1)*(N+r+1)
    assert 3*(r+1)**2<2*(2*r+N+1)*(N+1) # ratio <1 for n>=N
    jl=jpoly(r,N+1); wl=wpoly(r,N+1); wh=wpoly(r,N)
    B=F(r+1,4)
    jmin=min(jl.bounds(k,k+1)[0] for k in range(r+2))
    earlylo=min(wl.bounds(k,k+1)[0] for k in range(r+1))
    earlyhi=max(wh.bounds(k,k+1)[1] for k in range(r+1))
    assert jmin>0 and earlylo>-B and earlyhi<B
    assert ww(r,F(r+1))[1][1]<0
    W,D=ww(r,F(r+2)); assert W[1]<-B and D[1]<0
    # A monotone critical phase implies each sign change on a 1/4-cell
    # encloses exactly one extremum and no extremum is missed.
    a=F(r+2); prev=-1; prev_abs=B; n=0; min_gap=None
    while True:
        b=a+F(1,4); sg=sign(ww(r,b)[1])
        if sg!=prev:
            l,h=a,b
            while h-l>F(1,2048):
                m=(l+h)/2
                if sign(ww(r,m)[1])==prev:l=m
                else:h=m
            m=(l+h)/2
            v=ww(r,m)[0]
            # |W''(s)|<=6s^2 for s>=r+1, by the Bessel ODE and
            # integral bounds |J_r|, |J'_r| <=1. Taylor at true extremum.
            err=3*h*h*((h-l)/2)**2
            box=(v[0]-err,v[1]+err)
            assert sign(box)==(-1 if n%2==0 else 1)
            ab=sorted(map(abs,box))
            gap=ab[0]-prev_abs
            assert gap>0,('not a record',r,n,float(gap))
            min_gap=gap if min_gap is None else min(min_gap,gap)
            prev_abs=ab[1]; n+=1
            print('r',r,'critical',n,'bracket',str(l),str(h),'absolute range',float(ab[0]),float(ab[1]),flush=True)
            if l>=4*r:break
        a=b;prev=sg
        assert a<4*r+10
    print('PASS',r,'extrema',n,'min certified increase',float(min_gap),'early bound',str(B),flush=True)
    return n,min_gap

if __name__=='__main__':
    stats=[certify(r) for r in range(1,6)]
    assert min(gap for n,gap in stats)>F(3,100)
    print('all PASS; certified extrema',sum(n for n,gap in stats))
