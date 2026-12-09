#!/usr/bin/env python3
"""Exact finite dyadic UR criterion for three fully factored rationally cyclic cases.

Standard library only. Complete negative coverage is asserted only after checking
cyclicity, factor product, and irreducibility of every supplied factor.
"""
from fractions import Fraction as Q
from itertools import product, permutations
from math import gcd, isqrt, lcm
import json


def mat(rows): return tuple(tuple(Q(x) for x in row) for row in rows)
def eye(n): return mat([[int(i == j) for j in range(n)] for i in range(n)])
def scale(c, a): return tuple(tuple(c*x for x in row) for row in a)
def add(a, b): return tuple(tuple(x+y for x, y in zip(ra, rb)) for ra, rb in zip(a, b))
def sub(a, b): return add(a, scale(-1, b))
def mul(a, b):
    return tuple(tuple(sum((a[i][k]*b[k][j] for k in range(len(b))), Q(0))
                       for j in range(len(b[0]))) for i in range(len(a)))
def det(a):
    total, n = Q(0), len(a)
    for pi in permutations(range(n)):
        value = Q((-1)**sum(pi[i]>pi[j] for i in range(n) for j in range(i+1, n)))
        for i in range(n): value *= a[i][pi[i]]
        total += value
    return total
def rankq(a):
    b, rank = [list(row) for row in a], 0
    for col in range(len(b[0])):
        pivot = next((i for i in range(rank, len(b)) if b[i][col]), None)
        if pivot is None: continue
        b[rank], b[pivot] = b[pivot], b[rank]
        value = b[rank][col]
        b[rank] = [x/value for x in b[rank]]
        for i in range(len(b)):
            if i != rank:
                value = b[i][col]
                b[i] = [x-value*y for x,y in zip(b[i], b[rank])]
        rank += 1
    return rank
def parity(x):
    x=Q(x)
    if x.denominator % 2 == 0: raise ValueError('not dyadically integral')
    return x.numerator % 2
def bits(a):
    value=0
    for i, x in enumerate(x for row in a for x in row): value |= parity(x)<<i
    return value
def rank2bits(value, n):
    rows=[(value>>(n*i)) & ((1<<n)-1) for i in range(n)]
    pivots={}
    for row in rows:
        while row:
            p=row.bit_length()-1
            if p not in pivots:
                pivots[p]=row
                break
            row ^= pivots[p]
    return len(pivots)
def relation(columns):
    pivots={}
    for i, col in enumerate(columns):
        value, relation_mask=col, 1<<i
        while value:
            p=value.bit_length()-1
            if p not in pivots:
                pivots[p]=(value, relation_mask)
                break
            other, mask=pivots[p]
            value ^= other
            relation_mask ^= mask
        if value == 0: return relation_mask
    return None
def polynomial(coefficients, a):
    out, power=scale(0, eye(len(a))), eye(len(a))
    for c in coefficients:
        out=add(out, scale(Q(c), power)); power=mul(power, a)
    return out
def polymul(a, b):
    out=[Q(0)]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i+j] += x*y
    return tuple(out)
def polyvalue(a, x):
    out=Q(0)
    for c in reversed(a): out=out*x+c
    return out
def charpoly(a):
    n, b, descending=len(a), eye(len(a)), [Q(1)]
    for k in range(1, n+1):
        ab=mul(a,b); c=-sum(ab[i][i] for i in range(n))/k
        descending.append(c); b=add(ab,scale(c,eye(n)))
    return tuple(reversed(descending))
def divisors_int(n):
    n=abs(n)
    if n==0: return [0]
    out=[]
    for d in range(1,isqrt(n)+1):
        if n%d==0:
            out.append(d)
            if d*d!=n: out.append(n//d)
    return sorted(out)
def irreducible_small(f):
    degree=len(f)-1
    if degree==1: return True
    if degree not in (2,3): raise ValueError('checker supports factors of degrees 1,2,3 only')
    den=lcm(*(x.denominator for x in f)); z=[int(x*den) for x in f]
    if z[0]==0: return False
    candidates={Q(sign*p,q) for p in divisors_int(z[0]) for q in divisors_int(z[-1]) for sign in (-1,1)}
    return all(polyvalue(f,x)!=0 for x in candidates)
def companion(f):
    n=len(f)-1; out=[[0]*n for _ in range(n)]
    for i in range(1,n): out[i][i-1]=1
    for i in range(n): out[i][-1]=-f[i]
    return mat(out)
def saturate(basis):
    basis=list(basis); steps=[]
    while True:
        mask=relation([bits(x) for x in basis])
        if mask is None: return basis, steps
        p=(mask & -mask).bit_length()-1
        combination=scale(0,basis[0])
        for i,b in enumerate(basis):
            if mask>>i & 1: combination=add(combination,b)
        replacement=scale(Q(1,2),combination)
        bits(replacement)  # Integral coordinates are checked after every step.
        basis[p]=replacement
        steps.append({'relation_mask':mask,'replaced_column':p})
def serialize(a): return [[str(x) for x in row] for row in a]


def classify(a, factors, cyclic_vector):
    n=len(a); f=charpoly(a)
    expected=(Q(1),)
    for q,e in factors:
        if not irreducible_small(q): raise ValueError('unverified irreducible factor')
        for _ in range(e): expected=polymul(expected,q)
    if expected!=f: raise ValueError('factor product mismatch')
    columns=[]; v=cyclic_vector
    for _ in range(n): columns.append(v); v=mul(a,v)
    krylov=tuple(tuple(c[i][0] for c in columns) for i in range(n))
    if not det(krylov): raise ValueError('not a cyclic vector over Q')
    reports=[]; accepted=[]; tested=0
    for exponents in product(*(range(e+1) for q,e in factors)):
        d=(Q(1),)
        for (q,e),s in zip(factors,exponents):
            for _ in range(s): d=polymul(d,q)
        r=n-len(d)+1
        basis=[]; current=polynomial(d,a)
        for _ in range(r): basis.append(current); current=mul(current,a)
        basis,steps=saturate(basis) if basis else ([],[])
        columns=[bits(b) for b in basis]
        if relation(columns) is not None: raise ValueError('unsaturated basis')
        successes=[]
        for mask in range(1<<r):
            tested+=1; xb=0
            for i,column in enumerate(columns):
                if mask>>i & 1: xb ^= column
            if rank2bits(xb,n)!=r or rank2bits(bits(a)^xb,n)!=n: continue
            x=scale(0,eye(n))
            for i,b in enumerate(basis):
                if mask>>i & 1: x=add(x,b)
            if rankq(x)!=r or parity(det(sub(a,x)))!=1 or mul(x,a)!=mul(a,x):
                raise ValueError('lift certificate failed')
            successes.append(mask)
            accepted.append({'divisor':[str(v) for v in d], 'binary_coefficients':mask,
                             'regular_part':serialize(x),'regular_rank':r,
                             'unit_determinant':str(det(sub(a,x)))})
        reports.append({'divisor':[str(v) for v in d], 'dimension':r,
                        'saturation_steps':steps,'cases':1<<r,'successful_masks':successes})
    if tested>3**n: raise ValueError('enumeration bound failed')
    return {'ur':bool(accepted),'characteristic_polynomial':[str(x) for x in f],
            'rational_cyclic_determinant':str(det(krylov)), 'tested':tested,
            'divisor_reports':reports,'first_witness':accepted[0] if accepted else None}


def main():
    a=mat([[1,-2,1],[1,2,0],[0,0,1]])
    d=mat([[0,0,-2],[1,0,-1],[0,1,-1]])
    f=add(mul(d,d),d)
    chi=(Q(-2),Q(3),Q(2),Q(1))
    g=companion(chi)
    q_a=(Q(4),Q(-3),Q(1))
    linear=(Q(-1),Q(1))
    reports={
        'A_UR_not_SR':classify(a,[(linear,1),(q_a,1)],mat([[0],[0],[1]])),
        'F_SR_not_clean':classify(f,[(chi,1)],mat([[1],[0],[0]])),
        'same_char_companion_not_UR':classify(g,[(chi,1)],mat([[1],[0],[0]])),
        'repeated_irreducible_companion_not_UR':classify(
            companion(polymul(chi,chi)),[(chi,2)],mat([[1],[0],[0],[0],[0],[0]])),
        'repeated_one_root_companion_UR':classify(
            companion(polymul(polymul(linear,linear),q_a)),
            [(linear,2),(q_a,1)],mat([[1],[0],[0],[0]])),
    }
    if [v['ur'] for v in reports.values()] != [True,True,False,False,True]:
        raise ValueError('unexpected classifications')
    print(json.dumps({'status':'PASS','reports':reports},indent=2))


if __name__=='__main__': main()
