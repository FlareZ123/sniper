"""Large-prime rank-two low-quotient polynomial certificate."""
from fractions import Fraction as Q
from math import factorial,gcd,lcm
from functools import reduce
from collections import Counter

def add(*ps):
    n=max(map(len,ps));z=[Q(0)]*n
    for p in ps:
        for i,v in enumerate(p):z[i]+=v
    while len(z)>1 and z[-1]==0:z.pop()
    return z

def scale(p,c):return [Q(x)*c for x in p]
def mul(*ps):
    z=[Q(1)]
    for p in ps:
        v=[Q(0)]*(len(z)+len(p)-1)
        for i,x in enumerate(z):
            for j,y in enumerate(p):v[i+j]+=x*y
        z=v
    return z

def binom(N,i):
    return scale(mul(*(add(N,[-h]) for h in range(i))),Q(1,factorial(i)))

def integer_primitive(z):
    d=reduce(lcm,(x.denominator for x in z),1)
    a=[int(x*d) for x in z]
    g=reduce(gcd,a);assert g
    return [x//g for x in a]

def poly(a,eps,ell):
    b=a//2
    r=[Q(-eps*b,a),Q(ell,a)]
    w=scale(add([0,a%2],r,[-1]),Q(1,2))
    def G(t):return add([0,Q(-t*t,2),Q(t*t,2)],scale(mul([-1,1],r),t),scale(mul(r,add(r,[-1])),Q(1,2)))
    def U(t):return add([-t,t],w)
    z=add(*(scale(mul(binom([0,0,0,2],i),G(a-i)),(-1)**i) for i in range(1,a+1)),
          *(scale(mul(binom([0,0,0,1],i),U(b-i)),eps*(-1)**i) for i in range(1,b+1)),
          mul([0,0,1],add([0,Q(a*(a-1),2)],scale(r,a),[eps*b])))
    z=integer_primitive(z)
    while z[0]==0:z=z[1:]
    return z

def factors(n):
    n=abs(n);d=2
    while d*d<=n:
        if n%d==0:
            yield d
            while n%d==0:n//=d
        d+=1
    if n>1:yield n

def evalpoly(z,p):
    x=0
    for c in reversed(z):x=x*p+c
    return x

def run():
    counts=Counter();maxconst=0;hits=[]
    for a in range(2,7):
        for eps in [-1,1]:
            for ell in range(1,a+1):
                z=poly(a,eps,ell)
                maxconst=max(maxconst,abs(z[0]));counts['polynomials']+=1
                for p in factors(z[0]):
                    if p<53:continue
                    counts['prime_divisors']+=1
                    if evalpoly(z,p)==0:hits.append((a,eps,ell,p))
    print(dict(counts),'maxconst',maxconst,'hits',hits)
    assert not hits and counts=={'polynomials':40,'prime_divisors':25} and maxconst==170775
if __name__=='__main__':run()
