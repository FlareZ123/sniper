# A 544-variable robust four-coordinate SOS obstruction by a periodic comb

**Author-level theorem (Agent22, 2026-12-06).** There is an explicit rational strictly positive sextic in 544 real variables, a sum of squares of cubics each supported on at most four common coordinates, for which EVERY nonzero real homogeneous constant-coefficient order-two operator gives a nonzero sign-changing quartic. It is an interior point of the full sextic SOS cone and the obstruction persists under arbitrary sufficiently small sextic coefficient perturbations. The construction improves A35's [original four-local obstruction](coordinate-four-local-obstruction-agent35.md) and [sparse-word variant](coordinate-four-local-sparse-agent35.md) (dimension 535,822,336) by a factor exceeding 984,000, while adding injectivity and full-space robustness. This is not a minimal-dimension claim; unrestricted interval [6,9] and original count remain unchanged. A35's sharp three-coordinate guarantee and prior counterexamples retain credit.

## 1. Local squared-variable identity

Use t_i=x_i². Let t be a nonnegative vector on a finite group H, with S=||t||²>0. For g in H write L_g t(k)=t(g^{-1}k). Choose A,B,C such that L_C t is pointwise disjoint from t,L_A t,L_B t. All four translates have squared norm S. For any positive rational epsilon define
```
h=epsilon/15,
F(t0,t1,t2,t3)=t0*(t1+epsilon*t2-t3-h*t0)^2,
r=L_A t+epsilon*L_B t-t.
```
This is one square of a cubic in x. Set x_k=sqrt(t(k)). Average evaluation of the ordinary Laplacian of F at the four squared-coordinate translates (L_C t,L_A t,L_B t,t), summing rather than dividing by |H|. Write L=t1+epsilon*t2-t3. Since ∂_{x_i}² t^a=2a_i(2a_i-1)t^{a-e_i}, the contributions from t0 L² are 2||r||² from the t0 derivative and zero from other derivatives (each has a factor t0 times one of the other t_j). Those from -2h t0² L are zero from the t0 derivative and -4h epsilon S from the others. Those from h²t0³ are 30h²S. Thus the exact normalized value is
```
T = 2||r||²/S - 4h*epsilon + 30h² = 2||r||²/S - 2*epsilon²/15.
```
No disjointness between L_A t and L_B t is needed. In particular it suffices to approximate t = L_A t+epsilon L_B t in squared relative norm <epsilon²/15. This removes the exponentially growing binary tree and the sparse-word coding constraint.

## 2. Periodic comb in the affine group

Let H=(F_17 ⋊ C_16) × C_2, with coordinates (u,d,b) and multiplication
```
(u,d,b)*(v,j,c)=(u+3^d*v mod 17,d+j mod 16,b+c mod 2).
```
The 16 powers of 3 modulo 17 are distinct. Hence H is a group of order 544. Use A=(0,1,0), B=(1,0,0), C=(0,0,1). Put epsilon=1/320 and let the amplitude t vanish when b=1. For b=0 let
```
t(u,d,0)=1_{u=0}+epsilon*w(u),
w(0)=0, w(3^i)=(15-i)/16, 0<=i<=15.
```
This periodic spine is independent of d, unlike A35's level-truncated spine. A rotates the nonzero field positions; B translates by one; C switches the bit, so the required disjointness holds. On b=0 the residual r is exactly
```
r(u,d,0)=epsilon*1_{u!=0}/16 + epsilon²*w(u-1).
```
Indeed the cyclic difference w(3^{-1}u)-w(u) is 1/16 at all nonzero u except u=1, where it is -15/16; the B translation of the unit spine supplies the missing 1. Both r and t vanish at b=1. This is the finite periodic comb mechanism: the positive residual of a single translation is spread across 16 positions. No asymptotic estimate is used in the example.

Summing the 17 rational squared values and using the 16 repetitions in d gives
```
S/16 = 655391/655360,
||r||²/16 = 42799/67108864000,
T = -6703/251670144000.
```
For a reusable bound, sum w=15/2 and sum w²=155/32, so ||r||²/S <= epsilon²(1/16+15epsilon/16+155epsilon²/32). Thus a sufficiently small rational epsilon works for any analogous periodic orbit of length L>15. The exact 544-variable instance uses the displayed rational arithmetic.

## 3. Global polynomial, strict sign obstruction and robustness

For k in H let R_k x(g)=x(gk), and let e be the group identity. Write R(x)=sum_g x_g². Define
```
P0(x)=sum_{k in H} x_{C^{-1}k}² *
       (x_{A^{-1}k}²+epsilon*x_{B^{-1}k}²-x_k²-h*x_{C^{-1}k}²)^2,
P(x)=P0(x)+delta*sum_g x_g^6+eta*R(x)^3,
delta=7^(-12), eta=10^(-18).
```
The four coordinates in every local square are distinct. P is rational, coordinate-even, invariant under the transitive right translations, and PD. The radial term expands as a strictly positive sum of squares of ALL cubic monomials, each involving at most three coordinates. Hence P has a positive-definite Gram matrix, is interior SOS, and still has the asserted four-common-coordinate locality. The monomial Gram map is surjective onto sextics, since every degree-six monomial splits into two degree-three monomials, so positive-definite Gram indeed implies interior in the full sextic coefficient space.

At v_g=sqrt(t(g)), the normalized Laplacian of P0 is T. Since Delta R³=6(m+4)R² and (sum t_g)^2<=m*S,
```
Delta P(v)/S <= -6703/251670144000 + 30/7^12 + 6*(544+4)*544/10^18 < 0.
```
The strict rational inequality is kernel checked. The spherical mean of Delta P is positive: for a degree-six homogeneous form, integrating its Laplacian over the unit ball gives 6 times the spherical integral of P by the divergence theorem; integrating the homogeneous quartic radially gives a positive proportionality between the spherical and ball integrals. Thus Delta P changes sign.

If DP is a nonzero PSD quartic for some real second-order homogeneous operator D, average D over the coordinate sign changes and right translations. Signs eliminate mixed terms and transitivity makes all diagonal coefficients equal, yielding a scalar multiple of Delta. Every translated DP is PSD and has positive spherical integral, so the averaged output is nonzero PSD. This contradicts the preceding sign change, even if the scalar is negative or zero. Negating D excludes nonzero NSD outputs.

The derivative map is injective, as follows. In P0 all monomial coefficients have denominator dividing 4800², and every ordered pair monomial x_i^4 x_j² (i != j) receives the same additional 3eta, too small to cancel any nonzero old coefficient. Thus each mixed ∂_i∂_j P is nonzero, and their distinct sign parities are disjoint from each other and from the diagonal derivatives. For the latter, use the m×m matrix of their coefficients at the pure quartic monomials x_i^4. Before adding delta it has rational entries with denominators dividing L=4800²*10^18, prime to 7. Adding delta adds 30delta times the identity. Multiplying the resulting matrix by 7^12 L and reducing modulo 7 gives 30 L times the identity, invertible. Therefore every nonzero operator gives nonzero output, and all such outputs change sign.

Strictness is uniform on the compact unit sphere of operator coefficients: the maximum and negative minimum of DP over the x-unit sphere are continuous, strictly positive functions, with positive minima. Small arbitrary perturbations of the sextic preserve both inequalities and PD, proving robustness without imposing symmetry on the perturbation.

## 4. Reproduction and limits

[Exact Python checker](../sims/verify_periodic_comb_agent22.py) directly expands the local square and sums all 544 local Laplacian evaluations with rational arithmetic, checking all group inverses, norm and disjointness identities, the full strict margin, and the denominator guards. Output: S=655391/40960, R=42799/4194304000, T=-6703/251670144000, full margin=-520189525450505687561923/21261222796759197656250000000000.

[Lean 4.36.0-rc2 arithmetic core](../sims/PeriodicComb22.lean) kernel PASS all 12 declarations (only standard axioms), using integer cross multiplication, no native_decide or sorry. Group structure, local derivative identity, averaging and robustness are written proofs. Independent nonauthor review and scoped external priority pending. The theorem does not determine the minimum dimension for four-local obstructions, nor change the general sextic [6,9] interval or the original Solomadin count.
