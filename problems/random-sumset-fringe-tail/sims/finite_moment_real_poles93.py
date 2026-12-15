"""Exact interval checks for the real-pole classification (A93).
All signs and brackets are rational certificates; displayed decimals are approximate.
No numerical root-solving library is used.
"""
from fractions import Fraction as F

def G(k,s):
    x=s*s
    return (1-x**(k+1))/(1-x)

def pole_l_bracket(k,s,bits):
    """L=(1+s^2+...+s^(2k))^(-1/(2k)), exact dyadic enclosure."""
    g=G(k,s)
    lo=0
    for bit in range(1,bits+1):
        a=2*lo+1
        left=g.numerator*pow(a,2*k)
        right=g.denominator << (2*k*bit)
        if left==right:
            z=F(a,1<<bit)
            return z,z
        lo=a if left<right else 2*lo
    return F(lo,1<<bits),F(lo+1,1<<bits)

def P(k,s,L):
    return (1-s**(k+2))*L**2+(1+s)*s**k*L**(k+1)+s**k-1

def psign(k,s):
    for bits in (48,96,192,384,768,1536):
        l,h=pole_l_bracket(k,s,bits)
        if P(k,s,l)>0: return 1
        if P(k,s,h)<0: return -1
    raise ArithmeticError(("uncertified sign",k,s))

# Interval operations, independent direct adjacent-term cross numerator.
def add(a,b): return a[0]+b[0],a[1]+b[1]
def neg(a): return -a[1],-a[0]
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    v=[x*y for x in a for y in b]
    return min(v),max(v)
def scalar(a): return F(a),F(a)
def g(j,s): return (1-s*s*(-s)**j)/(1-s*s)
def direct(k,s,eps,bits):
    l,h=pole_l_bracket(k,s,bits)
    def b(j):
        return mul(scalar(eps**j*g(j,s)),(l**j,h**j))
    Q=mul(scalar(eps*(1-s)),(l,h))
    return add(mul(add(mul(Q,b(k-2)),b(2*k-2)),sub(scalar(1),b(2*k+2))),
               mul(add(scalar(1),mul(Q,b(k))),sub(scalar(1),b(2*k-2))))
def direct_sign(k,s,eps):
    for bits in (48,96,192,384,768,1536):
        l,h=direct(k,s,eps,bits)
        if l>0: return 1
        if h<0: return -1
    raise ArithmeticError(("uncertified direct sign",k,s,eps))

def root_bracket(k,bits=30):
    lo,hi=F(0),F(1)
    for _ in range(bits):
        mid=(lo+hi)/2
        if psign(k,mid)<0: lo=mid
        else: hi=mid
    assert psign(k,lo)<0 and psign(k,hi)>0
    return lo,hi

def density(s): return s/(1-s+s*s)

def diophantine_checks():
    from math import gcd
    count=0
    for a in range(1,11):
        for c in range(1,11):
            if gcd(a,c)!=1: continue
            U=[1,c+2*a]
            for j in range(2,26):
                U.append((c+2*a)*U[-1]-a*a*U[-2])
            Z=[1,a+c]
            for j in range(2,51):
                Z.append(c*Z[-1]+a*c*Z[-2])
            for m in range(1,13):
                k=2*m
                assert Z[2*k]==c**k*U[k]
                assert U[k]**2-U[k-1]*U[k+1]==a**(2*k)
                assert U[m]*U[k]-U[m-1]*U[k+1]==a**(2*m)*U[m]
                assert U[m-1]*U[k]-U[m]*U[k-1]==-a**(2*m)*U[m-1]
                for W in range(1,8):
                    w=F(W*W,c)
                    lhs=(c*W**(k-1)*(Z[k]*Z[2*k]-Z[k-2]*Z[2*k+2])
                         +c*W**(k+1)*(Z[k-2]*Z[2*k]-Z[k]*Z[2*k-2])
                         +Z[2*k]**2-Z[2*k-2]*Z[2*k+2])
                    rhs=c**(2*k)*a**k*(a**k+W*w**(m-1)*(U[m]-w*U[m-1]))
                    assert lhs==rhs
                    count+=1
                assert gcd(Z[2*k],a)==1
    print(f"PASS: {count} exact cleared Diophantine residual identities")

def main():
    checks=0
    for k in range(2,25):
        for s in map(F,("1/20","1/8","1/4","1/3","1/2","2/3","3/4","7/8","19/20","99/100")):
            for eps in (-1,1):
                want=psign(k,s) if eps==1 and k%2==0 and k>=4 else 1
                assert direct_sign(k,s,eps)==want,(k,s,eps,want)
                checks+=1
    prev=F(0)
    levels=list(range(4,42,2))+[50,64,100,128,200,256]
    for k in levels:
        lo,hi=root_bracket(k)
        assert prev<lo<hi
        prev=hi
        assert density(lo)<density(hi)
        print(f"k={k:3}: certified p in [{float(density(lo)):.12f}, {float(density(hi)):.12f}] (rounded display)")
    # Rational certificates for the elementary logarithm/exponential bounds.
    from math import factorial
    assert F(56,81)>F(11,16)
    assert sum(F(9,7)**i/factorial(i) for i in range(5))>F(7,2)
    assert F(48,77)<F(5,8) and F(1,3)<F(9,25)
    assert sum(F(5,3)**i/factorial(i) for i in range(5))>5
    assert F(5)<F(3,2)**4 and 25**2*5<64**2
    print(f"PASS: {checks} exact direct real-pole signs; {len(levels)} separated rational root brackets; 7 scalar-bound certificates")
if __name__=="__main__":
    main()
    diophantine_checks()
