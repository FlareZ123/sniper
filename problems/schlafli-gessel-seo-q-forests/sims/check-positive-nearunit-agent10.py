"""Integer-interval replay for the uniform positive mixed near-unit band."""
from fractions import Fraction as F
from math import factorial
from pathlib import Path
from functools import lru_cache
import runpy
# Reuse the dyadic interval primitives of the adaptive negative theorem.
D=runpy.run_path(str(Path(__file__).with_name('check-adaptive-negative-nearunit-agent10.py')))
I,C,span,exp,log1p,li2,S=[D[x] for x in ('I','C','span','exp','log1p','li2','S')]

@lru_cache(maxsize=100000)
def log_point(x):
    assert x>0
    k=x.bit_length()-S.bit_length()
    v=I(x)/(1<<k) if k>=0 else I(x)*(1<<(-k))
    return log1p(v-1)+k*log1p(C(1))
def log(x):return I(log_point(x.l).l,log_point(x.h).h)
PI=span(F(333,106),F(355,113))
@lru_cache(maxsize=100000)
def f_point(x):
    assert x>=0
    v=I(x)
    if x<=S:return li2(v/(1+v))+log1p(v).sq()/2
    return PI.sq()/6+log(v).sq()/2-f_li(1/v)
def f_li(x):return I(f_point(x.l).l,f_point(x.h).h)

# 1. Uniform small-rho direct contour and comparison, exact constants.
A=C('1.5');V=C('.8');M=C('.1');rhom=C('.082');zm=C('.055')
W=C('.247');R=C('.368');U=C('.62')
assert (zm*exp(A)).h<W.l and (rhom*exp(A)).h<R.l
assert (W+R).h<U.l
assert (C(3)/37).h<rhom.l and (C(2)/37).h<zm.l
assert log1p(W).h<C('.222').l
cost=A*W/(2*(1-W).sq())+W/(1+W)+W*rhom/(2*(1-W.sq()))+C('1.01')*R/(2*(1-U.sq()))
assert cost.h<C('.85').l
loss=rhom*(exp(A)-1)+C('.122').sq()/(4*(1-V))
assert loss.h<C('.32').l
assert (M.sq()/(4*(1-V))).h<C('.32').l
Ilo=A.sq()/(1+W)-A.sq()*R/(2*(1+R))
assert (Ilo-C('.32')-C('.823')/V).l>C('.14').h
xi=-2*A+C('.222')+A*W/(1+W)+log1p(R)
assert exp(xi-M).h<C('.12').l
print('small-rho scalar constants PASS',flush=True)

# 2. For v<=.475 prove E(v,y)/y^2 <= (6/5)*v/[2*(1+v)^2].
# k=4v/(1+v)^2 <=7/8; -log(1-k sin^2 h)/k increases in k.
W=C('.475');k=C(F(7,8))
assert (4*W/(1+W).sq()).h<k.l
x=k/4
assert (1+x/(2*(1-x))).h<C('1.2').l
# h>=1/2, rational sine upper by alternating Taylor through h^9/9!.
for j in range(500,1572):
    hl=C(F(j,1000));hh=C(F(j+1,1000))
    if hh.h>=(PI/2).l: ss=C(1)
    else:
        t=hh;r=t
        for m in range(1,5):t=t*hh.sq()/((2*m)*(2*m+1));r=r+((-1)**m)*t
        ss=I(0,min(S,r.h)).sq()
    val=-log1p(-k*ss)/(k*hl.sq())
    assert val.h<C('1.2').l, (j,val)
# The exact integral of v/(1+v)^2 for v=W/(b*exp(x)+1-b), b=3/40.
b=C(F(3,40));d=1-b;c=d+W
integral=W*d/c.sq()*log((1+W)/b)+(W/c).sq()*(1-b/(1+W))
assert (C('.6')*integral).h<C('.47').l
print('large-rho vertical phase PASS',flush=True)

# 3. Large rho comparison: A=9/4, V=.48, M=0, c=z/(1+rho)<=.05.
A=C('2.25');V=C('.48');cmax=C('.05');EA=exp(A);wmax=cmax*EA
assert wmax.h<W.l
assert (exp(-A)+cmax).h<C('.16').l
assert (cmax*(1-W/2)+(cmax*(1-W/2)-C('.04'))*A).l>0
L=cmax*(EA-1)-cmax.sq()*(EA.sq()-1)/4+(cmax.sq()*cmax)*(EA.sq()*EA-1)/9
assert (L-(C('.5')-V)*A.sq()).h<C('.29').l
assert (C('2.02')-C('.29')-C('.823')/V).l>C('.015').h

E=exp(-A);n=0;deepest=0;minI=10*S

def cutoff(b,c):
    d=1-b;w=c*EA;B=(d+w)/b;a=E*B
    # u=d/(d+w) monotone in d,w, including the removable zero corner.
    denlo=d.l+w.h;denhi=d.h+w.l
    ulo=(d.l*S//denlo) if denlo>0 else 0
    uhi=(-(-d.h*S//denhi)) if denhi>0 else S
    u=I(max(0,ulo),min(S,uhi))
    La=log(1+a);LB=log(1+B)
    deriv=LB+u*(La-LB)
    return A.sq()/2+f_li(B)-f_li(a)-A*deriv

def check(b,c,depth=0):
    global n,deepest,minI
    z=cutoff(b,c)
    if z.l>C('2.02').h:
        n+=1;deepest=max(depth,deepest);minI=min(minI,z.l);return
    if depth>=24:raise RuntimeError(('uncertified',b,c,z))
    if b.h-b.l>=2*(c.h-c.l):
        m=(b.l+b.h)//2;check(I(b.l,m),c,depth+1);check(I(m,b.h),c,depth+1)
    else:
        m=(c.l+c.h)//2;check(b,I(c.l,m),depth+1);check(b,I(m,c.h),depth+1)

for j in range(3,40):
    bl=F(j,40);bh=F(j+1,40)
    for i in range(5):check(span(bl,bh),span(F(i,100),F(i+1,100)))
print('large-rho cutoff PASS',n,'boxes','depth',deepest,'min I',minI/S,flush=True)
