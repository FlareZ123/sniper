#!/usr/bin/env python3
"""Exact rational certificate: c(b)*I_b(a)>1 on the prescribed rectangle.
No external libraries. See symmetric-lens-supercritical-band-agent64.md.
"""
from fractions import Fraction as Q
from math import comb, factorial

# Machin identity pi=16 atan(1/5)-4 atan(1/239), alternating bounds.
def atan_bounds(x, n=24):
    s=sum(((-1)**k*x**(2*k+1)/Q(2*k+1) for k in range(n)), Q(0))
    nxt=(-1)**n*x**(2*n+1)/Q(2*n+1)
    return min(s,s+nxt),max(s,s+nxt)
lo5,hi5=atan_bounds(Q(1,5)); lo239,hi239=atan_bounds(Q(1,239))
pi_lo=Q('3.141592653589793238462643383279')
pi_hi=Q('3.141592653589793238462643383280')
assert pi_lo < 16*lo5-4*hi239 <= 16*hi5-4*lo239 < pi_hi

def add(a,b):
    out=[Q(0)]*max(len(a),len(b))
    for i,x in enumerate(a): out[i]+=x
    for i,x in enumerate(b): out[i]+=x
    return out

def scale(a,s): return [x*s for x in a]

def mul(a,b):
    out=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def substitute(a,l,w):
    """a(l+w*t), exact power basis."""
    out=[Q(0)]*len(a)
    for j,x in enumerate(a):
        for k in range(j+1): out[k]+=x*comb(j,k)*l**(j-k)*w**k
    return out

def bernstein(a,l,u):
    b=substitute(a,l,u-l); n=len(b)-1
    return [sum((b[k]*Q(comb(j,k),comb(n,k)) for k in range(j+1)),Q(0)) for j in range(n+1)]

def split(v):
    """Exact midpoint de Casteljau subdivision."""
    a=list(v); left=[a[0]]; right=[a[-1]]
    while len(a)>1:
        a=[(x+y)/2 for x,y in zip(a,a[1:])]
        left.append(a[0]);right.append(a[-1])
    return left,right[::-1]

def positive(v,maxdepth=24):
    leaves=0; mincoef=None; maxd=0; stack=[(v,0)]
    while stack:
        v,depth=stack.pop(); m=min(v)
        if m>0:
            leaves+=1; maxd=max(maxd,depth)
            mincoef=m if mincoef is None else min(mincoef,m)
        else:
            assert v[0]>0 and v[-1]>0, ('nonpositive endpoint', depth,float(v[0]),float(v[-1]))
            assert depth<maxdepth, ('depth',depth,float(m))
            l,r=split(v); stack.extend(((l,depth+1),(r,depth+1)))
    return leaves,maxd,mincoef

# Upper bound sin(pi*t)/pi on 0<=t<=1/2 by degree-13 alternating Taylor sum.
sin_upper=[Q(0)]*14
for k in range(7):
    bound=pi_hi if k%2==0 else pi_lo
    sin_upper[2*k+1]=((-1)**k)*bound**(2*k)/factorial(2*k+1)
sin_upper_right=substitute(sin_upper,Q(1),Q(-1))

# P_b expansion around b=1: I_b/I_1=1-sum_{n>=1}T_n.
# T1=(1-b)*a*(3+a)/4;
# T_{n+1}/T_n=(1-b)*(n-a)*(n+3+a)/(2*(n+1)*(n+2)) <=(1-b)/2.
N=20

def bracket_lower(b):
    t=[Q(0),3*(1-b)/4,(1-b)/4]; total=t[:]
    for n in range(1,N):
        t=scale(mul(t,[Q(n*(n+3)),Q(-3),Q(-1)]),(1-b)/Q(2*(n+1)*(n+2)))
        total=add(total,t)
    # Tail upper bound T_N*r/(1-r), preserving vanishing at a=0,1.
    r=(1-b)/2
    total=add(total,scale(t,r/(1-r)))
    return add([Q(1)],scale(total,Q(-1)))

bs=list(map(Q,['0.00052398','0.000525','0.00055','0.001','0.005','0.05','0.2','0.5','0.7','0.74','0.76','0.77','0.775','0.778','0.779','0.7795','0.7799','0.78','0.78005','0.78007','0.780075','0.780079','0.78008','0.7800805','0.7800806','0.78008067','0.78008069','0.78008070']))
leaves=0;maxdepth=0;global_min=None
for l,u in zip(bs,bs[1:]):
    # c(b) >= c(u) and I_b >= I_l. Sufficient c(u)*(a+1)*(a+2)/2*bracket_lower(l)>sin(pi*a)/pi.
    pref=scale(mul(bracket_lower(l),[Q(2),Q(3),Q(1)]),(1-u*u)/4)
    vals=[]
    for a0,a1,sine in [(Q(0),Q(1,2),sin_upper),(Q(1,2),Q(1),sin_upper_right)]:
        poly=add(pref,scale(sine,Q(-1)))
        nl,md,m=positive(bernstein(poly,a0,a1))
        leaves+=nl;maxdepth=max(maxdepth,md);global_min=m if global_min is None else min(global_min,m);vals.append((nl,md,float(m)))
    print(str(l),str(u),vals,flush=True)
assert global_min>0
print('PASS',len(bs)-1,'b-slabs;',leaves,'Bernstein leaves; max depth',maxdepth,'minimum lower coefficient >', float(global_min))

# Upper bounds at explicit witnesses outside the supercritical interval.
sin_lower=[Q(0)]*16
for k in range(8):
    bound=pi_lo if k%2==0 else pi_hi
    sin_lower[2*k+1]=((-1)**k)*bound**(2*k)/factorial(2*k+1)
def evaluate(poly,x):
    s=Q(0)
    for coeff in reversed(poly): s=s*x+coeff
    return s
for b,a in [(Q('0.00052397'),Q('0.89206928')),(Q('0.78008071'),Q('0.41226807'))]:
    t=(1-b)*a*(3+a)/4; total=t
    for n in range(1,50):
        t*=(1-b)*(n-a)*(n+3+a)/Q(2*(n+1)*(n+2))
        total+=t
    upper=(1-b*b)*(a+1)*(a+2)*(1-total)/4
    lower_sine=evaluate(sin_lower,min(a,1-a))
    assert upper < lower_sine, (b,a,float(lower_sine-upper))
    print('SUBCRITICAL WITNESS PASS',str(b),str(a),'margin',float(lower_sine-upper))
