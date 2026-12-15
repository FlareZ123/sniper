#!/usr/bin/env python3
"""MPFR-directed reciprocal gamma enclosures and exact Bernstein positivity."""
import ctypes as C
import ctypes.util
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, lcm, factorial

P, N = 256, 49
D = 1 << 512
A = Q('1.59911520630')
ALO = Q('1.5991152063230130193')
AHI = Q('1.5991152063230130194')

# Public MPFR ABI on x86_64 Linux: mpfr_prec_t, mpfr_sign_t,
# mpfr_exp_t, mp_limb_t*. MPFR_RNDU=2, MPFR_RNDD=3.
class Raw(C.Structure):
    _fields_ = [('prec', C.c_long), ('sign', C.c_int),
                ('exp', C.c_long), ('limbs', C.POINTER(C.c_ulong))]
R = C.POINTER(Raw)
m = C.CDLL(C.util.find_library('mpfr'))
UP, DOWN = 2, 3

def bind(name, args, restype=C.c_int):
    f = getattr(m, 'mpfr_' + name)
    f.argtypes, f.restype = args, restype
    return f

init = bind('init2', [R, C.c_long], None)
clear = bind('clear', [R], None)
setstr = bind('set_str', [R, C.c_char_p, C.c_int, C.c_int])
div = bind('div', [R, R, R, C.c_int])
gamma = bind('gamma', [R, R, C.c_int])
inv = bind('ui_div', [R, C.c_ulong, R, C.c_int])
getstr = bind('get_str', [C.c_void_p, C.POINTER(C.c_long), C.c_int,
                         C.c_size_t, R, C.c_int], C.c_void_p)
free = bind('free_str', [C.c_void_p], None)
version = bind('get_version', [], C.c_char_p)

def exact(r):
    e = C.c_long()
    p = getstr(None, C.byref(e), 2, P, C.byref(r), 0)
    assert p
    try:
        s = C.string_at(p).decode('ascii')
    finally:
        free(p)
    assert len(s) == P and set(s) <= {'0', '1'} and s[0] == '1'
    return Q(int(s, 2)) * Q(2)**(e.value - P)

def reciprocal_gamma_bounds(x):
    assert x >= 2
    if x == 2:
        return Q(1), Q(1)
    u, v, lo, hi = (Raw() for _ in range(4))
    for r in (u,v,lo,hi): init(C.byref(r), P)
    try:
        assert max(x.numerator.bit_length(), x.denominator.bit_length()) < P
        assert setstr(C.byref(u), str(x.numerator).encode(), 10, 0) == 0
        assert setstr(C.byref(v), str(x.denominator).encode(), 10, 0) == 0
        div(C.byref(lo), C.byref(u), C.byref(v), DOWN)
        div(C.byref(hi), C.byref(u), C.byref(v), UP)
        assert 2 <= exact(lo) <= x <= exact(hi)
        # Gamma is increasing on [2,infinity); reciprocal reverses bounds.
        gamma(C.byref(lo), C.byref(lo), DOWN)
        gamma(C.byref(hi), C.byref(hi), UP)
        inv(C.byref(lo), 1, C.byref(lo), UP)
        inv(C.byref(hi), 1, C.byref(hi), DOWN)
        a,b = exact(hi), exact(lo)
        assert 0 < a <= b
        return a,b
    finally:
        for r in (u,v,lo,hi): clear(C.byref(r))

@lru_cache(None)
def bounds(alpha):
    return [reciprocal_gamma_bounds(alpha*k+2) for k in range(N+1)]

def lower_coeffs(a,b=None):
    if b is None: b=a
    assert N%2==1 and 1<a<=b and a*(N+1)+2>32
    aa,bb=bounds(a),bounds(b)
    return [(bb[k][0] if k%2==0 else -aa[k][1])*D//1
            for k in range(N+1)]

def bernstein_on(c,a,b):
    # Integer endpoints: power coefficients of D*P(a+(b-a)*t).
    n=len(c)-1
    p=[sum(c[k]*comb(k,j)*a**(k-j)*(b-a)**j for k in range(j,n+1))
       for j in range(n+1)]
    L=lcm(*(comb(n,j) for j in range(n+1)))
    return [sum(p[j]*comb(i,j)*(L//comb(n,j)) for j in range(i+1))
            for i in range(n+1)], D*L

def halves(B):
    # de Casteljau at 1/2, integers scaled by 2**n.
    n=len(B)-1
    l,r=[B[0]<<n],[B[-1]<<n]
    while len(B)>1:
        B=[x+y for x,y in zip(B,B[1:])]
        l.append(B[0]<<(len(B)-1)); r.append(B[-1]<<(len(B)-1))
    return l,r[::-1]

def certify(alpha,a,b,target):
    B,scale=bernstein_on(lower_coeffs(alpha),a,b)
    stack=[(B,scale,0)]
    count=0; maxdepth=0; minbound=None
    while stack:
        B,S,depth=stack.pop()
        v=min(B)
        if v*target.denominator>S*target.numerator:
            count+=1; maxdepth=max(maxdepth,depth)
            bound=Q(v,S)
            minbound=bound if minbound is None else min(minbound,bound)
        else:
            assert depth<40, 'unresolved Bernstein interval'
            L,R=halves(B)
            stack.extend([(R,S<<N,depth+1),(L,S<<N,depth+1)])
    assert minbound>target
    print('alpha',alpha,'interval',a,b,'leaves',count,'maxdepth',maxdepth,
          'lower bound exceeds',target,'floor 1e-24 units',minbound*10**24//1)

def point_upper(alpha,x):
    n=N+1
    assert n%2==0 and 0<=x<=32 and alpha>1 and alpha*(n+1)+2>x
    s=Q(0)
    for k in range(n+1):
        lo,hi=reciprocal_gamma_bounds(alpha*k+2)
        s+=(hi if k%2==0 else -lo)*x**k
    return s

def negative(alpha,x,target):
    u=point_upper(alpha,x)
    assert u<target<0
    print('alpha',alpha,'x',x,'upper bound below',target,
          'ceil 1e-24 units',-(-u*10**24//1))

def gap_certificate():
    # Entire parameter continuum: alpha in [1599/1000,9/5],
    # x in [0,47/5]. Scale powers of the rational x endpoint by 5**N.
    L=lcm(*(comb(N,j) for j in range(N+1)))
    T=D*5**N*L
    fact=[47**k*5**(N-k) for k in range(N+1)]
    M=[[comb(i,j)*(L//comb(N,j)) for j in range(i+1)] for i in range(N+1)]
    stack=[(Q(1599,1000),Q(9,5),0)]
    count=0;maxdepth=0;minbound=None
    while stack:
        a,b,d=stack.pop()
        p=[v*f for v,f in zip(lower_coeffs(a,b),fact)]
        v=min(sum(p[j]*M[i][j] for j in range(i+1)) for i in range(N+1))
        if v*10000>T:
            count+=1;maxdepth=max(maxdepth,d)
            bound=Q(v,T);minbound=bound if minbound is None else min(minbound,bound)
        else:
            assert d<20, 'unresolved parameter cell'
            mid=(a+b)/2
            stack.extend([(mid,b,d+1),(a,mid,d+1)])
    assert minbound>Q(1,10000)
    print('alpha continuum',count,'leaves, depth',maxdepth,
          'min bound > 1e-4; floor 1e-9 units',minbound*10**9//1)
    pi=Q(355,113)  # classical strict upper bound on pi
    cells=[(Q(i,1000),Q(i+1,1000)) for i in range(1599,1799)]
    cells += [(Q(i,2000),Q(i+1,2000)) for i in range(3598,3600)]
    assert cells[0][0]==Q(1599,1000) and cells[-1][1]==Q(9,5)
    assert all(cells[j][1]==cells[j+1][0] for j in range(len(cells)-1))
    for a,b in cells:
        u=pi*(1/a-Q(1,2))
        co=1-u*u/2+u**4/24-u**6/720
        T=pi*(1/a+Q(1,2))/co
        assert 0<u<1 and co>0 and T>1
        assert T**b.numerator<Q(89,10)**b.denominator
    print('lower bound formula <8.9 on all',len(cells),'parameter cells')

def main():
    print('MPFR',version().decode('ascii'),'precision',P)
    assert Q(3,2)<A<ALO<AHI<Q(8,5) and ALO>Q(1599,1000)
    # Rational constants in the analytic tail proof.
    assert Q(9,10)/Q(22,7)/((Q(8,5)*Q(3,5))*Q(33,32)**2)>Q(1,4)
    assert sum(Q(3)**k/factorial(k) for k in range(9))>20
    assert 2**9<Q(15,4)**5
    # C10 witness: U(8/5)<11, pi^2<11, pi^2>9.8.
    assert Q(22,7)*Q(5,4)/Q(9,10)<Q(22,5)
    assert Q(22,5)**8<Q(11)**5 and Q(22,7)**2<11
    assert Q(314,100)**2>Q(49,5)
    certify(A,0,32,Q(7,10**12))
    certify(ALO,0,32,Q(1,10**20))
    negative(AHI,Q('14.00869902555538'),-Q(1,10**20))
    certify(Q(8,5),0,11,Q(1,1000))
    negative(Q(8,5),Q(14),-Q(1,10000))
    negative(Q(9,5),Q(49,5),-Q(1,100))
    gap_certificate()
    print('PASS: all exact coefficient/subdivision and scalar checks')

if __name__ == '__main__':
    main()
