#!/usr/bin/env python3
"""Independent directed-MPFR certificate for Agent69's two finite inequalities.
Every MPFR interval is converted to an exact dyadic Fraction; only rational
arithmetic determines signs.  The 120-cell grid and scaled integer controls
differ from the original 600-cell checker.  Run with Python 3 and libmpfr.
"""
import ctypes as C
from ctypes.util import find_library
from fractions import Fraction as F
from math import comb
from contextlib import contextmanager

BITS = 160
DOWN, UP, NEAR = 3, 2, 0
SCALE = 10**8
N = 120

class M(C.Structure):
    _fields_ = [('prec',C.c_long),('sign',C.c_int),('exp',C.c_long),('limbs',C.POINTER(C.c_ulong))]
MP = C.POINTER(M)
lib = C.CDLL(find_library("mpfr"))
def fn(name, args, restype=C.c_int):
    f = getattr(lib,"mpfr_"+name)
    f.argtypes, f.restype = args, restype
    return f
init = fn("init2",[MP,C.c_long],None)
clear = fn("clear",[MP],None)
setstr = fn("set_str",[MP,C.c_char_p,C.c_int,C.c_int])
div = fn("div",[MP,MP,MP,C.c_int])
mul = fn("mul",[MP,MP,MP,C.c_int])
gamma = fn("gamma",[MP,MP,C.c_int])
pi = fn("const_pi",[MP,C.c_int])
cos = fn("cos",[MP,MP,C.c_int])
power = fn("pow",[MP,MP,MP,C.c_int])
getstr = fn("get_str",[C.c_void_p,C.POINTER(C.c_long),C.c_int,C.c_size_t,MP,C.c_int],C.c_void_p)
free = fn("free_str",[C.c_void_p],None)
version = fn("get_version",[],C.c_char_p)

@contextmanager
def alloc(n):
    v = [M() for _ in range(n)]
    for x in v: init(C.byref(x),BITS)
    try: yield [C.byref(x) for x in v]
    finally:
        for x in v: clear(C.byref(x))

def exact(x):
    exponent=C.c_long()
    p=getstr(None,C.byref(exponent),2,BITS,x,NEAR)
    assert p
    try: s=C.string_at(p).decode("ascii")
    finally: free(p)
    assert set(s)<=set("01") and len(s)==BITS
    return F(int(s,2))*F(2)**(exponent.value-BITS)

def put(x,q,rnd):
    q=F(q)
    with alloc(2) as (n,d):
        assert q>0 and max(q.numerator.bit_length(),q.denominator.bit_length())<BITS
        assert setstr(n,str(q.numerator).encode(),10,NEAR)==0
        assert setstr(d,str(q.denominator).encode(),10,NEAR)==0
        div(x,n,d,rnd)
    assert (exact(x)<=q if rnd==DOWN else exact(x)>=q)

def rg(q):
    """Bounds 1/Gamma(q) for q>=2; Gamma is increasing there."""
    assert q>=2
    with alloc(2) as (a,b):
        put(a,q,DOWN); put(b,q,UP)
        assert exact(a)>=2
        gamma(a,a,DOWN); gamma(b,b,UP)
        return 1/exact(b),1/exact(a)

def x_bound(r):
    # X(a) increasing on [1,8/5].  The angle is in [0,pi/2).
    with alloc(3) as (a,b,c):
        put(a,(r-1)/r,UP); pi(b,UP)
        mul(a,a,b,UP)
        assert exact(a)<F(6,5)
        cos(a,a,DOWN)
        assert 0<exact(a)<1
        put(b,1,UP); div(b,b,a,UP)
        put(c,r,UP)
        power(b,b,c,UP)
        return F(ceil(exact(b)*SCALE),SCALE)

def ceil(x): return -((-x.numerator)//x.denominator)
def floor(x): return x.numerator//x.denominator

def certify():
    rows=[]; least=None; x_max=F(0)
    for i in range(N):
        l=1+F(3*i,5*N); r=l+F(3,5*N)
        X=x_bound(r); x_max=max(X,x_max)
        assert X<5 and X<7*l  # alternating-tail ratio for all k>=6
        ints=[]
        for k in range(6):
            if k==0:
                lo=l*rg(r+1)[0]
                hi=r*rg(l+1)[1]
            else:
                lo=rg((k+1)*r)[0]
                hi=rg((k+1)*l)[1]
            ints.append(floor((lo if k%2==0 else -hi)*X**k*SCALE))
        B=[sum(F(ints[k],SCALE)*F(comb(j,k),comb(5,k)) for k in range(j+1)) for j in range(6)]
        v=min(B)
        assert v>0,(i,v)
        least=v if least is None else min(least,v)
        rows.append(ints)
    # Upper bound on even truncation: directly bound the signed scaled terms
    # rather than rounding small reciprocal Gamma values to fixed precision.
    terms=[]
    assert F(8*25,5)+2>14
    for k in range(25):
        lo,hi=rg(F(8*k,5)+2)
        terms.append(ceil((hi if k%2==0 else -lo)*14**k*10**12))
    assert sum(terms)<-290_000_000  # in 10^-12 units
    print("MPFR",version().decode(),"bits",BITS,"cells",N)
    print("minimum control:",least,"~",float(least))
    print("maximum X:",x_max)
    print("upper at (8/5,2,-14):",F(sum(terms),10**12))
    print("PASS")
    return rows,terms


def emit_lean(template, output, rows, terms):
    from pathlib import Path
    def num(n): return str(n) if n>=0 else f"({n})"
    block = "\nnamespace Boundary81\n\ndef certificate : List Row := [\n"
    block += ",\n".join("  ⟨"+", ".join(map(num,row))+"⟩" for row in rows)
    block += "\n]\n\ndef negativeTerms : List Int := ["+", ".join(map(num,terms))+"]\n"
    block += """
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finiteCertificate : certificate.length = 120 ∧ certificate.all rowOK = true := by
  decide +kernel

theorem finiteRowsLower (r : Row) (hr : r ∈ certificate) (v : Rat)
    (hv0 : 0 ≤ v) (hv1 : v ≤ 1) :
    3000000 ≤ eval5 r.c0 r.c1 r.c2 r.c3 r.c4 r.c5 v :=
  rowLower r ((List.all_eq_true.mp finiteCertificate.2) r hr) v hv0 hv1

theorem negativeUpper : negativeTerms.length = 25 ∧ negativeTerms.sum < -290000000 := by
  decide +kernel

#print axioms finiteCertificate
#print axioms finiteRowsLower
#print axioms negativeUpper
end Boundary81
"""
    Path(output).write_text(Path(template).read_text(encoding="utf-8")+block,encoding="utf-8")

if __name__=="__main__":
    import sys
    rows,terms=certify()
    if len(sys.argv)==3:
        emit_lean(sys.argv[1],sys.argv[2],rows,terms)
    elif len(sys.argv)!=1:
        raise SystemExit("usage: certify_boundary81.py [Boundary81.lean GENERATED.lean]")
