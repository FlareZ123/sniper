#!/usr/bin/env python3
"""Exact all-exponent equal-gap mark-index-two exclusion at odd smaller primes."""
import sympy as s
p = s.symbols('p')
z = 1/p
C = 1/(1-z)
checks = 0

def tail(m,g):
    return z**m/(1-z**g)

def U(A,B):
    return s.cancel((C-B)/(B-A))

def pos(f,cut=5):
    """Strictly positive rational function on [cut,infinity)."""
    global checks
    n,d = s.fraction(s.cancel(f))
    N,D = (s.Poly(s.expand(v.subs(p,p+cut)),p) for v in (n,d))
    assert (all(min(v.all_coeffs())>=0 and v.TC()>0 for v in (N,D)) or
            all(max(v.all_coeffs())<=0 and v.TC()<0 for v in (N,D))), f
    checks += 1

# h_q=1: B starts at 1; A starts at 2 or at >=3.
q0lo,q0hi = U(0,tail(1,2)), U(tail(3,4),z)
q1lo,q1hi = U(z**2,tail(1,2)), U(tail(2,3),z)
assert s.cancel(q0lo-p)==0
pos(p+3/p-q0hi); pos(q1lo-p-1); pos(p+1+3/p-q1hi)
# A starts 2: split B according to whether its second mark is 3.
q1a_lo,q1a_hi = q1lo, U(tail(2,3),z+z**3)
q1b_lo,q1b_hi = U(z**2,z+tail(4,3)),q1hi

# h_p=2: both start after 1, B starts 2, A starts >=3.
B0,B1 = z**2,tail(2,3)
pos((p+2)**2-U(tail(3,4),B0))
for m in (3,4):
    T = p**2+(2 if m==3 else 1)*p+(2 if m==3 else 1)
    lo,hi = U(z**m,B1), U(tail(m,m+1),B0)
    pos(lo-T); pos(T+1-hi); pos(lo-T-3/T)
T,Q = p**2+p,p**2+p-1
assert s.cancel(U(0,B1)-T)==0
pos(T+1-U(tail(5,6),B0))
# Parity forces q=Q and A_q starts 2.
qhi = q1hi.subs(p,Q)
pos(U(0,z**2+tail(6,4))-qhi)  # B has no mark 5
pos(U(z**5,B1)-qhi)             # A starts 5
lo,hi = U(z**6,B1), U(tail(6,7),z**2+z**5)
pos(lo-q1a_hi.subs(p,Q)); pos(q1b_lo.subs(p,Q)-hi)
pos(q1a_lo.subs(p,Q)-U(tail(7,8),z**2+z**5))
assert checks==16,checks

# p=3: same prefix bounds; q^2>U, so h_q=1, and q<U<19.
assert U(tail(3,4),B0).subs(p,3)==s.Rational(1000,53)<19
P=[]
for m in (3,4,5,6,7): # 7 denotes first mark >=7
    for b5 in (False,True):
        blo,bhi = ((z**2+z**5,B1) if b5 else
                   (B0,z**2+tail(6,4)))
        alo,ahi = (z**m if m<7 else 0),tail(m,m+1)
        P.append((U(alo,bhi).subs(p,3),U(ahi,blo).subs(p,3)))
finite=0
for q in (5,7,11,13,17):
    for lo,hi in ((q0lo,q0hi),(q1a_lo,q1a_hi),(q1b_lo,q1b_hi)):
        l,h=lo.subs(p,q),hi.subs(p,q)
        for a,b in P:
            assert b<l or h<a,(q,a,b,l,h)
            finite+=1
assert finite==150
print('PASS',checks,'uniform strict rational inequalities;',finite,'exact rational disjointness checks at p=3')
