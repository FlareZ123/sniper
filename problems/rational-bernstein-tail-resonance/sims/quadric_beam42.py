#!/usr/bin/env python3
"""Exact rational diagnostics for quadric-beam harmonic/residue identities.

Requires SymPy. These are finite cross-checks, not the analytic proof.
The real conic is q=x^2+y^2/4-z^2/9=0, parametrized by
v(t)=(2t,2(1-t^2),3(1+t^2)); r(t)=13t^4+14t^2+13.
"""
from fractions import Fraction as F
from itertools import product
from math import comb, factorial
import sympy as sp

X = sp.symbols('x y z')
t = sp.symbols('t')
v = (2*t, 2*(1-t*t), 3*(1+t*t))
r = sp.expand(sum(a*a for a in v))
assert r == 13*t**4+14*t*t+13
assert sp.expand(v[0]**2+v[1]**2/4-v[2]**2/9) == 0
assert sp.gcd(r, sp.diff(r,t)) == 1
assert sp.polys.polytools.count_roots(r, -sp.oo, sp.oo) == 0
B = (F(1),F(1,4),F(-1,9))
ZERO=(0,0,0)

def add(*ps):
    z={}
    for p in ps:
        for a,b in p.items(): z[a]=z.get(a,F(0))+b
    return {a:b for a,b in z.items() if b}

def scale(p,c):
    return {a:c*b for a,b in p.items() if c*b}

def mul(p,q):
    z={}
    for a,b in p.items():
        for c,d in q.items():
            e=tuple(x+y for x,y in zip(a,c))
            z[e]=z.get(e,F(0))+b*d
    return {a:b for a,b in z.items() if b}

def power(p,k):
    z={ZERO:F(1)}
    for _ in range(k): z=mul(z,p)
    return z

def diff(p,idx):
    z={}
    for a,b in p.items():
        if a[idx]:
            aa=list(a); aa[idx]-=1
            z[tuple(aa)]=b*a[idx]
    return z

def deriv(p,order):
    for i,k in enumerate(order):
        for _ in range(k): p=diff(p,i)
    return p

def op(p,b):
    return add(*(scale(diff(diff(p,i),i),b[i]) for i in range(3)))

def Q(p): return op(p,B)
def lap(p): return op(p,(1,1,1))
def repeated(p,f,k):
    for _ in range(k): p=f(p)
    return p

R2={(2,0,0):F(1),(0,2,0):F(1),(0,0,2):F(1)}


def harm(p,l):
    ans=p; pp=p; c=F(1)
    for j in range(1,l//2+1):
        pp=lap(pp)
        c=-c/F(2*j*(2*l-2*j+1))
        ans=add(ans,scale(mul(power(R2,j),pp),c))
    assert lap(ans)=={}
    return ans


def exps(l):
    return [(a,b,l-a-b) for a in range(l+1) for b in range(l-a+1)]


def linear_pow(vv,l):
    out={}
    for a in exps(l):
        c=F(factorial(l),factorial(a[0])*factorial(a[1])*factorial(a[2]))
        for i,k in enumerate(a): c*=vv[i]**k
        if c: out[a]=c
    return out


def value_v(z): return (2*z,2*(1-z*z),3*(1+z*z))


def moment(l):
    # Parity-specific rational moment sequence. For each parity e, physical
    # weight is beta*sqrt(r_i)^e, node v_i/sqrt(r_i).
    nodes=[F(-3,2),F(-1,3),F(2,5),F(7,4)]
    weights=[F(3,5),F(-7,3),F(2),F(-4,7)]
    k=l//2
    return add(*(scale(linear_pow(value_v(z),l),b/sum(a*a for a in value_v(z))**k)
                 for z,b in zip(nodes,weights)))


def comm_patterns(k):
    # Coefficient multi-derivative and argument multi-derivative.
    terms={(ZERO,ZERO):F(1)}
    for _ in range(k):
        nxt={}
        for (b,d),c in terms.items():
            for i in range(3):
                b1=list(b); b1[i]+=1
                d1=list(d); d1[i]+=1
                key=(tuple(b1),tuple(d1))
                nxt[key]=nxt.get(key,F(0))+2*B[i]*c
                b1[i]+=1
                key=(tuple(b1),d)
                nxt[key]=nxt.get(key,F(0))+B[i]*c
        terms=nxt
    for b,d in terms:
        assert k<=sum(b)<=2*k and sum(b)+sum(d)==2*k and sum(d)<=k
    return terms


def comm_action(f,p,k):
    return add(*(scale(mul(deriv(f,b),deriv(p,d)),c)
                 for (b,d),c in comm_patterns(k).items()))


def check_harmonic():
    nproj=ncomm=nres=0
    for l in range(2,13):
        m=moment(l); assert Q(m)=={}
        assert lap(m)==scale(moment(l-2),l*(l-1))
        h=harm(m,l); assert lap(h)=={}
        nproj+=1
        for k in range(1,min(l//2,3)+1):
            # Exact commutator expansion for harmonic projection of a moment.
            lhs=repeated(h,Q,k); rhs={}; coeff=F(1); mp=m
            for j in range(1,l//2+1):
                mp=lap(mp); coeff=-coeff/F(2*j*(2*l-2*j+1))
                term=comm_action(power(R2,j),mp,k)
                if 2*j<k: assert term=={}
                rhs=add(rhs,scale(term,coeff))
            assert lhs==rhs
            # Test the removal of terms j>2k by harmonic projection.
            rhs2={}; coeff=F(1); mp=m
            for j in range(1,l//2+1):
                mp=lap(mp); coeff=-coeff/F(2*j*(2*l-2*j+1))
                if (k+1)//2<=j<=2*k:
                    rhs2=add(rhs2,scale(comm_action(power(R2,j),mp,k),coeff))
            assert harm(rhs2,l-2*k)==lhs
            nres+=1
        for j,k in product(range(1,4),range(1,4)):
            # Independently compare ad_Q^k by the binomial commutator formula.
            f=power(R2,j); p=h
            lhs=comm_action(f,p,k)
            rhs=add(*(scale(repeated(mul(f,repeated(p,Q,i)),Q,k-i),(-1)**i*comb(k,i))
                      for i in range(k+1)))
            assert lhs==rhs
            ncomm+=1
    print('harmonic projection / Delta recurrence:',nproj,'PASS')
    print('commutator operator identities:',ncomm,'PASS')
    print('iterated Q harmonic residual identities:',nres,'PASS')


def check_ranks():
    n=0
    for l in range(2,10):
        # Modulo x^2+y^2+z^2, monomials with z exponent 0 or 1
        # are a quotient basis; their harmonic projections form H_l basis.
        basis=[harm({a:F(1)},l) for a in exps(l) if a[2]<=1]
        assert len(basis)==2*l+1
        for k in range(1,min(3,l//2)+1):
            target=exps(l-2*k)
            cols=[repeated(p,Q,k) for p in basis]
            mat=sp.Matrix([[sp.Rational(c.get(a,F(0)).numerator,c.get(a,F(0)).denominator)
                            for c in cols] for a in target])
            assert mat.rank()==2*(l-2*k)+1
            n+=1
    print('exact Q^k harmonic ranks:',n,'PASS')


def check_residues():
    ncan=nres=0
    for M in range(2,7):
        for nodes in [[sp.Rational(i-M,2) for i in range(2*M)],
                      [sp.Rational(i,1000+i) for i in range(2*M)]]:
            P=sp.prod(t-z for z in nodes)
            den=[sp.prod(z-w for w in nodes if w!=z) for z in nodes]
            for m in range(M-1,-1,-2):
                j=(M-1-m)//2
                for a in exps(m):
                    # exact polynomial moment cancellation; opposite parity
                    # vanishes by the antipodal signs.
                    f=sp.expand(r**j*sp.prod(vv**aa for vv,aa in zip(v,a)))
                    assert sp.degree(f,t)<=2*M-2
                    assert sum(f.subs(t,z)/d for z,d in zip(nodes,den))==0
                    ncan+=1
            for j in range(4):
                l=M+1+2*j; rp=r**(j+1)
                inv=sp.invert(P,rp,t)
                for xx in [(1,2,-1),(3,-1,2),(0,1,1)]:
                    p=sp.expand(sum(vv*aa for vv,aa in zip(v,xx))**l)
                    assert sp.degree(p,t)<=sp.degree(rp*P,t)-2
                    real_res=sum(p.subs(t,z)/(r.subs(t,z)**(j+1)*d)
                                 for z,d in zip(nodes,den))
                    # In the coprime partial fraction decomposition, the
                    # numerator over r^(j+1) is p/P modulo r^(j+1).
                    # Its 1/t coefficient is the sum of all nonreal residues.
                    U=sp.Poly(sp.rem(p*inv,rp,t),t)
                    nonreal_res=U.nth(4*(j+1)-1)/sp.Poly(rp,t).LC()
                    assert real_res+nonreal_res==0
                    nres+=1
    print('exact low-moment cancellations:',ncan,'PASS')
    print('exact complex-residue / real-node contrasts:',nres,'PASS')


if __name__=='__main__':
    check_harmonic()
    check_ranks()
    check_residues()
