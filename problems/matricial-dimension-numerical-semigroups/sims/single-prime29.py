#!/usr/bin/env python3
"""Independent exact one-prime dimension-37 witness for <39,40,47>.
All arithmetic is integral. Optional --matrix materializes the dyadic matrix
using modular triangular elimination; only the Python standard library is needed.
"""
from itertools import product
import sys

G = (39, 40, 47)
F, d, h = 389, 37, 390
M = 1 << h
S = [False] * (F + 40)
S[0] = True
for n in range(1, len(S)):
    S[n] = any(n >= g and S[n-g] for g in G)
assert all(S[F+1:F+40])
gaps = [n for n in range(F+1) if not S[n]]
PF = [n for n in gaps if all(S[n+g] for g in G if n+g < len(S))]
assert len(gaps) == 209 and PF == [382, 389]
assert all(S[n] == (n >= 40*(n%39%8)+47*(n%39//8)) for n in range(len(S)))

# Compute powers in the cubic algebra without expanding polynomials.
def rems(par, mod):
    u,v,w,a,b,c = par
    q = [1,0,0]; powers = [q]
    for _ in range(40):
        x,y,z = q
        q = [(-w*z)%mod,(x-v*z)%mod,(y-u*z)%mod]
        powers.append(q)
    P = [(powers[0][i]+a*powers[39][i]+b*powers[40][i])%mod for i in range(3)]
    N = [(powers[0][i]+powers[7][i]+c*powers[39][i])%mod for i in range(3)]
    return P+N

p = [0,1,1,1,1,0]
assert rems(p,2) == [0]*6
# Jacobian via finite difference by 2, modulo 4 (exact Taylor linearization).
E = rems(p,4)
cols = [tuple(((a-b)%4)//2 for a,b in zip(rems([x+2*(j==i) for j,x in enumerate(p)],4),E)) for i in range(6)]
# The six-dimensional linear system is solved by an independently enumerated map.
lookup = {tuple(sum(x*c[i] for x,c in zip(bits,cols))%2 for i in range(6)):bits for bits in product(range(2),repeat=6)}
assert len(lookup) == 64
for k in range(1,h):
    bit = 1<<k
    E = rems(p,2*bit)
    assert all(x%bit == 0 for x in E)
    delta = lookup[tuple(x//bit for x in E)]
    p = [x+bit*y for x,y in zip(p,delta)]
assert rems(p,M) == [0]*6
u,v,w,a,b,c = p

def divmonic(A,B):
    A = [x%M for x in A]; m=len(B)-1; q=[0]*(len(A)-m)
    assert B[-1] == 1
    for k in range(len(A)-1,m-1,-1):
        q[k-m]=A[k]
        for j,y in enumerate(B): A[k-m+j]=(A[k-m+j]-q[k-m]*y)%M
    assert all(x == 0 for x in A)
    return q
R=[w,v,u,1]
P=[0]*41; P[0],P[39],P[40]=1,a,b
N=[0]*40; N[0],N[7],N[39]=1,1,c
Q=divmonic(P,R); H=divmonic(N,R)
assert len(Q)==d+1 and len(H)==d and Q[0]%2 and Q[-1]%2
q=[x*pow(Q[-1],-1,M)%M for x in Q]
assert q[-1]==1
# The monic integer polynomial q is fixed by the least nonnegative residues.
V=[]
for j in range(F+1):
    V.append(((N[j] if j<len(N) else 0)-(a*V[j-39] if j>=39 else 0)-(b*V[j-40] if j>=40 else 0))%M)
assert all(V[F-n]==0 for n in range(F+1) if S[n])
assert V[0]==V[7]==1
wseq=V[::-1]
assert all(sum(q[i]*wseq[n+i] for i in range(d+1))%M==0 for n in range(F-d+1))

# B=Z[y]/q(y), t=2y. Evaluation functional sends y^i to w_i mod M.
# Directly evaluate its t^n values using the quotient's coordinate recurrence.
powers=[]; r=[1]+[0]*(d-1)
for n in range(F+d+1):
    powers.append(r)
    z=sum(x*y for x,y in zip(r,wseq[:d]))%M
    assert z == ((pow(2,n,M)*wseq[n])%M if n<=F else 0)
    if n<=F and S[n]: assert z==0
    if n in PF: assert z==pow(2,n,M) and z!=0
    top=r[-1]
    r=[(-2*top*q[0])%M]+[(2*r[i-1]-2*top*q[i])%M for i in range(1,d)]
assert all(powers[n]==[0]*d for n in range(F+1,F+d+1))
print('PASS: cubic Hensel lift, 209 gaps, PF=[382,389], one dyadic functional; degree',d)
print('modulus bits',M.bit_length(),'q coefficient sum mod 2^16',sum(q)%65536)

# Materialize an explicit full-rank basis without a general HNF package.
# Retain the annihilator multiple of each nonunit pivot, so the residual
# generators span the entire coordinate kernel over Z/(2^h), not merely
# the result of field-like row reduction.
if '--matrix' in sys.argv:
    from fractions import Fraction
    orig=[powers[n] for n in range(F+1) if S[n]]
    generators=[x[:] for x in orig]
    basis=[]; exponents=[]
    def val(x): return (x & -x).bit_length()-1 if x else h
    for i in range(d):
        assert all(not any(x[:i]) for x in generators)
        idx=min(range(len(generators)),key=lambda j:val(generators[j][i])) if generators else None
        e=h if idx is None else val(generators[idx][i]); exponents.append(e)
        if e==h:
            y=[0]*d; y[i]=M; basis.append(y)
            continue
        y=generators.pop(idx); p2=1<<e
        unit=pow(y[i]//p2,-1,M)
        y=[x*unit%M for x in y]
        assert y[i]==p2
        basis.append(y)
        tmp=[]
        for x in generators:
            a=x[i]//p2
            z=[(b-a*c)%M for b,c in zip(x,y)]
            assert z[i]==0
            if any(z): tmp.append(z)
        z=[x*(M//p2)%M for x in y]
        assert z[i]==0
        if any(z): tmp.append(z)
        generators=tmp
    # Reduce each lower-triangular column by later columns (unimodular).
    for j in range(d):
        for i in range(j+1,d):
            a=basis[j][i]//basis[i][i]
            basis[j]=[b-a*c for b,c in zip(basis[j],basis[i])]
    def solve(x):
        ans=[]
        for i in range(d):
            ans.append((Fraction(x[i])-sum(basis[j][i]*ans[j] for j in range(i)))/basis[i][i])
        return ans
    assert all(all(x.denominator==1 for x in solve(v)) for v in orig)
    assert all(all(x.denominator==1 for x in solve([M*(i==j) for i in range(d)])) for j in range(d))
    assert all(sum(x*y for x,y in zip(b,wseq[:d]))%M==0 for b in basis)
    def mul_t(x):
        return [-2*x[-1]*q[0]]+[2*x[i-1]-2*x[-1]*q[i] for i in range(1,d)]
    A=[solve(mul_t(x)) for x in basis]
    assert all(x.denominator & (x.denominator-1)==0 for col in A for x in col)
    print('HNF basis diagonal 2-adic exponents:',exponents)
    print('Largest reduced entry denominator bits:',max(x.denominator.bit_length() for col in A for x in col))
    # Independently test t^n in the explicit lattice for each n through F.
    for n in range(F+1):
        assert all(x.denominator==1 for x in solve(powers[n]))==S[n]
    print('PASS: all 209 gaps directly excluded by the explicit triangular lattice')
    if '--write' in sys.argv:
        with open('single_prime29_matrix.txt','w') as f:
            for i in range(d):f.write(' '.join(str(A[j][i]) for j in range(d))+'\n')
