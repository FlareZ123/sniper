"""Exact finite arithmetic proof for matching-type cone profiles.
No graph enumeration; arbitrary graph topology is covered by the p-adic bounds.
"""
import sympy as s
from fractions import Fraction as F
from math import gcd,lcm
u,d=s.symbols('u d')

def vp(x,p):
    x=F(x)
    if not x:return float('inf')
    a,b=abs(x.numerator),x.denominator
    n=0
    while a%p==0:a//=p;n+=1
    while b%p==0:b//=p;n-=1
    return n

def poly_data(f):
    a,b=s.fraction(s.cancel(f))
    return [[F(v) for v in reversed(s.Poly(z,d).all_coeffs())] for z in [a,b]]

def fstable(data,p):
    # returns exponent k of d factored, unit-constant valuation, r>=1 threshold
    shifts=[];vals=[];R=1
    for a in data:
        k=next(i for i,v in enumerate(a) if v)
        shifts.append(k);v0=vp(a[k],p);vals.append(v0)
        for i,v in enumerate(a[k+1:],1):
            if v:R=max(R,(v0-vp(v,p))//i+1)
    return shifts[0]-shifts[1],vals[0]-vals[1],R

def data(k,b):
    l=k+(k+1)*b;a=k-1
    L=lcm(2,b//gcd(a,b));H=a*L//b
    if (k*L+l*H)%2:L*=2;H*=2
    N=L+H;M=N+(k*L+l*H)//2
    g=gcd(l*N,l+1);A=l*N//g;B=(l+1)//g;C=(l+1)*N//g
    x=s.Rational(1,k+1);y=s.Rational(1,l+1);t=1/(N*u);h=1/(M*u)
    cl=(k+1)*N*u/(k*N*u-k-1);ch=C*u/(A*u-B)
    c=1/(1-x-y);e=1/(1-2*x);f=1/(1-2*y)
    ll=cl+e+a*c;hh=b*c+(l-b)*f
    Uyy=s.cancel((1-2*t)*(t-h/2)+(y-t)**2)
    ld=s.cancel(ll/(ll*ll-e*e));lo=s.cancel(e/(ll*ll-e*e))
    fs=[s.cancel(z.subs(u,(d+B)/A)) for z in [ch,ld,lo,Uyy]]
    pd=list(map(poly_data,fs));const=[c,e,f,hh]
    ps=set()
    for z in const+[v for pair in pd for arr in pair for v in arr if v]:
        z=F(z);ps.update(s.factorint(abs(z.numerator)));ps.update(s.factorint(z.denominator))
    bounds={}
    for p in sorted(ps):
        out=[fstable(z,p) for z in pd]
        assert out[0][0]==-1 and out[2][0]==0 and out[3][0]==0 and out[1][0]>=0,(k,b,out)
        h0=out[0][1];lc=min(out[1][1],out[2][1]);hmin=min(vp(hh,p),vp(f,p));cc=vp(c,p);w=out[3][1]
        R=max(z[2] for z in out)
        R=max(R,h0-hmin+1,h0-2*cc-lc+1,h0+(w-min(hmin,2*cc+lc))//2+1)
        if R>1:bounds[p]=R-1
    return locals()

def gate(dat,u0):
    k,b,l,N,A,B=map(dat.get,['k','b','l','N','A','B']);dd=A*u0-B
    c,e,f,hh=[dat[z] for z in ['c','e','f','hh']]
    for p,r in s.factorint(dd).items():
        ch,ld,lo,Uyy=[z.subs(d,dd) for z in dat['fs']]
        h=vp(ch,p);lc=min(vp(ld,p),vp(lo,p));hmin=min(vp(hh,p),vp(f,p));cc=vp(c,p);w=vp(Uyy,p)
        if h<hmin and lc+2*cc-h>0 and -2*h+min(hmin,2*cc+lc)>w:return p
    return None

def star_gate(dat,u0):
    if dat['b']!=1:return None
    a=dat['a'];cl=dat['cl'].subs(u,u0);ch=dat['ch'].subs(u,u0)
    c,e,f,hh=[dat[z] for z in ['c','e','f','hh']]
    L=cl+e+a*c;H=ch+hh;W=dat['Uyy'].subs(u,u0)
    dd=dat['A']*u0-dat['B']
    for p in s.factorint(dd):
        vv=min(vp(z,p) for z in [L,H,c,e,f])
        if vp(e,p)<=vv or vp(f,p)<=vv:continue
        def mod(z):
            v=F(z)*F(p)**(-vv)
            assert v.denominator%p!=0
            return v.numerator*pow(v.denominator,-1,p)%p
        x,y,z=map(mod,[L,H,c]);det=(pow(y,a-1,p)*(x*y-a*z*z))%p
        if det and vp(W,p)<-vv:return p
    return None

def candidates(k,b):
    dat=data(k,b);bounds=dat['bounds'];D=s.prod(p**r for p,r in bounds.items());A,B=dat['A'],dat['B']
    minu=max(1,(dat['l']-b+1+dat['H']-1)//dat['H'])
    cand=[];passed=[]
    for dd in s.divisors(D):
        if (dd+B)%A:continue
        u0=(dd+B)//A
        if u0<minu:continue
        cand.append(u0)
        if not gate(dat,u0) and not star_gate(dat,u0):passed.append(u0)
    return dat,D,minu,cand,passed

if __name__=='__main__':
    solved=[(k,1) for k in range(2,31)]+[(3,2),(3,3),(4,3),(6,3),(7,3),(8,3)]
    for k,b in solved:
        dat,D,mn,cs,ps=candidates(k,b)
        assert not ps,(k,b,ps)
        print((k,b,dat['l']), 'N',dat['N'],'d',dat['A'],dat['B'],'bound',dat['bounds'],
              'minu',mn,'all candidates and gates',[(v,gate(dat,v),star_gate(dat,v)) for v in cs])
    print("All",len(solved),"fixed profiles excluded.")
