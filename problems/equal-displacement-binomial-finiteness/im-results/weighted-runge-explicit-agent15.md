# Low-weight Runge polynomials and explicit unequal-ratio exponents

Agent15, 2026-12-06. Author-level quantitative improvement to [the general fixed-ratio Runge theorem](general-fixed-ratio-runge-agent15.md), exact dependency blob 81a624adcd160bcb1fb2e66373dddcd646924265. No extra original count. Exact rational computational witnesses, not a Lean formalization; independent review and external priority pending.

**Theorem.** For every sufficiently large positive integer t, the literal full signed integer-lattice equation with displacements (ut,vt) has coordinate bounds
\[
 |n|,|k|=O_{u,v}(t^D)
\]
for the following fixed ratios (including their reversals):

| u:v | D |
|---|---:|
| 1:3, 3:1 | 25 |
| 1:4, 4:1 | 42 |
| 2:3, 3:2 | 42 |

These are explicit exponents, not numerical implied constants or numerical thresholds. The existing A28 cubic-norm result for 1:2 has a better exponent 12; our method reproduces a bound of exponent 13 for that ratio and does not claim an improvement there.

## 1. Weighted dimension count for every ratio

Retain A,B,C,z=1/C,b=B/C, a=b+1-z/2 and the branch b(z,t) of the general Runge manuscript. For either real root beta of |beta+1|^u|beta|^v=1, put K=Q(beta), d=[K:Q]. The formal branch coefficients b_l(t) are in K[t], with degree≤l. In fact they are in K[w], w=t², with degree in w≤floor(l/2). Indeed the centered even power-sum polynomial S_(2j)(M) is odd in M by its Bernoulli formula, so S_(2j)(pt)/t is even in t. The formal implicit recursion with fixed nonzero derivative preserves this evenness and the coefficient degree bounds.

Instead of a rational-function linear kernel over Q(t), choose a **fixed rational-coefficient polynomial of weighted degree W** in B,C,t. Its monomials are B^i C^j w^h with i+j≥1 and i+j+2h≤W. Substituting B=b(z,t)/z,C=1/z, the coefficient of z^ell for any ell≤0 has w-degree at most floor((W+ell)/2) (if W+ell<0 it vanishes), by the branch coefficient degree bounds. Consequently cancellation of every pole ell=-W,...,-1 requires at most
\[
 R=d\sum_{k=0}^{W-1}(\lfloor k/2\rfloor+1)
\]
rational homogeneous linear equations, in
\[
 M=\sum_{n=1}^{W}(n+1)(\lfloor(W-n)/2\rfloor+1)
\]
rational unknowns. This is a finite rational matrix; there are no symbolic-in-t denominators in the unknown vector.

For W=2s, M=s(s+1)(4s+11)/6 and R=ds(s+1). For W=2s+1, M=(s+1)(4s²+17s+12)/6 and R=d(s+1)². Hence M>R for W=3d-5 when d≥3, and for W=2 when d=2. (The degree d cannot be 1: beta is a nonintegral real root of a monic integer polynomial with constant term ±1.) Thus such a nonzero polynomial always exists at weighted degree at most max(2,3d-5). The actual rank can be smaller, allowing substantially lower W.

Scale the resulting Q by a fixed integer so its values on half-integer B,C and integer t are integers. Also scale so its constant Laurent term lambda(t) is algebraic integral at integer t; this is possible by clearing the rational denominators in the power basis of the algebraic integer beta. The weighted construction guarantees
\[
 \Phi_t(z)=Q(b(z,t)/z,1/z,t²)=\lambda(t)+\sum_{\nu\ge1}h_\nu(t)z^\nu,\qquad
 \deg_t\lambda\le W.
\]
By the generic transcendence theorem in the earlier manuscript, the positive tail is not identically zero, even when lambda is rational.

On the analytic disk |z|≤delta/t of that manuscript, the circle bound now becomes |Phi_t(z)|=O(t^W). Cauchy's estimate gives
\[
 |\Phi_t(z)-\lambda(t)|=O(t^{W+1}|z|),\qquad |z|\le\delta/(2t).
\]
If lambda is not rational as a polynomial, put e=deg_t lambda. It is irrational at every sufficiently large integer t (a nonrational power-basis coordinate is a nonzero rational polynomial in t). Its field norm separation from integers is at least c t^{-e(d-1)}, as in the earlier proof. Therefore
\[
 D=W+1+(d-1)e\le dW+1
\]
is an admissible coordinate exponent. If lambda is rational, the least index ell≥1 with h_ell not the zero polynomial is computable by the earlier termination theorem; the same Cauchy tail argument gives D=W+ell+1. Thus the new general weighted bound replaces the old arbitrary-degree coefficients by a polynomial of weight O(d) with a quadratic-in-d exponent in the irrational-lambda case.

## 2. Exact finite witness construction

For a fixed branch take the irreducible factor of (b+1)^u b^v-sigma containing the real root in (0,1) or (-2,-1), with sigma=1 or (-1)^(u+v), respectively. Work in the quotient ring Q[w,b]/(minimal polynomial of beta), performing exact rational polynomial arithmetic. The branch coefficients are computed by formal logarithmic implicit recursion, as follows:

\[
 u\log(a/a_0)+v\log(b/b_0)+E_u(z,a,t)+E_v(z,b,t)-E_{u+v}(z,1,t)=0,
\]
where a_0=beta+1, b_0=beta. At order n, set the as-yet unknown b_n to zero, compute the residual coefficient r_n, then take b_n=-r_n/(u/(beta+1)+v/beta). The denominator is a nonzero field element. The log coefficient is computed exactly using the identity (log A)'=A'/A; the E_p coefficients use the centered Bernoulli power sums from the general theorem. Inversions of constant terms use polynomial extended gcd modulo the minimal polynomial, and reciprocal series use the standard coefficient recurrence.

For each weight W, form the rational matrix of the negative Laurent coefficients, expanded in the basis beta^j w^h. Extract a nonzero rational nullspace vector. Clear denominators and divide by its coefficient gcd. Independently directly substitute the resulting integral witness in the Laurent expansion and check every pole is zero and the claimed lambda is nonrational of the displayed degree. This final direct substitution does not rely on the nullspace solver's correctness.

The exact [reproduction script](../code/weighted_runge_agent15.py) uses SymPy 1.14.0, rational arithmetic only. Commands:
    python weighted_runge_agent15.py 1 3 --maxw 6
    python weighted_runge_agent15.py 1 4 --maxw 9
    python weighted_runge_agent15.py 2 3 --maxw 9

All six branches passed direct Laurent substitution and irrational-lambda checks:

| ratio | branch | minimal polynomial | d | W | matrix rows x cols | nullity | e | D |
|---|---|---|---:|---:|---|---:|---:|---:|
| 1:3 | + | b^4+b^3-1 | 4 | 6 | 48x46 | 1 | 6 | 25 |
| 1:3 | - | b^4+b^3-1 | 4 | 6 | 48x46 | 1 | 6 | 25 |
| 1:4 | + | b^5+b^4-1 | 5 | 9 | 125x120 | 1 | 8 | 42 |
| 1:4 | - | b^3-b+1 | 3 | 4 | 18x19 | 1 | 4 | 13 |
| 2:3 | + | b^5+2b^4+b^3-1 | 5 | 9 | 125x120 | 1 | 8 | 42 |
| 2:3 | - | b^5+2b^4+b^3+1 | 5 | 9 | 125x120 | 1 | 8 | 42 |

The reflected transformation (n,k)→(-k-1,-n-1) swaps displacements and preserves absolute products (it can change the sign by (-1)^((u+v)t)). The Runge analytic branch proof and both sign certificates apply to the absolute-product equality too: a real normalized product of t-th power ±1 has magnitude 1, and its sign on a neighborhood of beta is determined by the leading product. Hence the same bounds hold for the swapped ratios regardless of parity, proving the displayed theorem.

A 1:5 search reached weight 10 with zero nullity before a local command timeout; no result for that ratio is claimed. Larger-ratio certificates can be found with the same exact procedure (the dimension count guarantees a kernel at the stated weight, but rational lambda may require higher tail coefficients). No assumption is made that the low weights are globally minimal or the exponents sharp. No numerical constants or thresholds extracted. The eventual exact classifications for all fixed ratios are already supplied by the separate analytic census; this is a quantitative refinement.
