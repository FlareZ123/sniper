#!/usr/bin/env python3
"""Exact rational certificate for a positive-width rank-two interval obstruction.

No numerical or symbolic package is required for the certificate. Every
derivative range is an inclusion interval, computed with Fraction arithmetic.
The source datum is 5-cycle rank-one completion after a scalar Schur complement.
"""
from fractions import Fraction as Q
from dataclasses import dataclass
from functools import reduce
import json

@dataclass(frozen=True)
class I:
    lo: Q
    hi: Q
    def __init__(self, lo, hi=None):
        object.__setattr__(self, 'lo', Q(lo))
        object.__setattr__(self, 'hi', Q(lo if hi is None else hi))
        assert self.lo <= self.hi
    def __add__(self, other):
        other = other if isinstance(other, I) else I(other)
        return I(self.lo+other.lo, self.hi+other.hi)
    __radd__=__add__
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self, other): return self + (-other if isinstance(other,I) else -I(other))
    def __rsub__(self, other): return I(other)+(-self)
    def __mul__(self, other):
        other = other if isinstance(other,I) else I(other)
        z=[x*y for x in (self.lo,self.hi) for y in (other.lo,other.hi)]
        return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(self, other):
        other=other if isinstance(other,I) else I(other)
        assert other.lo*other.hi>0
        return self*I(1/other.hi,1/other.lo)
    def pair(self): return [str(self.lo),str(self.hi)]

def prod(xs): return reduce(lambda a,b:a*b,xs,I(1))
def except_product(xs,j): return prod(xs[:j]+xs[j+1:])
def pmul(a,b):
    out=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out
def linear_product(coefficients):
    out=[Q(1)]
    for c in coefficients: out=pmul(out,[Q(-1),Q(c)])
    return out

def matrix_rank(matrix):
    """Ordinary Gaussian elimination over exact rational numbers."""
    a=[row[:] for row in matrix]
    rank=0
    for j in range(len(a[0])):
        pivot=next((i for i in range(rank,len(a)) if a[i][j]),None)
        if pivot is None:
            continue
        a[rank],a[pivot]=a[pivot],a[rank]
        scale=a[rank][j]
        a[rank]=[x/scale for x in a[rank]]
        for i in range(rank+1,len(a)):
            factor=a[i][j]
            a[i]=[x-factor*y for x,y in zip(a[i],a[rank])]
        rank+=1
    return rank

T=I(Q(79,100),Q(4,5))
EPS=Q(1,1000)
A=[Q(1),Q(1),Q(-4),Q(-4),Q(-8,7)]
B=[-a for a in A]
# Signed directions for G=product(cyclic edges)-product(diagonal edges).
D_SIGN=[-1]*5
E_SIGN=[1,1,-1,-1,1]
V_SIGN=[1,1,1,1,-1]
U_SIGN=[-1,1,-1,1,1]
def widen(a,s): return I(a,a+EPS) if s==1 else I(a-EPS,a)
D=[widen(a,s) for a,s in zip(A,D_SIGN)]
E=[widen(a,s) for a,s in zip(B,E_SIGN)]
U=[widen(1,s) for s in U_SIGN]
V=[widen(1,s) for s in V_SIGN]
P=[T*D[i]-V[i]*U[i] for i in range(5)]
R=[T*E[i]-V[i]*U[(i+1)%5] for i in range(5)]

def main():
    # G(t; base)=256/7*t*(t^2-5/8)^2; coefficient order ascending.
    p=linear_product(A);r=linear_product(B)
    coeff=[y-x for x,y in zip(p,r)]
    expected=[Q(0),Q(100,7),Q(0),Q(-320,7),Q(0),Q(256,7)]
    assert coeff==expected
    assert T.lo**2 < Q(5,8) < T.hi**2
    # 5/8 cannot be the square of a rational number: its reduced numerator 5
    # is not an integer square. The manuscript supplies the standard proof.
    rows=[]
    for k in range(5):
        derivative=-T*except_product(P,k)
        bound=D_SIGN[k]*derivative
        rows.append((f'd{k+1}',D_SIGN[k],bound))
    for k in range(5):
        derivative=T*except_product(R,k)
        bound=E_SIGN[k]*derivative
        rows.append((f'e{k+1}',E_SIGN[k],bound))
    for k in range(5):
        derivative=U[k]*except_product(P,k)-U[(k+1)%5]*except_product(R,k)
        bound=V_SIGN[k]*derivative
        rows.append((f'v{k+1}',V_SIGN[k],bound))
    for k in range(5):
        j=(k-1)%5
        derivative=V[k]*except_product(P,k)-V[j]*except_product(R,j)
        bound=U_SIGN[k]*derivative
        rows.append((f'u{k+1}',U_SIGN[k],bound))
    for name,sign,bound in rows:
        assert bound.lo>Q(1,20),(name,bound)
    # Explicit rank-one cycle completion, with beta_1=1.
    # The recurrence is exact at t=sqrt(5/8), but these intervals bound its
    # entries uniformly for every t in T (closure is needed only at the root).
    S=[I(a)-I(1)/T for a in A]
    C=[I(b)-I(1)/T for b in B]
    beta=[I(1)]
    for k in range(4): beta.append(beta[-1]*C[k]/S[k])
    alpha=[S[k]/beta[k] for k in range(5)]
    entries=[[I(1)/T+alpha[i]*beta[j] for j in range(5)] for i in range(5)]
    # The broad intervals assigned to the 15 unspecified interior entries.
    for i in range(5):
        for j in range(5):
            if j not in {i,(i+1)%5}:
                assert Q(-21)<entries[i][j].lo
                assert entries[i][j].hi<Q(21)

    # Literal interval matrix, including all 15 independent broad entries.
    box=[[T]+U]
    for i in range(5):
        row=[V[i]]
        for j in range(5):
            row.append(D[i] if j==i else E[i] if j==(i+1)%5 else I(-100,100))
        box.append(row)
    assert all(z.lo<z.hi for row in box for z in row)

    # Rational rank-three witness: rank-one Schur path, with its final edge
    # corrected. Check membership in the literal 36-entry box and rank itself.
    q=Q(79,100)
    sq=[a-1/q for a in A]
    cq=[b-1/q for b in B]
    bq=[Q(1)]
    for k in range(4):
        bq.append(bq[-1]*cq[k]/sq[k])
    aq=[sq[k]/bq[k] for k in range(5)]
    rational_witness=[[q]+[Q(1)]*5]
    rational_witness.extend([[Q(1)]+[1/q+aq[i]*bq[j] for j in range(5)] for i in range(5)])
    rational_witness[5][1]=B[4]
    assert all(box[i][j].lo<=rational_witness[i][j]<=box[i][j].hi
               for i in range(6) for j in range(6))
    assert matrix_rank(rational_witness)==3
    report={
        'claim':'All 36 rational-endpoint intervals have positive width; real minimum rank 2, rational minimum rank 3.',
        't_interval':T.pair(),'epsilon':str(EPS),
        'base_G_coefficients':[str(x) for x in coeff],
        'directions':dict(d=D_SIGN,e=E_SIGN,u=U_SIGN,v=V_SIGN),
        'signed_derivative_ranges':[{ 'variable':n,'direction':s,'interval':v.pair()} for n,s,v in rows],
        'minimum_signed_derivative_lower_bound':str(min(v.lo for _,_,v in rows)),
        'witness_interior_entry_enclosures':[[z.pair() for z in row] for row in entries],
        'literal_box':[[z.pair() for z in row] for row in box],
        'rational_witness':[[str(z) for z in row] for row in rational_witness],
        'checks':dict(polynomial_identity=True,irrational_root_inside_t_interval=True,
          derivative_signs=len(rows),unspecified_entry_bounds=15,
          positive_interval_widths=36,rational_witness_membership=True,rational_witness_rank=3),
    }
    print(json.dumps(report,indent=2))

if __name__=='__main__': main()
