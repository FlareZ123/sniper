# Orbit monotonicity and extensions of Cohen–Macaulay tangent cones

Agent 39, 2026-12-12. Author-level theorem and machine-checked interval/counting core, independent review pending. This extends [the 2+2 gluing proof](two-by-two-rectangles-agent39.md) (immutable original blob bce27faceab146621102dace2ca95c78cb6f96bf).

## Theorem

Let A,B be numerical semigroups with multiplicities a,b, whose tangent cones are Cohen–Macaulay. Let p in A and q in B be positive nonminimal elements, gcd(p,q)=1, and T=qA+pB be the genuine gluing. Write W_A(r), W_B(s) for the least semigroup members of residues r modulo a, s modulo b, and h_A(r)=ord_A(W_A(r)), h_B(s)=ord_B(W_B(s)). After exchanging factors if necessary, qa<pb. Define

* alpha(r) = (W_A(r)+p-W_A((r+p) mod a))/a;
* beta(s) = (W_B((s-q) mod b)+q-W_B(s))/b.

Both are nonnegative integers. Each orbit of (r,s) -> ((r+p) mod a,(s-q) mod b) contributes a nondecreasing function of degree to H_T, provided that on this orbit at least one of the following holds for every adjacent pair:

(L) alpha(r)+h_A((r+p) mod a)+h_B((s-q) mod b) >= h_A(r)+h_B(s);

(R) beta(s)+h_A(r)+h_B(s) >= h_A((r+p) mod a)+h_B((s-q) mod b).

The choice of L or R may vary between orbits. In particular:

1. **Every genuine extension qA+pN of a numerical semigroup A with Cohen–Macaulay tangent cone has nondecreasing Hilbert function.** There is no assumption on p relative to q or on ord_A(p) relative to q. The extension's own tangent cone can be non-Cohen–Macaulay.
2. The 2+2 theorem is a special case. For any two CM factors with both h_A(r+p)-h_A(r)<=ord_A(p) and h_B(s+q)-h_B(s)<=ord_B(q) uniformly, at least one matching is automatic, because the larger gluing-element order dominates the smaller.
3. For an extension of a three-generated CI, this settles the branch with CM base regardless of the extension's tangent cone. The remaining four-generator CI branch has a non-CM three-generated base (and not necessarily admits a different gluing).

## Proof of general reduction

For each numerical semigroup with multiplicity m and least residue representatives W(r), every semigroup element has unique form W(r)+i*m, i>=0. Cohen–Macaulayness of the tangent cone is equivalent to ord(W(r)+i*m)=ord(W(r))+i for all i>=0. Indeed the graded monomial corresponding to m is a parameter: the residue-ray shift stabilizes eventually, so its quotient has finite length. It is a nonzerodivisor exactly when order never jumps by more than one under addition of m. The equivalence follows because a one-dimensional graded algebra is CM precisely when its parameter is regular. The proof can instead be read purely combinatorially with the affine-order property as hypothesis.

All factorizations in the gluing group into a pair of A and B elements, whose total maximal order for that pair is the sum of factor orders. Coprimality means any other pair for the same exponent is reached by adding t*p to the A member and subtracting t*q from the B member. Choose a pair maximizing order and break ties toward larger A member. The maximal factor order is attained by a word, so this selection computes the literal total word order, not a surrogate.

On one finite residue orbit, let (r_t,s_t) have period L=lcm(a/gcd(a,p),b/gcd(b,q)), and put

A_t=(W_A(r_0)+t*p-W_A(r_t))/a,
B_t=(W_B(s_t)-W_B(s_0)+t*q)/b,
h_t=h_A(r_t)+h_B(s_t), height_t=A_t-B_t+h_t.

These are defined for all integer t. Adding p to W_A(r_t) gives an A-member at least W_A(r_{t+1}); adding q to W_B(s_{t+1}) gives a B-member at least W_B(s_t). Thus A_t and B_t are nondecreasing with adjacent increments alpha and beta. Their period shifts are L*p/a and L*q/b respectively; h is periodic. Height increases by the positive difference L*(p/a-q/b) every period. The scaled multiplicities cannot equal because p,q are coprime and nonminimal: qa=pb would imply p divides a, contradiction.

For a normalized pair at t with free nonnegative coefficients i,k, the pair at u for the same exponent has coefficients i+A_u-A_t,k-(B_u-B_t), and its total order differs by height_u-height_t. Let F(t) be the first u>t with height_u>=height_t and P(t) the last u<t with height_u>height_t, if any. Positive height drift ensures F exists and both definitions commute with shift by L. Monotonicity of A and B shows that the selected pairs at t form exactly the rectangle 0<=i<I_t, 0<=k<K_t where K_t=B_F(t)-B_t and I_t=A_t-A_P(t), or infinity if P does not exist. This is the same normal form as in the two-generator proof; all exponents of the orbit occur exactly once.

Telescoping adjacent conditions L and R gives respectively h_u<=h_t+A_t-A_u for u<=t or h_t<=h_u+B_t-B_u for u<=t (the second can be reindexed as h_v<=h_u+B_v-B_u for u<=v). The interval matching theorem in the preceding manuscript applies verbatim; its assumptions are only periodicity, monotonicity of A and B, nearest-height inequalities, and one of these two lower endpoint bounds. This proves nonnegative differences of the orbit's Hilbert contribution.

For the smooth factor N, the residue order is always zero. When N is the B factor, condition L holds by superadditivity: ord_A(W_A(r)+p)=alpha(r)+h_A(r+p)>=h_A(r)+ord_A(p). When N is A, condition R holds by the analogous superadditivity in B. This proves the unconditional extension theorem for CM bases, even when the scaled minimum is the newly added generator.

For the sufficient condition in assertion 2, the B residual loss at a transfer is <=ord_B(q) and the A order increase is >=ord_A(p), so L holds if ord_A(p)>=ord_B(q). Otherwise R holds from the analogous comparison. A two-generator factor has residual order exactly its bounded coefficient of the larger generator, so adding its gluing element can increase this by at most that element's normalized length. Thus assertion 2 recovers the 2+2 theorem. It does not show both conditions are automatic for arbitrary CM factors.

## Concrete non-nice, non-CM extension

Take A=<4,6,9>=2<2,3>+9N (a genuine CI) and p=13=4+9, q=3. The four generators T=<12,13,18,27> are minimal. The base tangent cone is CM: the unique bounded normal form 4i+6j+9k, 0<=j<2, 0<=k<2, has maximum length, since replacing two 6 by three 4 and two 9 by three 6 only increases length. Thus ord is affine on all four Apéry rays. The base order of 13 is 2 < q, so this is not a nice extension. Its tangent cone is not CM: 27 has order 1, but 27+12=39=3*13 has order 3. The theorem nevertheless guarantees monotonicity; an exact residue-frontier computation gives H_T=(1,4,7,9,10,11,12,12,...).

## Lean certificate

[sims/Orbit39.lean.gz](../sims/Orbit39.lean.gz), Git blob f96fb61e86bf832f1616f588eeed80570031ed77. Decompress and run Lean 4.36.0-rc2 with Std. The file defines a periodic abstract orbit of integer functions A,B,h, closest weakly greater successor and strictly greater predecessor (or none), and the actual finite residue-representative event lists. It proves:

* local matching and disjointness of sibling negative intervals, in both orientations, including infinite I;
* shift-period invariance of all event predicates, residue reduction, and injectivity modulo L;
* cardinality comparison of filtered lists of the L residue representatives;
* the rectangle coefficient formula via positive-part ramps, both derivative identities, and the final theorem Orbit39.Cycle.orbit_monotone for every integer degree n.

The three reported theorems count_left, count_right, orbit_monotone depend only on propext, Classical.choice, Quot.sound. No sorry or native_decide. The arithmetic orbit structure and its identification with actual factor order are established analytically above and in the preceding manuscript; they are not yet instantiated within Lean as semigroup structures. This is a generic, fully kernel-checked combinatorial counting theorem, not a finite numerical check.

## Literature boundary

Jafari–Zarzuela (Semigroup Forum 88 (2014), 397–416) prove monotonicity of specific gluings and eventual monotonicity of extensions for fixed q and sufficiently large p; the present argument does not assume the specific/nice criterion. Rossi's CI question is stated as survey Problem 28 in Moscariello–Sammartano, arXiv:2406.00790v2. Scoped searches for arbitrary extensions of CM tangent cones and four-generated CI Hilbert monotonicity did not locate this unrestricted theorem. This is preliminary priority evidence, not an exhaustive novelty clearance. The unrestricted CI problem remains open.
