#!/usr/bin/env python3
"""Exact rational certificate for a regular above-uniform 4-pattern density.

No numerical search, floating-point arithmetic, or third-party dependency is
required for the certificate. The search supplied the fixed rational center;
this program independently verifies a contraction about that center.

The mathematical use of the certificate is in
im-results/thirteen-exact-four-coordinates-agent112.md.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from math import factorial, prod

D = 7
CENTER_DEN = 10**12
BASIS_DEN = 98
DEN = BASIS_DEN * CENTER_DEN
IJ = [(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),
      (1,1),(1,2),(1,3),(1,4),(2,2),(2,3)]
CENTER = [-497019201460,175660557188,-89488395336,135187780271,
          -130617229075,-111513962132,-423336461445,334771283264,
          -239212215591,164957382077,-3664584351,56274529203]
ACTIVE = [1,3,0,7,4,5,2]  # zero-based
REPRESENTATIVES = ["2341","2413","2431","3412","3421","4231","4321"]
TARGET = Q(253,6000)
RADIUS = Q(1,10**9)

def inv(p):
    return tuple(p.index(i) for i in range(len(p)))

def rc(p):
    return tuple(len(p)-1-x for x in reversed(p))

def orbit(p):
    return {p, inv(p), rc(p), inv(rc(p))}

def parse(p):
    return tuple(int(c)-1 for c in p)

def indecomp(p):
    return all(set(p[:j]) != set(range(j)) for j in range(1,len(p)))

def make_basis():
    U = [[D*int(a==b)-1 for b in range(D)] for a in range(D)]
    out = []
    for i,j in IJ:
        M = [[int((a,b)==(i,j) or (a,b)==(j,i)) for b in range(D)]
             for a in range(D)]
        S = [[M[a][b]+M[D-1-a][D-1-b] for b in range(D)]
             for a in range(D)]
        C = [[sum(U[a][c]*S[c][d]*U[d][b]
                  for c in range(D) for d in range(D))
              for b in range(D)] for a in range(D)]
        assert all(sum(row)==0 for row in C)
        assert all(sum(C[a][b] for a in range(D))==0 for b in range(D))
        assert all(C[a][b]==C[b][a]==C[D-1-a][D-1-b]
                   for a in range(D) for b in range(D))
        out.append([x for row in C for x in row])
    return out

def inverse_exact(A):
    n = len(A)
    z = [list(row)+[Q(i==j) for j in range(n)] for i,row in enumerate(A)]
    for j in range(n):
        k = next(k for k in range(j,n) if z[k][j])
        z[j],z[k] = z[k],z[j]
        p = z[j][j]
        z[j] = [v/p for v in z[j]]
        for k in range(n):
            if k != j:
                p = z[k][j]
                if p:
                    z[k] = [v-p*w for v,w in zip(z[k],z[j])]
    B = [row[n:] for row in z]
    assert all(sum(B[i][k]*A[k][j] for k in range(n))==int(i==j)
               for i in range(n) for j in range(n))
    return B

def probabilities_and_jacobian(B):
    rho = [DEN+sum(c*b[z] for c,b in zip(CENTER,B))
           for z in range(D*D)]
    assert min(rho)>Q(3,4)*DEN
    assert max(rho)<Q(5,4)*DEN
    assert all(abs(v)<=BASIS_DEN for b in B for v in b)
    # A displacement of RADIUS in each of 7 active variables changes
    # every cell density by at most 7*RADIUS.
    assert Q(3,4)-7*RADIUS>0
    assert Q(5,4)+7*RADIUS<2
    seqs = list(combinations_with_replacement(range(D),4))
    mult = [24//prod(factorial(k) for k in Counter(a).values())
            for a in seqs]
    vals, jac = [], []
    base = 24*D**8
    for p in map(parse,REPRESENTATIVES):
        s = 0
        g = [0]*(D*D)
        for r,wr in zip(seqs,mult):
            for c,wc in zip(seqs,mult):
                z = [D*r[i]+c[p[i]] for i in range(4)]
                a,b,e,f = [rho[k] for k in z]
                w = wr*wc
                s += w*a*b*e*f
                g[z[0]] += w*b*e*f
                g[z[1]] += w*a*e*f
                g[z[2]] += w*a*b*f
                g[z[3]] += w*a*b*e
        vals.append(Q(s,base*DEN**4))
        jac.append([Q(sum(g[z]*B[j][z] for z in range(D*D)),
                      base*DEN**3*BASIS_DEN)
                    for j in ACTIVE])
    return vals,jac

def main():
    from itertools import permutations
    orbits = [orbit(parse(s)) for s in REPRESENTATIVES]
    all_indec = {p for p in permutations(range(4)) if indecomp(p)}
    assert len(all_indec)==13
    assert set.union(*orbits)==all_indec
    assert sum(map(len,orbits))==13
    assert TARGET>Q(1,24)
    B = make_basis()
    vals,jac = probabilities_and_jacobian(B)
    A = inverse_exact(jac)
    err = [v-TARGET for v in vals]
    eta = max(abs(sum(a*e for a,e in zip(row,err))) for row in A)
    norm = max(sum(abs(a) for a in row) for row in A)
    # The second derivative entry bound is
    # 12*(1)^2*(2)^2*(1/24)=2 on the whole active-variable cube.
    # With 7 variables, ||DF(x)-DF(x0)||_inf <= 98*RADIUS.
    assert norm < 200000
    assert eta < Q(1,10**12)
    assert norm*98*RADIUS < Q(1,2)
    assert eta + norm*98*RADIUS*RADIUS < RADIUS
    # All certificate inequalities above are exact rational comparisons.
    print("PASS: thirteen patterns / seven symmetry orbits")
    print("PASS: positive doubly stochastic symmetric density on radius-1e-9 cube")
    print("PASS: exact 7x7 Jacobian inverse norm < 200000")
    print("PASS: exact center Newton displacement < 1e-12")
    print("PASS: contraction Lipschitz bound < 1/2 and self-map")
    print("Certified target probability = 253/6000 > 1/24")

if __name__ == "__main__":
    main()
