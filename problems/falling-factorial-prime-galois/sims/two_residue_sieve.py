"""Exact diagnostics for the two-residue upper-bound sieve."""
from fractions import Fraction
from math import gcd,lcm,isqrt
from itertools import product
import sympy as s

def mod_char(x,q):
    z=pow(x%q,(q-1)//2,q)
    return -1 if z==q-1 else z

def disc_pm(n,q):
    m,r=divmod(n,q)
    assert n%2==1 and n>q and gcd(n,q-1)==1 and r in (1,q-1)
    val=(1 if m%q==0 else 1-pow((m+1)%q,n,q)) if r==1 else (1 if m%q==q-1 else 1-pow((-m)%q,n,q))
    return ((-1)**((n-1)//2)*r*val)%q

def t(q): return 2*q-(q%4==1)

def forbidden(a,b,q):
    """a is n mod q^2; b is n mod lcm(4,q-1)."""
    if gcd(b,q-1)>1: return a<t(q)
    m,r=divmod(a,q)
    if r==0:return True
    if r not in (1,q-1):return False
    exponent=b%(q-1)
    val=(1 if m==0 else 1-pow(m+1,exponent,q)) if r==1 else (1 if m==q-1 else 1-pow(-m,exponent,q))
    assert val%q
    sign=(-1)**((b-1)//2)*r
    return mod_char(sign*val,q)==-1

def test():
    x=s.symbols('x');checks=0
    for p in s.primerange(5,100):
        for q in s.primerange(3,p):
            if p%q not in (1,q-1):continue
            f=s.Poly(s.prod(x-j for j in range(p))+1,x,modulus=q)
            assert int(f.discriminant())%q==disc_pm(p,q)
            assert forbidden(p%(q*q),p%lcm(4,q-1),q)==(mod_char(disc_pm(p,q),q)==-1)
            checks+=1
    print('direct discriminants',checks)
    count=0
    for q in s.primerange(3,50):
        for b in range(lcm(4,q-1)):
            assert sum(forbidden(a,b,q) for a in range(q*q))==t(q)
            count+=1
    print('uniform-cardinality fibers',count)
    for qs in ((3,5),(3,7),(3,5,7),(5,11)):
        M=lcm(*(q*q*lcm(4,q-1) for q in qs))
        pred=Fraction(M)
        for q in qs:pred*=Fraction(t(q),q*q)
        actual=sum(all(forbidden(n%(q*q),n%lcm(4,q-1),q) for q in qs) for n in range(M))
        assert actual==pred
        print('CRT',qs,actual,M)
    for R in (3,10,20,40):
        D=[d for d in range(1,R+1) if d%2 and all(e==1 for e in s.factorint(d).values())]
        def g(d):
            out=Fraction(1)
            for q in s.factorint(d):out*=Fraction(t(q),q*q)
            return out
        def h(d):
            out=Fraction(1)
            for q in s.factorint(d):out*=g(q)/(1-g(q))
            return out
        H=sum(map(h,D))
        weights={d:int(s.mobius(d))*sum(h(r) for r in D if r%d==0)/(g(d)*H) for d in D}
        assert weights[1]==1 and all(abs(v)<=d for d,v in weights.items())
        assert sum(weights[d]*weights[e]*g(lcm(d,e)) for d,e in product(D,repeat=2))==1/H
    print('Selberg exact identities checked at R=3,10,20,40')
if __name__=='__main__':test()
