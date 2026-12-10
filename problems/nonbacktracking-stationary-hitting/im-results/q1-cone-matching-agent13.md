# Agent 13: finite arithmetic reduction and complete exclusions for matching-type irregular cones

2026-12-10, issue #4426. Author-level structural companion to Q1. New complete subclass exclusions, not separate original-problem counts. Independent mathematical/novelty review requested.

## 1. Statement

Suppose a noncomplete locally uniform cone has exactly two base-degree classes k<l, with k>=2, and the low-degree class induces a matching. By the local reciprocal equation of [A94](q1-cone-low-degree-agent94.md), the high-degree vertices must all have the same number b>=1 of low neighbors, and
```
low: 1 low neighbor, a=k-1 high neighbors;
high: b low neighbors, l-b high neighbors;
l=k+(k+1)b.
```
Indeed the two-class hub equation is a(l+1)+b(k+1)=kl-1, and the low matching fixes a=k-1. Thus the profile is equitable. For each fixed k,b the possible base orders belong to an explicitly computable finite set of divisors, independent of graph topology. The finite reduction and its stronger candidate tests below prove impossibility for:
* b=1, every 2<=k<=30 (degrees k and 2k+1); in particular the (3,7) and (4,9) profiles are completely excluded.
* (k,b)=(3,2),(3,3),(4,3),(6,3),(7,3),(8,3), giving further profiles (3,11),(3,15),(4,19),(6,27),(7,31),(8,35).

The k=2 cases are already subsumed by A94's no-two-degree-class theorem; this note provides an independent arithmetic reduction, not a novelty claim for them. The other parameter pairs are fully ruled out by the exact arithmetic below. No assertion is made for all k,b simultaneously.

## 2. Grounded precision and its matching limit

Let the class sizes be L*u and H*u, with L=lcm(2,b/gcd(k-1,b)), H=(k-1)L/b. If kL+lH is odd, double L,H. Let N=L+H, M=N+(kL+lH)/2, so the base size is Nu, cone edge count Mu, u a positive integer. Necessarily H*u>=l-b+1, the high internal degree plus one. Write
```
x=1/(k+1), y=1/(l+1), t=1/(Nu), h=1/(Mu),
c_L=(k+1)Nu/(kNu-k-1), c_H=(l+1)Nu/(lNu-l-1),
e=1/(1-2x), f=1/(1-2y), c=1/(1-x-y),
b_L=c_L+e+a*c, b_H=c_H+b*c+(l-b)*f.
```
Let R be the low-by-high 0/1 cross-incidence matrix; every row has a ones, every column b ones. Then the grounded precision has blocks
```
B=[L0  -cR; -cR^T H0],
L0=b_L I-e A_matching,
H0=b_H I-f A_high.
```
Every 2x2 low block has exact inverse entries
```
j_0=b_L/(b_L^2-e^2), j_1=e/(b_L^2-e^2).
```
All high-high edge entries of P=B^(-1) equal the prescribed
```
W=U(y,y)=(1-2t)(t-h/2)+(y-t)^2.
```

Let g=gcd(lN,l+1), A=lN/g, B0=(l+1)/g, C=(l+1)N/g, d=A*u-B0. Then c_H=C*u/d and gcd(A,B0)=1. Regard all rational functions as functions of d by substituting u=(d+B0)/A. The formal d=0 point has base size (l+1)/l. At this point
```
c_L^*=-(l+1)/b,
lambda_+=c_L^*+a*c=-(l+1)(k-1+b)/(b(k-1+kb)),
lambda_-=lambda_++2e.
```
These are the two matching-block eigenvalues. Neither vanishes: lambda_+ is visibly negative, and lambda_-=0 would give
```
(b+1)(k-1+b)(k-1)=2b(k-1+kb).
```
Reduction mod b+1 forces b+1|2, hence b=1, where the equation becomes k^2-3k+1=0, impossible for an integer k. Thus j_0,j_1 are regular at d=0 (j_1 nonzero). Moreover W at d=0 is
```
(l-1)(l-K-2)/((l+1)^2(K+2)), K=(kL+lH)/(L+H).
```
It is nonzero: l-K-2=b^2(k+1)/(b+k-1)-2; b=1 yields (1-k)/k<0, b>=2 yields positive value.

## 3. Uniform p-adic exclusion at a fixed order

For any prime p dividing d let v denote v_p, normalized v(p)=1. Write
```
z=v(c_H), q=min(v(b*c+(l-b)*f),v(f)),
j=min(v(j_0),v(j_1)), w=v(W), gamma=v(c).
```
If
```
z<q,
j+2gamma-z>0,
-2z+min(q,2gamma+j)>w,
```
then the profile is impossible. Here and in the script v(0)=+infinity.

Proof: H0=c_H I+Hrest has inverse with every entry of valuation >=-z and every off-diagonal entry of valuation >=q-2z, by the convergent geometric expansion after factoring out c_H. The low Schur complement S=L0-c^2 R H0^(-1) R^T differs from L0 by entries of valuation >=2gamma-z. As L0^(-1) has entries of valuation >=j, the second inequality implies S^(-1) has entries of valuation >=j (factor L0 and use geometric inverse). Consequently
```
P_HH=H0^(-1)+c^2 H0^(-1)R^T S^(-1)R H0^(-1)
```
has off-diagonal entries of valuation >=-2z+min(q,2gamma+j), which contradicts every high-high edge's prescribed W by the last inequality. A high-high edge exists since l-b=k(b+1)>0. No inverse expansion assumes anything about the high graph except the fixed degrees.

## 4. An explicit finite bound on d

The test above excludes all sufficiently high powers of any prime dividing d, and excludes all primes outside a finite, exactly computed support. Here are the details making the reduction exhaustive.

Write each rational function c_H,j_0,j_1,W as P(d)/Q(d) with rational polynomial coefficients. For a nonzero polynomial P=d^s(P_s+P_(s+1)d+...), if r=v_p(d)>=1 and
```
r >= 1+ floor((v(P_s)-v(P_(s+i)))/i)
```
for every nonzero higher coefficient, then v(P(d))=s*r+v(P_s), by strict minimality of the first term. Apply this to both numerator and denominator. Thus for r>=R_stab (the max of these thresholds and 1), the valuations of c_H,j_1,W equal respectively z0-r,j10,w0. The valuation of j_0 is at least j00, allowing a zero of j_0 at d=0. Put j*=min(j00,j10). The exclusion in Section 3 is guaranteed whenever r is at least
```
R_p=max(R_stab, z0-q+1, z0-2gamma-j*+1,
        z0+floor((w0-min(q,2gamma+j*))/2)+1).
```
All entries and floors are rational/integer arithmetic; the possible exponents in d are <=R_p-1. Outside the finite prime support of the nonzero rational coefficients and the constant conductances, all valuations of those coefficients are zero, R_stab=1, z0=q=gamma=j*=w0=0, hence R_p=1. Such a prime cannot divide d.

The script computes the support by exact integer factorization of polynomial numerators and denominators, and forms the explicit integer D=product p^(R_p-1). Every candidate must satisfy d|D, d>0, d+B0 divisible by A, and the size lower bound H*u>=l-b+1. Enumerating all divisors of D is a finite exhaustive arithmetic proof; the actual graph remains arbitrary. We then apply Section 3 at each surviving u using its exact valuations (stronger than the uniform stability bound).

## 5. Cross-star resonance gate for b=1

When b=1, the cross graph is a disjoint union of stars with one low center and a=k-1 high leaves. At a candidate u and p|d set v0 to the minimum valuation among b_L,b_H,e,f,c. If both v(e),v(f)>v0, the integral matrix p^(-v0)B modulo p consists of independent star blocks: low diagonal X, high diagonal Y, cross entry -Z, where X,Y,Z are reductions of the scaled b_L,b_H,c. Each star determinant is
```
Y^(a-1)(XY-a Z^2).
```
This follows by eliminating the high leaves when Y!=0, and hence by polynomial identity even when Y=0. If nonzero, B^(-1) has entries of valuation >=-v0. A prescribed W with valuation less than -v0 excludes the profile. This is a finite exact test, not a random graph experiment.

## 6. Exact solved parameter families

The companion [Python proof certificate](../sims/cone_matching13.py) implements the symbolic functions and the preceding complete divisor bounds, then the exact order gates. For b=1 and 2<=k<=30 the first bound leaves orders only at the following k (all other k in that interval have no divisors satisfying the order congruence and size):
```
k=4:  u=5,       cross-star gate p=7
k=6:  u=7,       valuation gate p=7
k=7:  u=255,     valuation gate p=71
k=8:  u=45,      valuation gate p=97
k=9:  u=6,10,    valuation p=2, cross-star p=17
k=12: u=52,2014, valuation p=11,241
k=13: u=14,      valuation p=7
k=14: u=5,       valuation p=13
```
All are excluded. For example (k,b)=(3,1) gives N=6, d=21u-4, D=120; no positive divisor produces an integer u>=2. For (4,1), d=36u-5 and the sole candidate u=5 has c_H=8/7,c=10/7. Modulo 7, 7B has star blocks with X=2,Y=4,Z=3 and a=3, invertible since X*Y-aZ^2=2 modulo 7. But W=1681/62400 is a 7-unit, contradiction. For (9,1), u=10 similarly has c_H=18/17,c=20/17, and the 17-scaled star is invertible.

The same algorithm gives no surviving orders for (k,b)=(3,2),(3,3),(4,3),(6,3),(7,3),(8,3). Some higher-b pairs still have finite candidate orders; the finite reduction alone is not a full exclusion for those pairs. The D<=7 profile enumeration from A94's exact local reciprocal procedure leaves (3,5), a three-class mean-four case, (3,7), and (5,7); this theorem removes the (3,7) case entirely. The full irregular-cone conjecture and the remaining (3,5) profile are still open.

## Reproducibility

The code uses SymPy for exact rational symbolic expressions and integer factorization and Python Fraction for valuations. It computes the bound, all divisor candidates, and explicit gate primes. It contains assertions for the stated solved ranges. The graph-to-rational and p-adic inverse arguments are written above, not fully Lean-formalized. No statistical evidence is substituted for the proof.
