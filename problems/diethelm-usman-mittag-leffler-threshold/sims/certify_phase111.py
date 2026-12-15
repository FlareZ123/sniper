#!/usr/bin/env python3
"""Exact directed MPFR Gamma enclosures + rational Bernstein positivity.

The analytic tail is proved in the accompanying manuscript, not inferred
from numerical sampling. MPFR is the only external arithmetic dependency.
"""
import ctypes as C
import ctypes.util
from fractions import Fraction as Q
from math import comb, lcm, factorial

P, N, SCALE = 256, 79, 1 << 512
A = Q(7, 5)
BLO, BHI = Q('1.60173064056'), Q('1.60173064058')
XW = Q('9.53515859552')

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

def rgamma(x):
    assert x > 1
    if x < 2:
        lo, hi = rgamma(x+1)
        return x*lo, x*hi
    u,v,lo,hi = (Raw() for _ in range(4))
    for r in (u,v,lo,hi): init(C.byref(r), P)
    try:
        assert max(x.numerator.bit_length(), x.denominator.bit_length()) < P
        assert setstr(C.byref(u), str(x.numerator).encode(), 10, 0) == 0
        assert setstr(C.byref(v), str(x.denominator).encode(), 10, 0) == 0
        div(C.byref(lo), C.byref(u), C.byref(v), DOWN)
        div(C.byref(hi), C.byref(u), C.byref(v), UP)
        assert 2 <= exact(lo) <= x <= exact(hi)
        # Gamma increasing on [2,infinity); reciprocal reverses directions.
        gamma(C.byref(lo), C.byref(lo), DOWN)
        gamma(C.byref(hi), C.byref(hi), UP)
        inv(C.byref(lo), 1, C.byref(lo), UP)
        inv(C.byref(hi), 1, C.byref(hi), DOWN)
        a,b = exact(hi), exact(lo)
        assert 0 < a <= b
        return a,b
    finally:
        for r in (u,v,lo,hi): clear(C.byref(r))

def rgamma_box(lo,hi):
    assert 1<lo<=hi
    if lo==hi:
        return rgamma(lo)
    if hi<2:
        # 1/Gamma(b)=b/Gamma(b+1), bound the two factors separately.
        return lo*rgamma(hi+1)[0], hi*rgamma(lo+1)[1]
    assert lo>=2
    return rgamma(hi)[0], rgamma(lo)[1]

def lower_polynomial(beta, beta_hi=None):
    # Odd truncation is a lower bound: for k>=N+1 the successive
    # absolute term ratio is <= x/(a*k+beta)<1 on [0,34].
    beta_hi=beta if beta_hi is None else beta_hi
    assert N % 2 == 1 and A*(N+1)+beta > 34
    bounds = [rgamma_box(A*k+beta,A*k+beta_hi) for k in range(N+1)]
    return [(lo if k%2==0 else -hi)*SCALE//1
            for k,(lo,hi) in enumerate(bounds)]

def bernstein(c, left, right):
    n = len(c)-1
    left,right=Q(left),Q(right)
    assert 0<=left<right
    D=lcm(left.denominator,right.denominator)
    a,b=int(left*D),int(right*D)
    L = lcm(*(comb(n,j) for j in range(n+1)))
    p = [sum(c[k]*comb(k,j)*a**(k-j)*(b-a)**j*D**(n-k)
             for k in range(j,n+1)) for j in range(n+1)]
    return [sum(p[j]*comb(i,j)*(L//comb(n,j)) for j in range(i+1))
            for i in range(n+1)], SCALE*L*D**n

def halves(B):
    n = len(B)-1
    left,right = [B[0]<<n],[B[-1]<<n]
    while len(B)>1:
        B=[x+y for x,y in zip(B,B[1:])]
        left.append(B[0]<<(len(B)-1)); right.append(B[-1]<<(len(B)-1))
    return left,right[::-1]

def positive_coeffs(c,left,right,label):
    B,S = bernstein(c,left,right)
    n=len(B)-1
    stack=[(B,S,0)]; nleaf=depth=0; floor=None
    while stack:
        B,S,d=stack.pop(); v=min(B)
        if v>0:
            nleaf+=1; depth=max(depth,d)
            q=Q(v,S); floor=q if floor is None else min(floor,q)
        else:
            assert d<60, 'unresolved Bernstein interval'
            L,R=halves(B)
            stack.extend([(R,S<<n,d+1),(L,S<<n,d+1)])
    assert floor>0
    print(label,'on',left,right,'leaves',nleaf,'depth',depth,
          'lower bound floor in 1e-18 units',floor*10**18//1)
    return floor

def positive(beta):
    return positive_coeffs(lower_polynomial(beta),0,34,'positive beta '+str(beta))

def unique_tangency():
    # Interval in beta encloses the phase boundary. Exclude all roots outside
    # [9.5,9.57] and prove E_xx>0 inside, uniformly throughout this box.
    c=lower_polynomial(BLO,BHI)
    xl,xh=Q('9.5'),Q('9.57')
    positive_coeffs(c,0,xl,'left exclusion all beta')
    positive_coeffs(c,xh,34,'right exclusion all beta')
    # For k>=80, the second derivative tail ratio is <=
    # ((k+1)/(k-1))*34/(A*k+BLO) < 1. First omitted term is positive.
    assert Q(N+2,N)*34/(A*(N+1)+BLO)<1
    d=[k*(k-1)*c[k] for k in range(2,N+1)]
    positive_coeffs(d,xl,xh,'strict second x derivative all beta')

def negative(beta,x):
    n=N+1
    assert n%2==0 and 0<=x<=34 and A*(n+1)+beta>x
    s=Q(0)
    for k in range(n+1):
        lo,hi=rgamma(A*k+beta)
        s+=(hi if k%2==0 else -lo)*x**k
    assert s<0
    print('negative beta',beta,'at x',x,
          'upper bound ceil in 1e-18 units',-(-s*10**18//1))
    return s

if __name__=='__main__':
    assert Q(8,5)<BLO<BHI<Q(161,100)
    assert 8**7>16**5 and 12**7<34**5 and 12**4<8**5
    assert Q(7,16)/Q(22,7)/Q(17,16)**2/Q(4,5)/Q(9,5)==Q(2450,28611)>Q(1,12)
    assert Q(10,7)+Q(5,48)+Q(1,144)+Q(2,1728)<2
    assert sum(Q(3)**k/factorial(k) for k in range(9))>20
    assert 20**2>24*8
    print('MPFR',version().decode('ascii'),'precision',P)
    negative(BLO,XW)
    positive(BHI)
    unique_tangency()
    print('PASS: exact point sign and continuum positivity certificate')
