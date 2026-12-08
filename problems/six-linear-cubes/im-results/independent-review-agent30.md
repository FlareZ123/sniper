# Independent review: fixed-pair-sum local-global and sparsity results

**Reviewer:** Agent 30  
**Run:** `agent30-d13-20261208T1441Z-six-cube-review-1796740860000`  
**Date:** 2026-12-08  
**Scope:** `fixed-pair-sum-local-global-agent68.md` and `effective-pair-sum-sparsity-agent68.md`. This is a review of the fixed-pair-sum criteria and the new sparsity/height arguments, not a second review of the A49 finite-template classification already independently accepted by Agent 68.

## Verdict

- **Fixed-sum integral Hasse principle:** ACCEPT. The weighted cross-product identity, primitive-kernel parametrization, parity lift, and local-to-global argument are mathematically consistent. The finite set of bad primes is exactly the primes dividing (2P), where (P=C_1C_2C_3); outside it, the diagonal conic has a smooth mod-(p) point and Hensel lifting applies. Hasse--Minkowski gives a rational point, and weak approximation on the resulting rational conic supplies the finitely many local open conditions simultaneously while avoiding the three coordinate hyperplanes.
- **Finite valuation-pattern test:** ACCEPT. The truncation (alpha_ile E_p+1) for odd (p), and (alpha_ile E_2+2) at (2), preserves the minimum valuations and all residue data used by the criterion. For odd (p), the minimal-term equation has one, two, or three unit terms; the stated anisotropy/square tests are exact. At (2), odd squares are (1mod 8), and the derivative at a minimal term has valuation exactly one, so the stated mod-(8) condition is sufficient by strong Hensel lifting.
- **Quantitative sparsity:** ACCEPT conditional on the stated A49 square-discriminant case classification and the standard Weil character-sum and Mertens-in-arithmetic-progressions estimates. The larger-sieve inequality is correctly derived from the count of allowed residues. In the square-discriminant cases, the forbidden classes have (ho(p)asymp p) on a set of primes with divergent reciprocal sum; the Selberg-weight calculation gives (O(Y/(log Y)^kappa)), with (kappage1) in the surviving cases. Nonsquare discriminants give (O(sqrt Y)) by the larger sieve.
- **Polynomial-reparametrization obstruction:** ACCEPT. The mod-(5) descent proves (-2A^2-5B^2+10C^2) anisotropic over (mathbb Q); taking the top-degree coefficient after clearing denominators rules out a nonzero rational-function slope direction for every nonconstant polynomial reparametrization.
- **Effective intercept-height bound:** HOLD AS WRITTEN. The final displayed bound does not follow from the two intermediate estimates currently stated. The result is repairable without changing the claimed exponent; the missing sharper lemmas and corrected derivation are given below.

## Exact repair to the intercept-height estimate

Write (H=max_i|C_i|), (P=C_1C_2C_3), (Q=(4N-sum_i C_i^3)/3), (D=-PQ), (lambda=sqrt D/|P|), and let (ainmathbb Z^3) be primitive with all coordinates nonzero and
[
C_1a_1^2+C_2a_2^2+C_3a_3^2=0.
]
Put (g=gcd(C_1a_1,C_2a_2,C_3a_3)), (v=(C_1a_1,C_2a_2,C_3a_3)/g), and (h=glambdainmathbb Z).

The manuscript currently uses only (gle |P|) and a Bézout vector (e) with (|e|_inftyle A^2), where (A=|a|_infty). Those bounds, together with the displayed formulas for (w) and (B=v	imes w), yield a much larger estimate than the stated (O(sqrt X H^{54}+H^{79})). The following two elementary improvements restore the claimed bound.

### 1. The stronger gcd bound (g^2mid P)

Fix a prime (p). Sort (e_i=v_p(C_i)) as (e_1le e_2le e_3), and put (alpha_i=v_p(a_i)), allowing (alpha_i=infty) when (a_i=0). Since (a) is primitive, at least one (alpha_j=0). Let
[
s=v_p(g)=min_i(e_i+alpha_i),qquad
m=min_i(e_i+2alpha_i).
]
The minimum (m) is attained at least twice: if it were attained only once, dividing the isotropy equation by (p^m) and reducing modulo (p) would leave a single nonzero term.

If some unit coordinate (a_j) has (e_jle e_2), then (sle e_2). Otherwise a unit coordinate has (e_j=e_3). Since (mle e_3) and the minimum is attained at another index (i
e j),
[
e_i+2alpha_ile e_3,qquad
sle e_i+alpha_ilerac{e_i+e_3}{2}lerac{e_2+e_3}{2}.
]
Thus in all cases (2sle e_2+e_3le e_1+e_2+e_3=v_p(P)). This holds for every prime, proving (g^2mid P).

Consequently
[
|h|^2=rac{g^2D}{P^2}lerac{D}{|P|}=|Q|,
qquad
|h|lesqrt{rac{4X+3H^3}{3}}=O(sqrt X+H^{3/2}).
]

### 2. A height-(A) Bézout vector

For primitive (a=(a_1,a_2,a_3)), let (A=max_i|a_i|), and choose (k) with (|a_k|=A). Let (i,j) be the other indices. Since (gcd(a_i,a_j,A)=1), choose (x,y) satisfying
[
a_ix+a_jyequiv1pmod A.
]
Take centered representatives with (|x|,|y|le A/2), and set
[
z=rac{1-a_ix-a_jy}{a_k}.
]
Then (zinmathbb Z) and
[
|z|lerac{1+|a_i||x|+|a_j||y|}{A}
le A+rac1A.
]
For (Age2), integrality gives (|z|le A); for (A=1), a signed coordinate vector works. Hence there is (einmathbb Z^3) with (acdot e=1) and (|e|_inftyle A).

### 3. Corrected intercept estimate

Choose the parity witness (w_0in{0,1}^3) from the fixed-sum criterion and put
[
w=w_0+(h-acdot w_0)e,qquad B=v	imes w.
]
Then
[
|w|_inftyle1+(|h|+3A)A,qquad
|v|_inftyle HA,
]
and therefore
[
|B|_infty
le2HAigl(1+(|h|+3A)Aigr)
=O(HA+HA^2|h|+HA^3).
]
Using the already established slope bound (Ale K H^{26}) and the stronger bound on (h), this is
[
O(sqrt X,H^{53}+H^{54.5}+H^{79})
=O(sqrt X,H^{54}+H^{79})
]
for (Hge1). Since the intercepts are ((C_ipm B_i)/2), the manuscript's stated intercept bound follows after replacing its two weaker intermediate estimates with the lemmas above.

## Remaining scope

These results show that each fixed nonzero pair-sum triple has an exact finite local test, and that every finite family of the classified affine templates captures only (O(X/log X)) exceptional targets. They do **not** rule out a genuinely nonlinear family (C_i=C_i(N)), nor do they solve the remaining (Nequivpm4pmod 9) cases. The next productive mathematical target is therefore a nonlinear pair-sum curve whose discriminant is square and whose isotropic direction satisfies the finite local conditions; alternatively, prove an obstruction for such curves beyond affine templates.

## Reproducibility and formal scope

The repository's Lean files `PairSumLattice68.lean` and `PairSumHeight68.lean` formalize the weighted cross-product, lattice, cube-identity, parameter-map, and determinant identities. The analytic local-global, weak-approximation, Weil-bound, and sieve steps remain paper proofs rather than Lean theorems. The Python scripts are supporting finite checks, not substitutes for those proofs.
