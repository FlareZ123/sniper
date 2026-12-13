"""Exact polynomial dual certificate for Agent 6's Cartan-cubic obstruction.
Only Python standard library. Coordinates t in [0,1], x in [-1,1].
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache

class P(dict):
    """Sparse polynomial in t,x, with rational coefficients."""
    def __init__(self, value=0):
        if isinstance(value,dict): super().__init__((k,F(v)) for k,v in value.items() if v)
        else: super().__init__({(0,0):F(value)} if value else {})
    def __add__(a,b):
        b=P(b); c=dict(a)
        for k,v in b.items(): c[k]=c.get(k,0)+v
        return P(c)
    __radd__=__add__
    def __neg__(a): return P({k:-v for k,v in a.items()})
    def __sub__(a,b): return a+-P(b)
    def __rsub__(a,b): return P(b)+-a
    def __mul__(a,b):
        b=P(b); c={}
        for (i,j),v in a.items():
            for (k,l),w in b.items():
                e=(i+k,j+l);c[e]=c.get(e,0)+v*w
        return P(c)
    __rmul__=__mul__
    def __truediv__(a,b): return a* (F(1)/b)
    def __pow__(a,n):
        assert n>=0
        out=P(1)
        while n:
            if n&1:out=out*a
            a=a*a;n//=2
        return out
    def d(a,k):
        return P({(i-(k==0),j-(k==1)):v*(i if k==0 else j) for (i,j),v in a.items() if (i if k==0 else j)})
    def divt(a):
        assert all(i>0 for i,j in a)
        return P({(i-1,j):v for (i,j),v in a.items()})
    def div1mt(a):
        # exact division by 1-t, by ascending coefficient recurrence
        out={}
        for j in {j for i,j in a}:
            n=max(i for i,k in a if k==j);c=F(0)
            for i in range(n):c+=a.get((i,j),0);out[i,j]=c
            assert a.get((n,j),0)==-c
        return P(out)

t=P({(1,0):1});x=P({(0,1):1});s=1-t;v=(1+x)/2
@lru_cache(None)
def cheb(j):
    if j<2:return P(1) if j==0 else x
    return 2*x*cheb(j-1)-cheb(j-2)
@lru_cache(None)
def harmonic(i,j):
    a,b=2*j,4*j
    p=sum(comb(i+a,i-m)*comb(i+b,m)*(-t)**m*s**(i-m) for m in range(i+1))
    return (F(27,4)*t*s*s)**j*p*cheb(j)

def indices(n): return [(i,j) for j in range(n//3+1) for i in range(n-3*j+1)]
def series(n,coeffs):
    ij=indices(n);assert len(ij)==len(coeffs)
    return sum(F(c,10**8)*harmonic(i,j) for (i,j),c in zip(ij,coeffs))

def angle2(f): return 4*(1-x*x)*f.d(1).d(1)-4*x*f.d(1)
def L(f):
    return (-16*t*s**4*v*f.d(0).d(0)
            +16*(1-x*x)*s*s*(3*t-1)*f.d(0).d(1)
            -8*s*s*(10*t*t*v-6*t*v-3*t+1)*f.d(0)
            -4*((12*t**3-17*t*t+6*t-1)*v+1)*angle2(f).divt()
            +8*(1-x*x)*s*(3*t*t+1)*f.d(1).divt()
            +4*(9*t*s*s*v-3*t*t+3*t-1)*f)

def adjW(g): return (16*t*t*s*s*g).d(0).d(0)-(8*t*s*(1-2*t)*g).d(0)+4*t*s*g
def adjUV(g,a,b):
    return (a-2*b)**2*angle2(g)-2*(a*a-b*b)*(t*s*g).d(0)+(a*a*t+b*b*s)*g
def lap3(g): return 4*t*s*g.d(0).d(0)+4*(1-2*t)*g.d(0)+angle2(g).divt()+4*angle2(g).div1mt()+3*g

def invlap3(p,n):
    # Triangular polynomial decomposition, then invert on even harmonics.
    out=P();rem=P(p)
    for i,j in reversed(indices(n)):
        h=harmonic(i,j);key=(i+3*j,j);c=rem.get(key,0)/h[key]
        if c:
            l=2*i+6*j
            out+=c/(3-l*(l+2))*h;rem-=c*h
    assert not rem,rem
    assert lap3(out)==p
    return out

MU=[100000000,96447486,-26400026,3725964,15384280,-23661152,10365306,18370063,-13622009,-2840151,7722737,49359494,-36768110,5708477,9787415,-5043161,1721356,1898264,-1291605,-12203786,6737658,-633116,-902350,499873,753948,-183733]
GW=[9444225,3742001,21905224,14823178,9464427,18763617,9287007,15976870,11771669,12783041,5145381,660771,4487865,-819654,2598908,-4222258,-2424256,-4025424,-4339057,-1808554,-412397,2091968,1061998,1509279,484414,755294,-4911,-15063,-13129,-9826]
GV=[52929680,-94342884,47116787,-10043529,28518440,-31581227,-28231688,90419432,-87275721,38863913,-3634116,-2470633,-31522084,35653078,-16560103,-9643043,18739257,-8809465,-2422797,4407708,-1512432,2445513,-1914490,308752,942107,-1124482,467431,108791,-244858,176668]
GUV=[9362717,1577764,-19436842,-4183492,19327456,5798349,-14113520,-5293956,7720113,3380488,-2591347,-1279029,-26407246,10257334,8547007,-5705349,-4309717,2636723,1870653,-825968,-551260,12367350,-4841864,-831156,1154489,73793,-207783,-2130385,684520,-10819]
G2UV=[268453]+[0]*29
mu=series(10,MU);gw=series(11,GW);gv=series(11,GV);guv=series(11,GUV);g2uv=series(11,G2UV)
res=L(mu)-adjW(gw)-adjUV(gv,0,1)-adjUV(guv,1,-1)-adjUV(g2uv,2,-1)
gi=invlap3(res,13)
assert L(mu)==adjW(gw)+adjUV(gv,0,1)+adjUV(guv,1,-1)+adjUV(g2uv,2,-1)+lap3(gi)

# Positivity using exact tensor-product Bernstein coefficients on t in [0,1]
# and u=(x+1)/2 in [0,1], adaptive half subdivision.
def bernstein(p):
    p=sum(c*t**i*(2*x-1)**j for (i,j),c in p.items())
    n=max(i for i,j in p);m=max(j for i,j in p)
    return [[sum(c*F(comb(k,i),comb(n,i))*F(comb(l,j),comb(m,j)) for (i,j),c in p.items() if i<=k and j<=l) for l in range(m+1)] for k in range(n+1)]
def half1(a):
    le=[a[0]];ri=[a[-1]]
    while len(a)>1:
        a=[(u+v)/2 for u,v in zip(a,a[1:])];le.append(a[0]);ri.append(a[-1])
    return le,ri[::-1]
def split(B,k):
    if k==0:
        z=[half1(list(a)) for a in zip(*B)]
        return [list(a) for a in zip(*(x[0] for x in z))],[list(a) for a in zip(*(x[1] for x in z))]
    z=[half1(a) for a in B]
    return [x[0] for x in z],[x[1] for x in z]
def positive(p,delta=F(1,10000)):
    stack=[(bernstein(p-delta),0)];leaves=depth=0;least=None
    while stack:
        b,d=stack.pop();lo=min(map(min,b));depth=max(depth,d)
        if lo>=0:
            leaves+=1;least=lo if least is None else min(least,lo)
        else:
            assert d<24,("unproved positivity",d,float(lo))
            b0,b1=split(b,d%2);stack.extend([(b0,d+1),(b1,d+1)])
    return leaves,depth,least
for name,p in [('mu',mu),('gw',gw),('gv',gv),('guv',guv),('g2uv',g2uv),('gi',gi)]:
    a,b,c=positive(p);print(name,'leaves',a,'depth',b,'margin above 1e-4',float(c))
a,b,c=positive(3-mu,delta=F(0));print("mu<=3",a,b,float(c))
print('exact dual identity and six uniform positivity certificates passed')
