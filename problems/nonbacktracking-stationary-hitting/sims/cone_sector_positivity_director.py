from sympy.polys.fields import field
from sympy import QQ
from math import comb
from collections import defaultdict
from fractions import Fraction
F,k,b,n=field('k,b,n',QQ)
# k=Y/X, b=cross density b_original/X, n=1/X
alpha=k*b; h=1/(1+k); p=1+alpha; t=n*h; w=n/(p-3*n); u=1-4*n
v=n*u/((b+n)*(p-3*n)); eta=w*u/(h*u+(1-h)*(b+n))
Gi=1/(1-t-w); Go=1/(1-t-v); ci=1/(1-2*w); co=1/(1-2*v); c=1/(1-w-v)
L=n*Gi+ci+alpha*c; v0=(alpha+n)*(b+n)/u; Om=n*Go+b*c+2*v0*co
A=w-n/(p-3*n)**2-(1-h)*w*w/(1-t)+h*(1-2*t)*eta/(1+eta)
D=(1-t-w)*(w+t-2*t*eta/(1+eta)); U=(1-2*t)*t/(1+eta)+(w-t)**2
Dstar=n/L-A; s0=D-U-A-3*ci*n*n/L**2
K_H=n*n*c*c*alpha*(1-2*b)/(Om*L*L)
s2=s0-(1-2*n)*Dstar-K_H
print('built',flush=True)
# check both margins using exact numerator after divide by n^2; denominators by same homography
R=F.ring
q=F(9)/100
vals=[('gap1',(Dstar-q*s0)/n**2),('gap2',(Dstar-2*q*s2)/n**2)]
print([(name,len(v.numer),len(v.denom),v.numer.degrees(),v.denom.degrees()) for name,v in vals],flush=True)

def transform(P, axis, lo, hi):
    # p((lo+hi*x)/(1+x))*(1+x)^deg
    L0,H0=Fraction(lo),Fraction(hi); D0=L0.denominator*H0.denominator
    l=L0.numerator*(D0//L0.denominator); h=H0.numerator*(D0//H0.denominator)
    d=int(P.degrees()[axis]); pol=[]
    for i in range(d+1):
        a=[0]*(d+1)
        for j in range(i+1):
            v=comb(i,j)*l**(i-j)*h**j*D0**(d-i)
            if v:
                for z in range(d-i+1): a[j+z]+=v*comb(d-i,z)
        pol.append(a)
    out=defaultdict(int)
    for ex,c in P.items():
        for j,v in enumerate(pol[ex[axis]]):
            if v:
                e=list(ex); e[axis]=j; out[tuple(e)]+=c*v
    return R.from_dict({e:v for e,v in out.items() if v})

# n=1/(N+z), so n in (0,1/N]. Can use same transform lo=1/N,hi=0 (n=(1/N)/(1+z)); rational scale exact.
def test(P,lo,hi,blo,bhi,N):
    P=transform(P,0,lo,hi); P=transform(P,1,blo,bhi); P=transform(P,2,Fraction(1,N),0)
    neg=sum(v<0 for v in P.values()); pos=sum(v>0 for v in P.values())
    return neg,pos,P.get((0,0,0),0)

for name,v in vals:
    for tag,P in [('num',v.numer),('den',v.denom)]:
        neg,pos,constant=test(P,Fraction(1,3),6,Fraction(1,21),Fraction(2,5),1000)
        assert neg == 0 and constant > 0
        print(name,tag,'positive terms',pos,'constant',constant,flush=True)
assert 9050*(27*297916018129-100*73292730471)>27*15475015**2
