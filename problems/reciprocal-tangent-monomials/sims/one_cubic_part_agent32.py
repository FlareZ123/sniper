"""Exact rational certificates for the one-cubic-part theorem. Python 3 + SymPy."""
from math import comb
from functools import cache
import sympy as S

x = S.symbols("x")
def B(s):
    return (-1)**s * 2**(s-1) / ((1-x)**(s-1)*(1+x)**(s+1))
def D(s):
    return (-1)**s * B(s).subs(x, -x)

A = [-1/((1-x)*(1+x)**2)]
for s in range(1, 6):
    A.append(S.factor((S.diff(A[-1], x)+(s+1)*B(s+1))/(1-(s+1)*x)))

def poles(F):
    terms = []
    for t in S.Add.make_args(S.apart(F, x)):
        num, den = S.fraction(t)
        constant, factors = S.factor_list(den, x)
        [(base, k)] = factors
        assert S.degree(base, x) == 1 and S.degree(num, x) == 0
        j = -base.coeff(x)/base.subs(x, 0)
        assert j.is_Integer
        c = num/(constant*base.subs(x, 0)**k)
        terms.append((int(j), int(k), c))
    assert S.cancel(F-sum(c/(1-j*x)**k for j,k,c in terms)) == 0
    return terms

thresholds = [4,3,4,7,10]
leaders = [S.Rational(16,9), S.Rational(729,32), S.Rational(32768,45),
           S.Rational(48828125,1152), S.Rational(1020513244660992,262609375)]
exceptions = [{1:-2,3:0},{0:-14,2:-6},{},{},{}]
for s in range(1,6):
    F = A[s] if s<5 else A[s]-20*D(6)/(1-6*x)
    q, R = s+1, thresholds[s-1]
    terms = poles(F)
    lead = [(j,k,c) for j,k,c in terms if j==q]
    assert lead == [(q,1,leaders[s-1])]
    L = lead[0][2]
    others = [(j,k,c) for j,k,c in terms if j!=q]
    assert all(0<abs(j)<q and abs(j)*(R+k)<=q*(R+1) for j,k,c in others)
    E = sum(abs(c)*comb(R+k-1,k-1)*S.Rational(abs(j),q)**R for j,k,c in others)/L
    assert E<S.Rational(99,100)
    coeff = lambda r: sum(c*comb(r+k-1,k-1)*j**r for j,k,c in terms)
    actual = {r:coeff(r) for r in range(R) if coeff(r)<=0}
    assert actual==exceptions[s-1]
    print("PASS",s,"threshold",R,"lead",L,"tail bound < 99/100","exceptions",actual)

@cache
def C(r,s,t):
    if min(r,s,t)<0: return 0
    if r+s+t==0: return 1
    return ((s+2*t-1)*C(r-1,s,t)+(r+1)*C(r+1,s-1,t)
            +(s+1)*C(r,s+1,t-1))

n = 0
for s in range(21):
    for r in range(51):
        v = C(r,s,1)
        assert (v==0)==((r,s)==(3,1))
        if s>=3: assert v>0
        assert C(r,s,0)!=0
        n+=1
print("PASS",n,"independent recurrence diagnostics (not the all-degree proof)")

checks = 0
for t in range(2,13):
    for s in range(12):
        for r in range(26):
            v=C(r,s,t)
            if (r,s,t) in [(0,1,2),(0,0,3)]: assert v==-15
            else: assert v>0
            checks+=1
print("PASS",checks,"higher-cubic recurrence diagnostics")
