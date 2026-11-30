"""Exact certificates and numerical illustrations for microscopic root limits."""
from fractions import Fraction as F
import sympy as sp
import mpmath as mp

def mul(a,b,cap=None):
    n=len(a)+len(b)-1 if cap is None else min(len(a)+len(b)-1,cap+1)
    c=[0]*n
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            if i+j<n:c[i+j]+=x*y
    return c

def powpoly(a,k,cap=None):
    p=[1]
    while k:
        if k&1:p=mul(p,a,cap)
        k//=2
        if k:a=mul(a,a,cap)
    return p

def coef(a,j):return a[j] if 0<=j<len(a) else 0

def gapcount(n,R,k,cycle):
    ell=(2*R+1)*k-n
    if ell<0:return 0
    Q=[1]*(2*R+1)
    if cycle:
        numerator=n*coef(powpoly(Q,k,ell),ell)
        assert numerator%k==0
        return numerator//k
    A=mul([1]*(R+1),[1]*(R+1))
    return coef(mul(A,powpoly(Q,k-1,ell),ell),ell)

def brute(n,R,cycle):
    N=[]
    for i in range(n):
        N.append(sum(1<<j for j in range(n) if (min(abs(i-j),n-abs(i-j)) if cycle else abs(i-j))<=R))
    out=[0]*(n+1)
    for S in range(1,1<<n):
        covered=0
        for i in range(n):
            if S>>i&1:covered|=N[i]
        if covered==(1<<n)-1:out[S.bit_count()]+=1
    return out

def exact():
    y=F(43,100);d=1+y+y*y;V=y*y+3-4/(y+2)
    assert (1+y)**3/d<F(91,50)
    assert y**4*d**13>4*(1+V**2)
    q=[[1],[91,1],[-819,82,1]]
    for n in range(3,13):
        f=[0]*(n+1)
        for j,c in [(1,1),(2,-50),(3,2500)]:
            for k,v in enumerate(q[n-j]):
                f[k]+=91*c*v;f[k+1]+=c*v
        q.append(f)
    signs=lambda f: ''.join('+' if x>0 else '-' if x<0 else '0' for x in f)
    expected=['+-+++','++++++','+++++++','-+++++++','-++++++++','++++++++++','+++++++++++','++++++++++++','-++++++++++++']
    assert [signs(q[n]) for n in range(4,13)]==expected
    def value(n,a,b):
        q=[1,a,a*(a-2*b)]
        for i in range(3,n+1):q.append(a*(q[i-1]-b*q[i-2]+b*b*q[i-3]))
        return q[n]
    assert all(value(n,2,1)==0 for n in (4,7,8))
    assert value(12,183,100)==238382586442668279430161
    print('gap certificate exact')
    checked=0
    for n in range(3,13):
        for R in range(1,5):
            for cycle in (False,True):
                got=brute(n,R,cycle)
                for k in range(1,n+1):
                    assert got[k]==gapcount(n,R,k,cycle),(n,R,k,cycle)
                    checked+=1
    print('powered graph gap coefficient checks:',checked)
    L=sp.symbols('L');x=sp.symbols('x')
    f=L**3-x*(L**2+L+1)
    for lam,expect in [(-1,-sp.Rational(1,2)),(sp.I,-(1+sp.I)/4),(-sp.I,-(1-sp.I)/4)]:
        assert sp.simplify(f.subs({x:-1,L:lam}))==0
        assert sp.simplify((-sp.diff(f,x)/sp.diff(f,L)/L).subs({x:-1,L:lam})-expect)==0
    for lam,others,expect in [(-1,[sp.I,-sp.I],0),(sp.I,[-1,-sp.I],(1+sp.I)/2),(-sp.I,[-1,sp.I],(1-sp.I)/2)]:
        assert sp.simplify((lam**2-1)/((lam-others[0])*(lam-others[1]))-expect)==0
    for sign in (-1,1):
        l=-1+sign*sp.sqrt(2)*sp.I;x0=(-7+sign*4*sp.sqrt(2)*sp.I)/3;nu=x0-2*l
        assert sp.simplify(f.subs({x:x0,L:l}))==0
        assert sp.simplify(sp.diff(f,L).subs({x:x0,L:l}))==0
        assert sp.simplify(f.subs({x:x0,L:nu}))==0
        assert sp.simplify(l*sp.conjugate(l))==3 and sp.simplify(nu*sp.conjugate(nu))==1
        assert sp.simplify(l*l+x0)!=0
    print('junction and endpoint algebra exact')

def illustrate():
    mp.mp.dps=60
    for r in range(3):
        a=mp.sqrt(3)/2
        s=mp.findroot(lambda x: mp.cos(a*x-r*mp.pi/3)-(-1)**(r+1)*mp.exp(-3*x/2)/2,((r*mp.pi/3)/a,(mp.pi+r*mp.pi/3)/a),solver='anderson')
        zstar=-s**3
        vals=[]
        for m in (30,100,300):
            n=3*m-r
            # Truncated scaled series; numerical illustrations only.
            cs=[]
            for cyc in (False,True):
                cs.append([mp.mpf(gapcount(n,1,m+j,cyc))/mp.mpf(m)**(3*j+r)/(3 if cyc else 1) for j in range(26)])
            roots=[mp.findroot(lambda z:mp.polyval(c[::-1],z),zstar) for c in cs]
            vals.append((m,float(roots[0]),float(roots[1]),float(m*(roots[0]-roots[1]))))
        print('r=',r,'limit',float(zstar),'displacement',float(-4*zstar),'finite illustrations',vals)

if __name__=='__main__':
    exact()
    illustrate()
