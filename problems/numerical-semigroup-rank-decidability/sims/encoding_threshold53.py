#!/usr/bin/env python3
"""Finite diagnostics for the encoding theorem, no floating-point arithmetic.
The optional QF_LRA diagnostic uses system libz3; it is not a dependency
of the all-cones proof. All integer gap and wrap checks are exact.
"""
from itertools import product
from fractions import Fraction as Q
from random import Random
import ctypes
import ctypes.util

# Square cone, generator columns in order (0,0),(1,0),(0,1),(1,1).
B=((1,1,1,1),(0,1,0,1),(0,0,1,1))
def mul(M,z):return tuple(sum(a*b for a,b in zip(row,z)) for row in M)
def cone(x):
    h,a,b=x
    return h>=0 and 0<=a<=h and 0<=b<=h

def grade(N,x):return N*N*x[0]+N*x[1]+x[2]
def member(n,A):
    if n<0:return False
    # For diagnostic n, iterate the possible length and two margins instead
    # of dynamic programming over all integers to n.
    N=A
    for h in range(n//(N*N)+1):
        u=n-h*N*N
        for x in range(min(h,u//N)+1):
            y=u-N*x
            if 0<=y<=h:return True
    return False

def witness_set(L):
    return [z for z in product(range(-L,L+1),repeat=4)
            if sum(map(abs,z))<=L and not cone(mul(B,z))]

def smt(W,k):
    d=['(set-logic QF_LRA)']
    for i in range(k):
        for j in range(4):
            d += [f'(declare-const x{i}_{j} Real)',f'(assert (>= x{i}_{j} 0))']
        d.append('(assert (= (+ '+' '.join(f'x{i}_{j}' for j in range(4))+') 1))')
    for z in W:
        opts=[]
        for i in range(k):
            terms=' '.join(f'(* {a if a>=0 else f"(- {-a})"} x{i}_{j})' for j,a in enumerate(z) if a)
            opts.append(f'(<= (+ 0 {terms}) 0)')
        d.append('(assert (or '+' '.join(opts)+'))')
    return '\n'.join(d+['(check-sat)'])

def z3run(s):
    path=ctypes.util.find_library('z3')
    if not path:return None
    z=ctypes.CDLL(path)
    z.Z3_mk_config.restype=ctypes.c_void_p
    z.Z3_mk_context.argtypes=[ctypes.c_void_p];z.Z3_mk_context.restype=ctypes.c_void_p
    z.Z3_del_config.argtypes=[ctypes.c_void_p];z.Z3_del_context.argtypes=[ctypes.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p];z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
    cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
    ans=z.Z3_eval_smtlib2_string(ctx,s.encode()).decode().strip();z.Z3_del_context(ctx)
    return ans

def main():
    # Eight explicit witnesses: D=2, L=5. Each coefficient row can
    # exclude at most two, by the analytic rectangle argument.
    W=[]
    for I in [(0,1),(0,2),(1,3),(2,3)]:
        for j in set(range(4))-set(I):
            z=tuple(5 if i in I else -2 if i==j else 1 for i in range(4))
            assert sum(map(abs,z))==13 and not cone(mul(B,z));W.append(z)
    a=z3run(smt(W,3));print('square k=3 eight-witness QF_LRA=',a,flush=True)
    assert a in (None,'unsat'),a
    for N in range(11,81):
        assert all(not member(grade(N,mul(B,z)),N) for z in W)
    print('PASS: all eight explicit grades forbidden at each N=11..80',flush=True)
    # Verify the sparse 2d-vertex cube certificates and the digit bound.
    checked=0
    for d in range(2,31):
        P=[tuple(int(j<=i) for j in range(1,d+1)) for i in range(1,d+1)]
        Qs=[tuple(1-x for x in p) for p in P]; cols=P+Qs
        F=[[p[i] for p in cols] for i in range(d)]+[[1-p[i] for p in cols] for i in range(d)]
        assert len(set(cols))==2*d
        H=d*(d*d+1)+d-1;N=H+2
        for i in range(2*d):
            assert F[i][i]==1 and sum(F[i])==d
            assert all(i==j or not(F[i][j] and F[j][i]) for j in range(2*d))
            z=[-d if j==i else 1 if F[i][j] else d*d+1 for j in range(2*d)]
            h=sum(z); coords=[sum(c[k]*v for c,v in zip(cols,z)) for k in range(d)]
            assert sum(a*b for a,b in zip(F[i],z))==-1
            assert h==d*(d*d+1)-1 and all(-d<=v<=H for v in coords)
            n=sum(N**(d-k)*v for k,v in enumerate([h]+coords))
            assert 0<n<(h+1)*N**d
            assert N==d**3+2*d+1 and N>2*(d+1)+1
            checked+=1
    print('PASS: sparse cube certificates checked=',checked)
    # Check all jump points and midpoint ages of scalar-kernel lines.
    N=47; rng=Random(53); count=0;bad=0;good=0
    for case in range(64):
        if case<16:
            c=rng.randrange(-40,41) or 1
            v=(c,-c,-c,c)
        else:
            # a_1-a_0=N, a_2-a_0=1; this short relation is scalar
            # but not a vector relation. Add a random exact kernel multiple.
            q=rng.randrange(-8,9) or 1;c=rng.randrange(-40,41)
            v=(q*(N-1)+c,q-c,-q*N-c,c)
            assert grade(N,mul(B,v))==0
        times=sorted({Q(i,abs(x)) for x in v if x for i in range(abs(x)+1)}|{Q(0),Q(1)})
        times=sorted(set(times)|{(a+b)/2 for a,b in zip(times,times[1:])})
        is_good=True
        for t in times:
            f=tuple(t*x-(t*x).__floor__() for x in v)
            b=mul(B,f);a=grade(N,b);assert a.denominator==1
            ok=member(int(a),N);is_good &= ok;count+=1
            if case<16:assert all(x.denominator==1 for x in b) and cone(b)
        if case<16:assert is_good;good+=1
        else:assert not is_good;bad+=1
    print('PASS: exact fractional-age samples=',count,'safe lines=',good,'non-vector scalar lines rejected=',bad)

if __name__=='__main__':main()
